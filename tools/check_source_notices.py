"""Exercise notice preservation through real native and bridge generator CLIs."""
import argparse
import os
from pathlib import Path
import subprocess
import sys
import tempfile
from build_target import ROOT, build
from source_notices import leading_comments, retain_notices


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--jar", required=True, type=Path)
    cli.add_argument("--java", default=os.environ.get("JAVA", "java"))
    cli.add_argument("--javac", default=os.environ.get("JAVAC", "javac"))
    args = cli.parse_args()
    plugin = build(args.jar, ROOT / ".local/moonbit-target.jar", args.javac)
    native = [args.java, "-Dfile.encoding=UTF-8", "-cp",
              str(plugin) + os.pathsep + str(args.jar.resolve()),
              "org.antlr.v4.Tool", "-Dlanguage=MoonBit", "-encoding", "UTF-8",
              "-Xexact-output-dir", "-visitor"]
    bridge = [sys.executable, str(ROOT / "tools/generate.py"),
              "--jar", str(args.jar.resolve()), "--java", args.java]
    with tempfile.TemporaryDirectory(prefix="notices-", dir=ROOT / ".local") as temp:
        root = Path(temp)
        combined, lexer, parser = [root / p for p in ["combined", "lexer", "parser"]]
        for folder in [combined, lexer, parser]:
            folder.mkdir()
            (folder / "LICENSE").write_bytes(("Fixture license: " + folder.name + "\r\n").encode())
            (folder / "NOTICE.txt").write_text("Fixture attribution\n", encoding="utf8")
            (folder / "private.txt").write_text("Must not be copied", encoding="utf8")
        headers = {
            "NoticeCombined": "/* Copyright (c) 2026 Fixture Authors.\n * SPDX-License-Identifier: MIT\n * Literal attribution: self.terminal(value)\n */",
            "NoticeLexer": "// Copyright (c) 2026 Lexer Authors.\n// SPDX-License-Identifier: BSD-3-Clause",
            "NoticeParser": "// Copyright (c) 2026 Parser Authors.\n// SPDX-License-Identifier: MIT",
            "NoticeDelegate": "// Copyright (c) 2026 Delegate Authors.",
            "NoticeImported": "// Copyright (c) 2026 Importing Authors.",
        }
        grammars = {
            combined / "NoticeCombined.g4": "grammar NoticeCombined; start: ID EOF; ID: [a-z]+;",
            lexer / "NoticeLexer.g4": "lexer grammar NoticeLexer; ID: [a-z]+;",
            parser / "NoticeParser.g4": "parser grammar NoticeParser; options { tokenVocab=NoticeLexer; } start: ID EOF;",
            combined / "NoticeDelegate.g4": "parser grammar NoticeDelegate; item: ID;",
            combined / "NoticeImported.g4": "grammar NoticeImported; import NoticeDelegate; start: item EOF; ID: [a-z]+;",
        }
        for path, grammar in grammars.items():
            path.write_text(headers[path.stem] + "\n" + grammar + "\n", encoding="utf8")
        assert leading_comments("\ufeff\n/* first */\n// second\ngrammar X;") == "/* first */\n// second"
        for mode in ["native", "bridge"]:
            for split in [False, True]:
                output = root / (mode + ("-split" if split else "-combined"))
                output.mkdir()
                sources = [lexer / "NoticeLexer.g4", parser / "NoticeParser.g4"] if split else [combined / "NoticeCombined.g4"]
                if mode == "native":
                    command = native + ["-lib", str(output), "-o", str(output)] + list(map(str, sources))
                else:
                    command = bridge + [str(sources[-1]), "--output", str(output)]
                    if split:
                        command += ["--lexer", str(sources[0])]
                subprocess.run(command, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                generated = "\n".join(p.read_text(encoding="utf8") for p in output.glob("*.mbt"))
                for source in sources:
                    assert headers[source.stem] in generated, (mode, source.name)
                    for name in ["LICENSE", "NOTICE.txt"]:
                        assert (output / "licenses" / source.stem / name).read_bytes() == (source.parent / name).read_bytes()
                assert not list(output.rglob("private.txt"))
                if mode == "native":
                    # Every independently reusable generated source retains notices.
                    for path in output.glob("*.mbt"):
                        assert "Copyright (c) 2026" in path.read_text(encoding="utf8"), path.name
        output = root / "imports"
        subprocess.run(native + ["-lib", str(combined), "-o", str(output), str(combined / "NoticeImported.g4")],
                       check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        imported = (output / "NoticeImportedParser.mbt").read_text(encoding="utf8")
        assert headers["NoticeDelegate"] in imported
        assert (output / "licenses/NoticeDelegate/LICENSE").read_bytes() == (combined / "LICENSE").read_bytes()
        output = root / "collision"
        retain_notices([lexer / "NoticeLexer.g4"], output)
        (output / "licenses/NoticeLexer/LICENSE").write_text("different license", encoding="utf8")
        try:
            retain_notices([lexer / "NoticeLexer.g4"], output)
        except ValueError:
            pass
        else:
            raise AssertionError("Different notices must never be silently overwritten")
        # The Java CLI must reject the same collision too.
        collision = subprocess.run(native + ["-o", str(output), str(lexer / "NoticeLexer.g4")],
                                   stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        assert collision.returncode != 0
        assert b"Refusing to overwrite different notice" in collision.stderr
    print("Source notices: native/bridge, split licenses, imported grammar, headers and collision rejection passed")


if __name__ == "__main__":
    main()
