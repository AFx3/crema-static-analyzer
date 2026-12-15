"""Execution and log interpretation adapted from the measured rCanary runner."""
import os
import re
import shlex
import subprocess
import time
from uuid import uuid4

from evaluation.run_io import save, sha, utc

TIMEOUT = 1800


def clean_ansi(text):
    return re.sub(
        r"\x1b\[[0-?]*[ -/]*[@-~]", "", text
    )

def selected_target_seen(log, original):
    crate = original["cargo_target"].replace("-", "_")
    source = original["cargo_target_source"]

    for line in log.splitlines():
        marker = 'Command is: "/opt/cargo/bin/rap"'

        if marker not in line:
            continue

        try:
            command = line.split("Command is: ", 1)[1]
            args = shlex.split(command)

            if "--crate-name" not in args:
                continue

            index = args.index("--crate-name")

            if args[index + 1] != crate:
                continue

            if (
                source in args
                or "/tmp/subject/" + source in args
                or "./" + source in args
            ):
                return True

        except (ValueError, IndexError):
            continue

    return False

CONTAINER_SCRIPT = r'''
set -euo pipefail

mkdir -p /tmp/subject /tmp/rcanary-cache

cp -a /fixture/. /tmp/subject/
cp -a /dependency-cache/. /tmp/rcanary-cache/

cd /tmp/subject

echo "=== INPUT CHECKSUMS BEFORE ==="
sha256sum Cargo.toml Cargo.lock

echo "=== RCANARY INVOCATION ==="

set +e

timeout --kill-after=10s "${RCANARY_TIMEOUT}s" \
    cargo rap -mleak -- --locked --offline "$@"

RC=$?

set -e

echo "=== RCANARY EXIT_CODE=$RC ==="

echo "=== INPUT CHECKSUMS AFTER ==="
sha256sum Cargo.toml Cargo.lock

if [[ "$RC" -eq 0 ]]; then
    echo "=== RCANARY INVOCATION COMPLETED ==="
fi

exit "$RC"
'''

def interpret(log, original, rc, watchdog_timeout, input_integrity):
    log = clean_ansi(log)
    diagnostics = [
        line for line in log.splitlines()
        if re.search(
            r"RAP\|WARN\|:.*RCanary: Leak Function:\s*Unsat\b",
            line
        )
    ]

    candidates = [
        line for line in log.splitlines()
        if re.search(
            r"RAP\|WARN\|:.*RCanary: LeakItem Candidates:",
            line
        )
    ]

    starts = len(re.findall(
        r"RAP\|INFO\|:\s*Start analysis with RAP\.",
        log
    ))

    finishes = len(re.findall(
        r"RAP\|TRACE\|:\s*analysis done\b",
        log
    ))

    target_seen = selected_target_seen(log, original)

    cargo_finished = bool(re.search(
        r"^\s*Finished\s+",
        log,
        flags=re.MULTILINE,
    ))

    invocation_completed = (
        "=== RCANARY INVOCATION COMPLETED ===" in log
    )

    error_lines = [
        line for line in log.splitlines()
        if re.search(
            r"RAP\|ERROR\|"
            r"|panicked at"
            r"|internal compiler error"
            r"|^\s*error(?:\[[A-Z0-9]+\])?:",
            line,
            flags=re.IGNORECASE,
        )
    ]

    inside_checksums = all(
        log.count(
            original[key] + "  " + filename
        ) == 2
        for key, filename in (
            ("cargo_manifest_sha256", "Cargo.toml"),
            ("cargo_lock_sha256", "Cargo.lock"),
        )
    )

    if not input_integrity:
        status = "INPUT_DRIFT"

    elif watchdog_timeout or rc == 124 or (
        "Process killed due to timeout." in log
    ):
        status = "TIMEOUT"

    elif rc in (125, 126, 127):
        status = "INFRASTRUCTURE_ERROR"

    elif rc != 0:
        status = "EXECUTION_FAILED"

    elif error_lines:
        status = "REPORTED_ERROR"

    elif not invocation_completed:
        status = "INCOMPLETE_INVOCATION"

    elif not inside_checksums:
        status = "CONTAINER_INPUT_UNVERIFIED"

    elif starts == 0 or starts != finishes:
        status = "INCOMPLETE_ANALYSIS"

    elif not target_seen:
        status = "TARGET_UNVERIFIED"

    elif not cargo_finished:
        status = "CARGO_COMPLETION_UNVERIFIED"

    else:
        status = "OK"

    predicted = bool(diagnostics) if status == "OK" else None

    return {
        "status": status,
        "rcanary_prediction": predicted,
        "analysis_starts": starts,
        "analysis_finishes": finishes,
        "target_seen": target_seen,
        "cargo_finished": cargo_finished,
        "invocation_completed": invocation_completed,
        "input_integrity": input_integrity,
        "container_input_checksums": inside_checksums,
        "leak_reports": len(diagnostics),
        "leak_candidates": len(candidates),
        "error_lines": len(error_lines),
    }, (diagnostics, candidates, error_lines)


