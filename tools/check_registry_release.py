"""Independently install and test a real Mooncakes release outside the checkout."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
from zipfile import ZipFile
from acceptance import ROOT, TARGETS, read_json, source_state, write_json


def run(command, cwd, directory, name):
    result = subprocess.run(command, cwd=cwd, capture_output=True, encoding="utf8", errors="replace", timeout=1800)
    log = directory / (name + ".log")
    log.write_text(result.stdout + result.stderr, encoding="utf8")
    if result.returncode:
        raise RuntimeError(f"{name} failed ({result.returncode}); see {log.name}")
    return result.stdout + result.stderr


def verify(version, output):
    directory = output.parent.resolve()
    directory.mkdir(parents=True, exist_ok=True)
    report = {"kind": "registry", "version": version, "source": source_state(), "passed": False}
    write_json(output, report)
    try:
        manifest = (ROOT / "moon.mod").read_text()
        if f'version = "{version}"' not in manifest or not re.fullmatch(r"\d+\.\d+\.\d+", version):
            raise ValueError("Registry version must match the acceptance source")
        run([sys.executable, str(ROOT / "tools/check_toolchain.py")], ROOT, directory, "registry-toolchain")
        metadata_text = run(["moon", "view", "wdgodghl/moonantlr@" + version, "--json"], ROOT, directory, "registry-metadata")
        metadata = json.loads(metadata_text)["result"]
        if metadata["version"] != version or metadata["yanked"]:
            raise ValueError("Requested online version is not available")
        report["registry"] = metadata
        with tempfile.TemporaryDirectory(prefix="moonantlr-registry-") as temp:
            project = Path(temp).resolve()
            if project.is_relative_to(ROOT):
                raise ValueError("Independent acceptance project must be outside the checkout")
            if any((p / "moon.work").exists() for p in project.parents):
                raise ValueError("Temporary project inherits a workspace override")
            template = (ROOT / "tools/acceptance-fixture/moon.mod.template").read_text()
            (project / "moon.mod").write_text(template.replace("VERSION", version), encoding="utf8")
            for name in ["moon.pkg", "registry_test.mbt"]:
                shutil.copyfile(ROOT / "acceptance" / name, project / name)
            run(["moon", "update"], project, directory, "registry-update")
            run(["moon", "add", "wdgodghl/moonantlr@" + version], project, directory, "registry-install")
            installed = project / ".mooncakes/wdgodghl/moonantlr"
            if installed.resolve().is_relative_to(ROOT):
                raise ValueError("Installed dependency resolves to checkout source instead of the registry")
            report["targets"] = {}
            required_tests = len(re.findall(r'^test\s+"', (ROOT / "acceptance/registry_test.mbt").read_text(), re.M))
            for target in TARGETS:
                text = run(["moon", "test", "--target", target, "--deny-warn"], project, directory, "registry-" + target)
                counts = re.findall(r"Total tests: (\d+), passed: (\d+), failed: (\d+)", text)
                if len(counts) != 1:
                    raise ValueError("Missing registry execution summary for " + target)
                total, passed, failed = map(int, counts[0])
                if total != passed or total != required_tests or failed:
                    raise ValueError("Registry acceptance cases were not all executed")
                report["targets"][target] = {"total": total, "passed": passed, "failed": failed}
            # This is the ZIP downloaded by Moon's registry client, not `moon
            # package` output. Validate against LIVE immutable release metadata.
            moon_home = Path(os.environ.get("MOON_HOME", str(Path.home() / ".moon")))
            cached_zip = moon_home / "registry/cache/wdgodghl/moonantlr" / (version + ".zip")
            actual_zip = directory / ("mooncakes-moonantlr-" + version + ".zip")
            shutil.copyfile(cached_zip, actual_zip)
            checksum = hashlib.sha256(actual_zip.read_bytes()).hexdigest()
            if checksum != metadata["metadata"]["checksum"]:
                raise ValueError("Downloaded ZIP checksum differs from online release metadata")
            tracked = set(subprocess.check_output(["git", "ls-files"], cwd=ROOT, encoding="utf8").splitlines())
            normalized = []
            with ZipFile(actual_zip) as archive:
                names = set(archive.namelist())
                for name in sorted(names):
                    payload = archive.read(name)
                    if (installed / name).read_bytes() != payload:
                        raise ValueError("Installed file differs from downloaded ZIP: " + name)
                    if name not in tracked:
                        raise ValueError("Unexpected published file outside acceptance commit: " + name)
                    original = (ROOT / name).read_bytes()
                    if original != payload:
                        # Git checkouts may use CRLF. This explicit normalization
                        # applies only to UTF-8 source text, never binaries.
                        original.decode("utf8"); payload.decode("utf8")
                        if original.replace(b"\r\n", b"\n") != payload.replace(b"\r\n", b"\n"):
                            raise ValueError("Published source differs from acceptance commit: " + name)
                        normalized.append(name)
                required_sources = {n for n in tracked if not any(p.startswith(".") for p in Path(n).parts)
                                    and n != "AGENTS.md" and Path(n).suffix in {".mbt", ".mbti", ".py", ".java", ".g4"}}
                if required_sources - names:
                    raise ValueError("Publication omitted source files: " + repr(sorted(required_sources - names)))
            run([sys.executable, str(ROOT / "tools/check_distribution.py"), "--archive", str(actual_zip)],
                ROOT, directory, "registry-distribution-notices")
            report["downloaded_zip"] = {"file": actual_zip.name, "sha256": checksum, "files": len(names),
                                        "source_commit_matches": True, "installed_bytes_match": True,
                                        "normalization": "CRLF to LF for UTF-8 source text only", "normalized_files": normalized}
        report["passed"] = True
    except Exception as error:
        report["blocker"] = str(error)
        raise
    finally:
        write_json(output, report)
    print("Online Mooncakes acceptance passed:", version, report["targets"], flush=True)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--version", required=True)
    cli.add_argument("--output", type=Path, required=True)
    args = cli.parse_args()
    verify(args.version, args.output)


if __name__ == "__main__":
    main()
