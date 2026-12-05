"""Run and aggregate final acceptance evidence; missing/failed evidence fails closed."""
import argparse
from collections import Counter
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
BASELINE = "e524822b0ff50bc83b0d8f59a146eaa5a0cdd7f4"
TARGETS = ["wasm", "wasm-gc", "js", "native"]
PREFIX = "runtime-testsuite/resources/org/antlr/v4/test/runtime/descriptors/"


def read_json(path):
    return json.loads(Path(path).read_text(encoding="utf-8-sig"))


def write_json(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf8", newline="\n")


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT, encoding="utf8").strip()


def source_state():
    files = git("ls-files", "--cached", "--others", "--exclude-standard").splitlines()
    digest = hashlib.sha256()
    for name in sorted(set(files)):
        path = ROOT / name
        if path.is_file():
            digest.update(name.encode() + b"\0" + path.read_bytes().replace(b"\r\n", b"\n") + b"\0")
    return {"commit": git("rev-parse", "HEAD"), "source_sha256": digest.hexdigest(),
            "dirty": bool(git("status", "--porcelain")),
            "ci_run": os.environ.get("GITHUB_RUN_ID"),
            "ci_url": ("https://github.com/" + os.environ["GITHUB_REPOSITORY"] + "/actions/runs/" + os.environ["GITHUB_RUN_ID"])
            if "GITHUB_RUN_ID" in os.environ else None}


def inventory(upstream_tree=None):
    catalog = read_json(ROOT / "conformance/upstream-inventory.json")
    if catalog["truncated"]:
        raise ValueError("Truncated upstream inventory")
    if upstream_tree:
        official = read_json(upstream_tree)
        actual = {x["path"]: x["sha"] for x in official["tree"] if x["path"].startswith(PREFIX) and x["type"] == "blob"}
        pinned = {x["path"]: x["git_blob_sha1"] for x in catalog["descriptors"]}
        if official.get("truncated") or actual != pinned or official["sha"] != catalog["tree_sha"]:
            raise ValueError("Official upstream tree does not match the complete pinned inventory")
    required = {}
    mismatches = []
    for entry in catalog["descriptors"]:
        relative = entry["path"].removeprefix(PREFIX)
        required[relative[:-4]] = entry
        local = ROOT / "conformance/upstream" / relative
        if not local.exists():
            mismatches.append("missing original descriptor: " + relative)
            continue
        data = local.read_bytes().replace(b"\r\n", b"\n")
        blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
        if blob != entry["git_blob_sha1"]:
            mismatches.append("modified original descriptor: " + relative)
    manifest = read_json(ROOT / "conformance/manifest.json")
    migrated = {c["group"] + "/" + c["name"]: c for c in manifest["cases"]}
    if len(migrated) != len(manifest["cases"]):
        mismatches.append("duplicate migrated descriptor")
    unverified = [name for name, c in migrated.items() if not c.get("original_stdout_verified")]
    for name, row in migrated.items():
        original = ROOT / "conformance/upstream" / (name + ".txt")
        if not original.exists() or row["descriptor_sha256"] != hashlib.sha256(original.read_text(encoding="utf8").encode()).hexdigest():
            mismatches.append("stale descriptor reference: " + name)
    result = {"upstream": "ANTLR 4.13.2", "tree_sha": catalog["tree_sha"],
              "required": len(required), "migrated": len(set(required) & set(migrated)),
              "unmigrated": sorted(set(required) - set(migrated)), "unexpected": sorted(set(migrated) - set(required)),
              "generation_failures": manifest.get("failures", []), "unverified_original_stdout": unverified,
              "source_mismatches": mismatches, "categories": dict(Counter(k.split("/")[0] for k in required))}
    csharp_sources = read_json(ROOT / "csharp/source-inventory.json")
    for entry in csharp_sources["sources"]:
        data = (ROOT / entry["local"]).read_bytes().replace(b"\r\n", b"\n")
        blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
        if blob != entry["sha"]:
            mismatches.append("modified original C# grammar/helper: " + entry["local"])
    result["csharp_original_blobs"] = len(csharp_sources["sources"])
    result["required_count"] = result["required"]
    result["migrated_count"] = result["migrated"]
    result["failed_count"] = len(result["generation_failures"])
    result["unmigrated_count"] = len(result["unmigrated"])
    result["unexplained_difference_count"] = len(mismatches) + len(unverified) + len(result["unexpected"])
    result["passed"] = not any(result[k] for k in ["unmigrated", "unexpected", "generation_failures", "unverified_original_stdout", "source_mismatches"])
    return result


