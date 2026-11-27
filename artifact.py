#!/usr/bin/env python3
"""Define the publication launcher and run-directory interface."""
import argparse
import hashlib
import json
import platform
import sys
import tempfile
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent
QUESTIONS = ("rq1", "rq2", "rq3")


def write_json(path, record):
    path.write_text(json.dumps(record, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def write_checksums(run_dir):
    receipts = sorted(path for path in run_dir.rglob("*") if path.is_file())
    lines = [
        f"{hashlib.sha256(path.read_bytes()).hexdigest()}  {path.relative_to(run_dir).as_posix()}\n"
        for path in receipts
    ]
    (run_dir / "SHA256SUMS").write_text("".join(lines), encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(
        description="Select a publication experiment and allocate its run directory.",
        epilog="AE-1 implements the CLI and directory layout. Execution and table generation are pending.",
    )
    parser.add_argument("--rq", choices=(*QUESTIONS, "all"), required=True)
    parser.add_argument(
        "--report-only",
        action="store_true",
        help="Select frozen records as the input for table generation.",
    )
    args = parser.parse_args()

    started = datetime.now(timezone.utc)
    output_root = ROOT / "artifacts"
    output_root.mkdir(exist_ok=True)
    prefix = f"{started.strftime('%Y%m%dT%H%M%S%fZ')}-{args.rq}-"
    run_dir = Path(tempfile.mkdtemp(prefix=prefix, dir=output_root))
    for directory in ("raw", "logs", "tables"):
        (run_dir / directory).mkdir()
    selected_rqs = list(QUESTIONS) if args.rq == "all" else [args.rq]
    for rq in selected_rqs:
        (run_dir / "raw" / rq).mkdir()

    mode = "report-only" if args.report_only else "execute"
    message = f"AE-1 interface only. {mode} mode is pending implementation."
    (run_dir / "logs" / "artifact.log").write_text(message + "\n", encoding="utf-8")
    write_json(run_dir / "environment.json", {
        "os": platform.system(),
        "os_release": platform.release(),
        "machine": platform.machine(),
        "python": platform.python_version(),
    })
    write_json(run_dir / "provenance.json", {
        "contract_version": 1,
        "run_id": run_dir.name,
        "started_utc": started.isoformat().replace("+00:00", "Z"),
        "mode": mode,
        "rq": args.rq,
        "selected_rqs": selected_rqs,
        "frozen_index": "reference-results/SOURCES.json" if args.report_only else None,
        "status": "not_implemented",
    })
    write_checksums(run_dir)
    print(run_dir)
    print(message, file=sys.stderr)
    return 3


if __name__ == "__main__":
    sys.exit(main())
