#!/usr/bin/env python3
"""Replay only the sealed SVF equivalence fixtures and check consumed outputs."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tarfile

ROOT = Path(__file__).resolve().parents[1]
FROZEN = ROOT / "reference-results"


def sha256(stream):
    digest = hashlib.sha256()
    for block in iter(lambda: stream.read(1024 * 1024), b""):
        digest.update(block)
    return digest.hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--prefix", type=Path, required=True)
    parser.add_argument("--archive", type=Path,
                        help="Authorized copy of the sealed SVF archive")
    parser.add_argument("--out", type=Path, required=True, help="New evidence directory")
    args = parser.parse_args()
    catalog = json.loads((FROZEN / "SOURCES.json").read_text())
    archive = catalog["off_git_archives"]["svf_equivalence"]
    archive_path = args.archive or ROOT / archive["path"]
    with archive_path.open("rb") as stream:
        if sha256(stream) != archive["sha256"]:
            parser.error("SVF archive differs from the frozen SHA-256")

    sums = dict(reversed(line.split("  ", 1)) for line in
                (ROOT / archive["member_manifest"]).read_text().splitlines())
    reference = json.loads((FROZEN / "toolchain/svf-equivalence/OPERATIONAL_EQUIVALENCE.json").read_text())
    operational = {(row["case_id"], row["artifact"]): row["sha256"]
                   for row in reference["operational_artifacts"]}
    diagnostics = {(row["case_id"], row["artifact"]):
                   sums[f'{row["case_id"]}/historical/{row["artifact"]}']
                   for row in reference["diagnostic_differences"]}
    cases = sorted({case for case, _ in operational})
    driver = args.prefix.resolve() / "bin/svf-example"
    if not driver.is_file() or not os.access(driver, os.X_OK):
        parser.error("prefix lacks the installed SVF launcher")
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    print(f"SVF evidence: {out}", flush=True)

    run_status = {}
    with tarfile.open(archive_path, "r:gz") as stream:
        for case in cases:
            case_dir = out / case
            case_dir.mkdir()
            name = f"{case}/ffi.ll"
            with stream.extractfile(name) as fixture:
                ir = fixture.read()
            if hashlib.sha256(ir).hexdigest() != sums[name]:
                raise SystemExit(f"Checksum mismatch for {name}")
            (case_dir / "ffi.ll").write_bytes(ir)
            env = dict(os.environ, CREMA_SVF_OUTPUT_DIR=str(case_dir))
            with (case_dir / "driver.log").open("wb") as log:
                try:
                    process = subprocess.run([driver, case_dir / "ffi.ll"], cwd=case_dir,
                                             env=env, stdout=log, stderr=subprocess.STDOUT,
                                             timeout=60, check=False)
                    run_status[case] = process.returncode
                except subprocess.TimeoutExpired:
                    run_status[case] = "timeout"

    def compare(reference_hashes):
        rows = []
        for (case, name), expected in sorted(reference_hashes.items()):
            path = out / case / name
            actual = None
            if path.is_file():
                with path.open("rb") as stream:
                    actual = sha256(stream)
            rows.append({"case": case, "artifact": name, "expected": expected,
                         "actual": actual, "match": actual == expected})
        return rows

    checks = compare(operational)
    report = {
        "archive_sha256": archive["sha256"],
        "driver_launcher": str(driver),
        "case_status": run_status,
        "operational": checks,
        "diagnostic_only": compare(diagnostics),
    }
    (out / "equivalence.json").write_text(json.dumps(report, indent=2) + "\n")
    matches = sum(row["match"] for row in checks)
    passed = matches == len(checks) and all(code == 0 for code in run_status.values())
    print(f'{"PASS" if passed else "FAIL"} SVF operational outputs {matches}/{len(checks)} across {len(cases)} fixtures')
    return 0 if passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