def step(command, directory, name, timeout=2400):
    begin = time.monotonic()
    result = subprocess.run(list(map(str, command)), cwd=ROOT, capture_output=True,
                            encoding="utf8", errors="replace", timeout=timeout)
    log = directory / (name + ".log")
    log.write_text(result.stdout + result.stderr, encoding="utf8")
    return {"command": list(map(str, command)), "exit_code": result.returncode,
            "seconds": round(time.monotonic() - begin, 3), "log": log.name,
            "log_sha256": hashlib.sha256(log.read_bytes()).hexdigest()}, result.stdout + result.stderr


def outline(text):
    tests = []
    for line in text.splitlines():
        match = re.match(r'\s*\d+\. (\S+) (\S+):\d+ index=(\d+) name=(.*)', line)
        if match:
            tests.append({"package": match[1], "file": match[2], "index": int(match[3]), "name": json.loads(match[4])})
    if not tests:
        raise ValueError("Cannot parse executed test inventory")
    return tests


def run_target(target, output):
    directory = output.parent
    directory.mkdir(parents=True, exist_ok=True)
    report = {"kind": "target", "target": target, "source": source_state(), "steps": [], "passed": False}
    version, text = step(["moon", "version", "--all"], directory, target + "-toolchain")
    report["toolchain"] = text
    report["steps"].append(version)
    for name, command in [
        ("baseline", [sys.executable, "tools/check_toolchain.py"]),
        ("format", ["moon", "fmt", "--check"]),
        ("check", ["moon", "check", "--target", target, "--deny-warn"]),
        ("build", ["moon", "build", "--target", target, "--deny-warn"]),
        ("outline", ["moon", "test", "--target", target, "--outline"]),
        ("all-outline", ["moon", "test", "--target", target, "--outline", "--include-skipped"]),
        ("test", ["moon", "test", "--target", target, "--deny-warn"]),
    ]:
        item, text = step(command, directory, target + "-" + name)
        report["steps"].append(item)
        if name == "test":
            totals = re.findall(r"Total tests: (\d+), passed: (\d+), failed: (\d+)", text)
            if len(totals) == 1:
                total, passed, failed = map(int, totals[0])
                report["counts"] = {"total": total, "passed": passed, "failed": failed}
            report["failed_tests"] = re.findall(r'^\[.*?\] test .*? \("([^"]+)"\) failed:', text, re.M)
        if item["exit_code"]:
            report["failure"] = name
            break
        if name == "outline":
            report["tests"] = outline(text)
        if name == "all-outline":
            report["skipped"] = len(outline(text)) - len(report["tests"])
        if name == "test":
            if len(totals) != 1:
                raise ValueError("Missing or ambiguous test result")
            total, passed, failed = map(int, totals[0])
            report["counts"] = {"total": total, "passed": passed, "failed": failed}
            report["passed"] = total == passed == len(report["tests"]) and failed == 0 and report["skipped"] == 0
    write_json(output, report)
    print(target, report.get("counts", {}), "passed:", report["passed"], flush=True)
    if not report["passed"]:
        raise SystemExit(1)


