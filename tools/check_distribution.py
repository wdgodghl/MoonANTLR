"""Verify notices in the actual Mooncakes ZIP, including omission regressions."""
import argparse
import hashlib
from pathlib import Path, PurePosixPath
import re
import subprocess
import tempfile
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
ANTLR_LICENSE_SHA256 = "3db1fb3ee79a4b4f9918fc4d0f6133bf18a3cf787f126cd22f8aa9b862281c0c"
EPL_LICENSE_SHA256 = "263ec7622e21bd14e220bed767397100475971b96904d6f71c7177da55091cbd"
REQUIRED = [
    "LICENSE", "THIRD_PARTY_NOTICES.md", "licenses/ANTLR-LICENSE.txt",
    "conformance/upstream/LICENSE", "grammars/csharp/LICENSE",
    "tools/reference/csharp/LICENSE", "csharp/LICENSE",
    "generated/csharp/LICENSE", "generated/csharp_preprocessor/LICENSE",
]
for package, sources in [("csharp", ["CSharpLexer", "CSharpParser"]),
                         ("csharp_preprocessor", ["CSharpLexer", "CSharpPreprocessorParser"])]:
    REQUIRED += [f"generated/{package}/licenses/{source}/LICENSE" for source in sources]
GENERATED = [
    "generated/csharp/CSharpLexer.mbt", "generated/csharp/CSharpParser.mbt",
    "generated/csharp/CSharpParserListener.mbt", "generated/csharp/CSharpParserVisitor.mbt",
    "generated/csharp_preprocessor/CSharpLexer.mbt",
    "generated/csharp_preprocessor/CSharpPreprocessorParser.mbt",
    "generated/csharp_preprocessor/CSharpPreprocessorParserListener.mbt",
    "generated/csharp_preprocessor/CSharpPreprocessorParserVisitor.mbt",
]


def validate(archive, root=ROOT):
    with ZipFile(archive) as package:
        names = package.namelist()
        if len(names) != len(set(names)):
            raise ValueError("Duplicate archive entry")
        for name in names:
            path = PurePosixPath(name)
            if path.is_absolute() or ".." in path.parts or set(path.parts) & {".local", ".git", ".tools", ".mooncakes"}:
                raise ValueError(f"Unexpected archive path: {name}")
        for name in REQUIRED + GENERATED:
            if name not in names:
                raise ValueError(f"Missing distributed notice or source: {name}")
            if package.read(name) != (root / name).read_bytes():
                raise ValueError(f"Distributed notice/source differs from repository: {name}")
        for name in ["licenses/ANTLR-LICENSE.txt", "conformance/upstream/LICENSE"]:
            text = package.read(name).decode("utf8").replace("\r\n", "\n")
            if hashlib.sha256(text.encode()).hexdigest() != ANTLR_LICENSE_SHA256:
                raise ValueError(f"Incomplete or modified ANTLR copyright/license: {name}")
        for name in GENERATED:
            source = package.read(name).decode("utf8")
            if not all(text in source for text in ["Copyright (c) 2013, Christian Wulf",
                    "Copyright (c) 2016-2017, Ivan Kochurkin", "Positive Technologies",
                    "License/notice file: licenses/"]):
                raise ValueError(f"Missing original grammar attribution: {name}")
        for name in REQUIRED:
            if name.endswith("/LICENSE") and ("csharp" in name.lower()):
                license_text = package.read(name).decode("utf8").replace("\r\n", "\n")
                if hashlib.sha256(license_text.encode()).hexdigest() != EPL_LICENSE_SHA256:
                    raise ValueError(f"Incomplete EPL-1.0: {name}")
    return len(names)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--archive", type=Path, help="Check an existing publication ZIP instead of packaging")
    cli.add_argument("--self-test", action="store_true", help="Also prove missing/truncated notices are rejected")
    args = cli.parse_args()
    if args.archive:
        archive = args.archive
    else:
        result = subprocess.run(["moon", "package"], cwd=ROOT, capture_output=True,
                                encoding="utf8", errors="replace")
        if result.returncode:
            raise SystemExit(result.stdout + result.stderr)
        manifest = (ROOT / "moon.mod").read_text(encoding="utf8")
        module = re.search(r'^name\s*=\s*"([\w/-]+)"', manifest, re.M)[1]
        version = re.search(r'^version\s*=\s*"([\w.+-]+)"', manifest, re.M)[1]
        archive = ROOT / "_build/publish" / f"{module.replace('/', '-')}-{version}.zip"
    count = validate(archive)
    if args.self_test:
        (ROOT / ".local").mkdir(exist_ok=True)
        with ZipFile(archive) as original:
            contents = {name: original.read(name) for name in original.namelist()}
        with tempfile.TemporaryDirectory(prefix="distribution-", dir=ROOT / ".local") as directory:
            for name, replacement in [("licenses/ANTLR-LICENSE.txt", None),
                                      ("THIRD_PARTY_NOTICES.md", None),
                                      ("generated/csharp/licenses/CSharpParser/LICENSE", None),
                                      ("generated/csharp/LICENSE", b"Eclipse Public License - v 1.0\n"),
                                      (GENERATED[0], b"// Generated without attribution\n")]:
                mutated = Path(directory) / "incomplete.zip"
                with ZipFile(mutated, "w", compression=ZIP_DEFLATED) as output:
                    for entry, payload in contents.items():
                        if entry != name or replacement is not None:
                            output.writestr(entry, replacement if entry == name else payload)
                try:
                    validate(mutated)
                except ValueError:
                    pass
                else:
                    raise AssertionError(f"Incomplete distribution was accepted: {name}")
        print("Distribution regression checks: 5 missing/truncated/stripped-notice archives rejected")
    print(f"Publication notices verified: {count} files; {len(REQUIRED)} required notices; original C# headers retained")


if __name__ == "__main__":
    main()
