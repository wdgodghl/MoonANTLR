"""Prove the gate rejects missing, failed, stale and inconsistent real evidence."""
import argparse
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
from acceptance import ROOT, read_json, write_json


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--reports", type=Path, required=True)
    args = cli.parse_args()
    for mode in ["missing", "failed", "stale", "counts", "log", "recognition"]:
        with tempfile.TemporaryDirectory(prefix="gate-negative-", dir=ROOT / ".local") as temp:
            target = Path(temp)
            for path in args.reports.iterdir():
                if path.is_file(): shutil.copyfile(path, target / path.name)
            file = target / "js.json"
            report = read_json(file)
            if mode == "missing": file.unlink()
            elif mode == "failed": report["passed"] = False; write_json(file, report)
            elif mode == "stale": report["source"]["commit"] = "stale-evidence"; write_json(file, report)
            elif mode == "counts": report["counts"]["failed"] = 1; write_json(file, report)
            elif mode == "log": (target / report["steps"][0]["log"]).write_text("tampered execution log", encoding="utf8")
            elif mode == "recognition":
                omitted = next(t for t in report["tests"] if t["name"].startswith("recognition "))
                report["tests"].remove(omitted)
                report["counts"]["total"] -= 1
                report["counts"]["passed"] -= 1
                write_json(file, report)
            result = subprocess.run([sys.executable, str(ROOT / "tools/acceptance.py"), "gate", "--reports", str(target),
                                     "--output", str(target / "negative.json")], cwd=ROOT, capture_output=True)
            if result.returncode == 0 or not (target / "negative.json").exists() or read_json(target / "negative.json")["passed"]:
                raise AssertionError("Invalid evidence was accepted: " + mode)
    print("Acceptance gate rejected 6 deliberately invalid copies of real execution evidence")


if __name__ == "__main__":
    main()