def run_reference(jar, output):
    directory = output.parent
    directory.mkdir(parents=True, exist_ok=True)
    report = {"kind": "reference", "source": source_state(), "steps": [], "passed": False}
    report["antlr_jar_sha256"] = hashlib.sha256(jar.read_bytes()).hexdigest()
    report["python"] = sys.version
    report["toolchain"] = {}
    for name, command in [("moon", ["moon", "version", "--all"]),
                          ("java", [os.environ.get("JAVA", "java"), "-version"]),
                          ("javac", [os.environ.get("JAVAC", "javac"), "-version"])]:
        item, text = step(command, directory, "reference-toolchain-" + name)
        report["steps"].append(item)
        report["toolchain"][name] = text
        if item["exit_code"]:
            write_json(output, report)
            raise SystemExit(1)
    # Each committed command regenerates its own Java results. There is no
    # cache reuse, category filter or success-only subset in the acceptance run.
    commands = [[sys.executable if x == "python" else str(jar.resolve()) if x == ".local/antlr.jar" else x
                 for x in command] for command in read_json(ROOT / "tools/reference_commands.json")]
    if not commands or not any("tools/csharp_oracle.py" in command for command in commands):
        raise ValueError("Missing reference reproduction commands")
    if any(x in {"--reuse", "--filter", "--only"} for command in commands for x in command):
        raise ValueError("Filtered reference generation is not acceptance evidence")
    for index, command in enumerate(commands):
        print("Reference:", command[1], flush=True)
        item, _ = step(command, directory, f"reference-{index:02d}")
        report["steps"].append(item)
        write_json(output, report)
        if item["exit_code"]:
            raise SystemExit(1)
    for index, command in enumerate([["moon", "info"], ["moon", "fmt"],
                                     ["git", "diff", "--exit-code", "--", "generated", "tests", "csharp", "conformance", "*.mbti"]]):
        item, _ = step(command, directory, f"reference-final-{index}")
        report["steps"].append(item)
        if item["exit_code"]:
            write_json(output, report)
            raise SystemExit(1)
    report["inventory"] = inventory()
    report["csharp"] = {"baseline": read_json(ROOT / "csharp/oracle-manifest.json"),
                         "boundary_cases": len(read_json(ROOT / "csharp/boundary-manifest.json")["cases"])}
    report["passed"] = report["inventory"]["passed"]
    write_json(output, report)
    if not report["passed"]:
        raise SystemExit(1)