def execute(out, ready, originals, cache, image, verify_subject):
    records = []
    run_id = uuid4().hex
    for index, row in enumerate(ready, 1):
        name = row["target_id"]
        original = originals[name]
        tag = name.replace("/", "__")
        subject = verify_subject(original)
        raw = out / "raw" / tag
        raw.mkdir(parents=True)
        container_name = (
            f"cqpl-rcanary-{run_id}-{index}"
        ).lower()

        argv = [
            "docker", "run", "--rm",
            "--name", container_name,
            "--platform", "linux/amd64",
            "--network", "none",
            "--user", f"{os.getuid()}:{os.getgid()}",
            "--mount",
            f"type=bind,src={subject},dst=/fixture,readonly",
            "--mount",
            f"type=bind,src={cache},dst=/dependency-cache,readonly",
            "-e", "HOME=/tmp",
            "-e", "CARGO_HOME=/tmp/rcanary-cache",
            "-e", "CARGO_TARGET_DIR=/tmp/cargo-target",
            "-e", "RUSTUP_TOOLCHAIN=nightly-2024-10-12",
            "-e", "RAP_LOG=trace",
            "-e", "RAP_CLEAN=true",
            "-e", "RAP_RECURSIVE=none",
            "-e", "CARGO_NET_OFFLINE=true",
            "-e", "CARGO_TERM_COLOR=never",
            "-e", "RUST_BACKTRACE=1",
            "-e", f"RCANARY_TIMEOUT={TIMEOUT}",
            image,
            "bash", "-ec", CONTAINER_SCRIPT,
            "rcanary",
            *original["cargo_args"],
        ]

        save(raw / "argv.json", argv)

        print(
            f"\n[{index:02d}] {name}",
            flush=True
        )

        started_utc = utc()
        started = time.monotonic()
        watchdog_timeout = False

        with (raw / "output.log").open("w") as stream:
            try:
                result = subprocess.run(
                    argv,
                    stdout=stream,
                    stderr=subprocess.STDOUT,
                    timeout=TIMEOUT + 60,
                    check=False,
                )

                rc = result.returncode

            except subprocess.TimeoutExpired:
                watchdog_timeout = True
                rc = 124

                subprocess.run(
                    ["docker", "rm", "-f", container_name],
                    stdout=stream,
                    stderr=subprocess.STDOUT,
                    check=False,
                    timeout=30,
                )

        elapsed = time.monotonic() - started

        try:
            verify_subject(original)
            intact = True
        except (OSError, ValueError):
            intact = False
        path = raw / "output.log"
        observed, details = interpret(path.read_text(errors="replace"), original, rc, watchdog_timeout, intact)
        record = dict(observed, target_id=name, origin=original["origin"], expected_ml=original["expected_ml"],
                      exit_code=rc, watchdog_timeout=watchdog_timeout, started_utc=started_utc,
                      elapsed_seconds=elapsed, raw_log_sha256=sha(path),
                      raw_log=path.relative_to(out).as_posix())
        for field in ("source_tree_sha256", "cargo_lock_sha256", "cargo_plan_sha256"):
            record[field] = original[field]
        for label, lines in zip(("leak-diagnostics", "leak-candidates", "errors"), details):
            (raw / f"{label}.txt").write_text("".join(f"{line}\n" for line in lines))
        save(raw / "result.json", record)
        records.append(record)
        save(out / "records.json", records)
        if not intact:
            raise ValueError(f"Frozen input modified for {name}")
    return records
