"""Regenerate malformed C# observations using unchanged Java grammar and helpers."""
import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
from generate import ANTLR_SHA256

ROOT = Path(__file__).resolve().parents[1]


def regenerate(jar, java, javac):
    jar = Path(jar).resolve()
    if hashlib.sha256(jar.read_bytes()).hexdigest() != ANTLR_SHA256:
        raise ValueError("ANTLR jar checksum mismatch")
    specification = ROOT / "csharp/boundary-cases.json"
    cases = json.loads(specification.read_text(encoding="utf8"))["cases"]
    assert len({c["id"] for c in cases}) == len(cases)
    scratch = ROOT / ".local"
    scratch.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="csharp-boundary-", dir=scratch) as temp:
        temp = Path(temp)
        subprocess.run([java, "-Dfile.encoding=UTF-8", "-jar", str(jar), "-encoding", "UTF-8",
                        "-Xexact-output-dir", "-o", str(temp), "-lib", str(temp)] +
                       [str(ROOT / "grammars/csharp" / (name + ".g4")) for name in
                        ["CSharpLexer", "CSharpParser", "CSharpPreprocessorParser"]], check=True)
        sources = sorted(temp.glob("*.java")) + sorted((ROOT / "tools/reference/csharp").glob("*.java"))
        subprocess.run([javac, "-encoding", "UTF-8", "-cp", str(jar), "-d", str(temp)] + list(map(str, sources)), check=True)
        command = [java, "-Dfile.encoding=UTF-8", "-cp", str(temp) + os.pathsep + str(jar), "CSharpBoundaryOracle"]
        payloads = [c["rule"] + " " + base64.b64encode(c["source"].encode()).decode() + "\n" for c in cases]
        reference = subprocess.run(command, input="".join(payloads), encoding="utf8", capture_output=True, check=True, timeout=90)
        rows = [json.loads(line) for line in reference.stdout.splitlines()]
        if len(rows) != len(cases):
            raise ValueError("Reference lost a boundary case")
    generated = ["// Generated from the unchanged C# Java grammar, including malformed inputs.", ""]
    isolation = [(c, r) for c, r in zip(cases, rows) if c["group"] == "isolation"]
    observations = []
    for case, row in zip(cases, rows):
        # Diagnostic wording is the sole diagnostic normalization. Both complete
        # Java messages and their exact coordinates remain in the manifest.
        expected = {k: v for k, v in row.items() if k != "messages"}
        q = lambda value: json.dumps(value, ensure_ascii=False)
        generated += ["///|", f'test "CSharp boundary {case["id"]}" {{',
                      f"  let expected = @json.parse({q(json.dumps(expected, ensure_ascii=False, separators=(',', ':')))})",
                      f"  @debug.assert_eq(@csharp.observe_boundary({q(case['source'])}, rule={q(case['rule'])}), expected)"]
        if row["termination"] != "ok":
            for fresh, result in isolation:
                fresh_expected = {k: v for k, v in result.items() if k != "messages"}
                generated += [f"  let fresh = @json.parse({q(json.dumps(fresh_expected, ensure_ascii=False, separators=(',', ':')))})",
                              f"  @debug.assert_eq(@csharp.observe_boundary({q(fresh['source'])}, rule={q(fresh['rule'])}), fresh)"]
        generated += ["}", ""]
        observations.append({"id": case["id"], "group": case["group"], "reference": row})
    (ROOT / "csharp/boundary_test.mbt").write_text("\n".join(generated), encoding="utf8", newline="\n")
    manifest = {
        "antlr": "4.13.2", "antlr_jar_sha256": ANTLR_SHA256,
        "grammar_commit": "7bb150f62f54e587f18e323b71fa0309bdec5056",
        "cases_sha256": hashlib.sha256(specification.read_text(encoding="utf8").encode()).hexdigest(),
        "normalizations": ["Host exception type spelling", "Diagnostic wording; exact stage/line/column preserved"],
        "instrumentation": "Subclass callbacks observe successful/failed actions; no stream guard or grammar changes",
        "cases": observations,
    }
    (ROOT / "csharp/boundary-manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf8", newline="\n")
    print("CSharp boundary Java observations:", len(rows))


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--jar", required=True, type=Path)
    cli.add_argument("--java", default=os.environ.get("JAVA", "java"))
    cli.add_argument("--javac", default=os.environ.get("JAVAC", "javac"))
    args = cli.parse_args()
    regenerate(args.jar, args.java, args.javac)


if __name__ == "__main__":
    main()