def gate(directory, output):
    issues = []
    current = source_state()
    needs = json.loads(os.environ.get("ACCEPTANCE_NEEDS", "{}"))
    for name, result in needs.items():
        if result.get("result") != "success": issues.append("failed CI prerequisite: " + name)
    reports = {}
    for key in [*TARGETS, "reference"]:
        path = directory / (key + ".json")
        if not path.exists():
            issues.append("missing execution report: " + key)
            continue
        report = read_json(path)
        reports[key] = report
        if not report.get("passed"):
            issues.append("failed execution: " + key)
        if report["source"] != current:
            # CI job/run metadata may differ only when replaying archived reports.
            for field in ["commit", "source_sha256", "dirty"]:
                if report["source"][field] != current[field]:
                    issues.append("stale source evidence: " + key + "/" + field)
        if report["source"]["dirty"]:
            issues.append("uncommitted source evidence: " + key)
        for command in report.get("steps", []):
            if command["exit_code"]:
                issues.append("failed recorded command: " + key)
            log = directory / command["log"]
            if not log.exists() or hashlib.sha256(log.read_bytes()).hexdigest() != command["log_sha256"]:
                issues.append("missing or modified execution log: " + key + "/" + command["log"])
        if key in TARGETS:
            counts = report.get("counts", {})
            if counts.get("failed") != 0 or counts.get("total") != counts.get("passed") or counts.get("total") != len(report.get("tests", [])) or report.get("skipped") != 0:
                issues.append("incomplete or inconsistent test execution: " + key)
    catalog = inventory()
    if not catalog["passed"]:
        issues.append("incomplete official corpus or unexplained source differences")
    boundary = read_json(ROOT / "csharp/boundary-cases.json")["cases"]
    required_names = {("conformance/oracle_test.mbt", "upstream " + c["group"] + " " + c["name"]) for c in read_json(ROOT / "conformance/manifest.json")["cases"]}
    required_names |= {("csharp/boundary_test.mbt", "CSharp boundary " + c["id"]) for c in boundary}
    recognition = read_json(ROOT / "tests/recognition-manifest.json")
    recognition_cases = ROOT / "conformance/recognition-cases.json"
    if recognition["antlr_sha256"] != reports.get("reference", {}).get("antlr_jar_sha256"):
        issues.append("recognizer reference uses a different ANTLR version")
    if recognition["cases_sha256"] != hashlib.sha256(recognition_cases.read_text(encoding="utf8").encode()).hexdigest():
        issues.append("stale generated-recognizer reference corpus")
    if recognition["tests"] != len(recognition["required_tests"]) or recognition["tests"] != recognition["inputs"] * 3:
        issues.append("incomplete generated-recognizer reference inventory")
    required_names |= {(case["file"], case["name"]) for case in recognition["required_tests"]}
    # Every pre-existing named test is required, even if a replacement test was
    # added elsewhere. CI fetches the baseline commit so this cannot silently shrink.
    baseline_files = git("ls-tree", "-r", "--name-only", BASELINE).splitlines()
    for filename in baseline_files:
        if filename.endswith(("_test.mbt", "_wbtest.mbt")):
            text = subprocess.check_output(["git", "show", BASELINE + ":" + filename], cwd=ROOT, encoding="utf8")
            required_names |= {(filename, json.loads('"' + name + '"')) for name in re.findall(r'^test\s+"((?:\\.|[^"\\])*)"', text, re.M)}
    for target in TARGETS:
        if target in reports:
            executed = {((t["package"].removeprefix("wdgodghl/moonantlr").lstrip("/") + "/" + t["file"]).lstrip("/"), t["name"])
                        for t in reports[target].get("tests", [])}
            missing = required_names - executed
            if missing:
                issues.append("unexecuted required tests in " + target + ": " + repr(sorted(missing)))
    result = {"source": current, "version": re.search(r'^version\s*=\s*"([^"]+)"', (ROOT / "moon.mod").read_text(), re.M)[1],
              "official": catalog, "csharp_boundary_cases": len(boundary),
              "targets": {key: value.get("counts") for key, value in reports.items() if key in TARGETS},
              "toolchains": {key: value.get("toolchain") for key, value in reports.items()},
              "corpus_versions": {"antlr": "4.13.2", "official_tree": catalog["tree_sha"],
                                   "csharp": read_json(ROOT / "csharp/source-inventory.json")["commit"],
                                   "boundary_cases_sha256": read_json(ROOT / "csharp/boundary-manifest.json")["cases_sha256"],
                                   "extended_differential": read_json(ROOT / "tests/differential-manifest.json")},
              "generated_recognizers": {"fixtures": len(recognition["fixtures"]), "inputs": recognition["inputs"],
                                        "required_tests": recognition["tests"], "cases_sha256": recognition["cases_sha256"],
                                        "executed_by_target": {key: sum(t["name"].startswith("recognition ") for t in value.get("tests", []))
                                                               for key, value in reports.items() if key in TARGETS}},
              "csharp_migration": {"reference": read_json(ROOT / "csharp/oracle-manifest.json"),
                                    "boundary_required": len(boundary),
                                    "executed_by_target": {key: sum(t["package"] == "wdgodghl/moonantlr/csharp" for t in value.get("tests", []))
                                                           for key, value in reports.items() if key in TARGETS}},
              "unexplained_differences": issues, "known_in_scope_function_gaps": issues,
              "failed_evidence_count": len(issues), "passed": not issues}
    write_json(output, result)
    print(json.dumps(result, ensure_ascii=False, indent=2))
    if issues:
        raise SystemExit(1)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    sub = cli.add_subparsers(dest="command", required=True)
    inv = sub.add_parser("inventory")
    inv.add_argument("--upstream-tree", type=Path)
    target = sub.add_parser("target")
    target.add_argument("--target", choices=TARGETS, required=True)
    target.add_argument("--output", type=Path, required=True)
    ref = sub.add_parser("reference")
    ref.add_argument("--jar", type=Path, required=True)
    ref.add_argument("--output", type=Path, required=True)
    aggregate = sub.add_parser("gate")
    aggregate.add_argument("--reports", type=Path, required=True)
    aggregate.add_argument("--output", type=Path, required=True)
    args = cli.parse_args()
    if args.command == "inventory":
        result = inventory(args.upstream_tree)
        print(json.dumps(result, ensure_ascii=False, indent=2))
        if not result["passed"]:
            raise SystemExit(1)
    elif args.command == "target":
        run_target(args.target, args.output)
    elif args.command == "reference":
        run_reference(args.jar, args.output)
    else:
        gate(args.reports, args.output)


if __name__ == "__main__":
    main()
