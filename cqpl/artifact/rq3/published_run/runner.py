#!/usr/bin/env python3

import os
import re
import csv
import sys
import time
import shutil
import hashlib
import difflib
import subprocess
from pathlib import Path
from collections import Counter
from datetime import datetime

DATASET = Path(os.environ["DATASET"])
ORACLE = Path(os.environ["ORACLE"])
RQ3 = Path(os.environ["RQ3"])
IMAGE = os.environ["IMAGE"]

MODE = sys.argv[1] if len(sys.argv) > 1 else "pilot"

FAMILIES = {
    "a-code_c_ffi",
    "a-code_c_to_rust_alloc",
    "a-code_c_ffi_bodyless_gate",
}

PILOT = {
    "clean_mul_fn_ffi_no_errors",
    "branch_df_mem_leak_ffi",
    "cstr_cargo_df_ffi",
    "c_malloc_rust_free_clean",
    "c_malloc_rust_std_dealloc_ub",
    "b01_malloc_leak",
    "b02_malloc_free_clean",
    "b08a_rust_box_then_c_free_mismatch",
    "b08b_c_malloc_then_rust_dealloc_mismatch",
    "b29_strchr_return_not_alloc",
}

assert MODE in {"pilot", "all", "retry"}

EXPECTED_SHA = (
    "6a191f753d74fa49ed48418e5af81f70bf"
    "af89408782473f1a25f7147af2854a"
)

assert hashlib.sha256(ORACLE.read_bytes()).hexdigest() == EXPECTED_SHA

with ORACLE.open() as f:
    rows = [
        r for r in csv.DictReader(f)
        if r["test_name"].split("/")[0] in FAMILIES
    ]

assert len(rows) == 114
assert len({r["test_name"] for r in rows}) == 114

if MODE == "pilot":
    rows = [
        r for r in rows
        if Path(r["test_name"]).name in PILOT
    ]
    assert len(rows) == len(PILOT)


if MODE == "retry":
    previous = Path(os.environ["RQ3_RETRY_FROM"])

    with (previous / "results.tsv").open() as f:
        previous_rows = list(
            csv.DictReader(f, delimiter="\t")
        )

    retry_names = {
        r["test_name"]
        for r in previous_rows
        if r["status"] != "COMPLETED"
    }

    rows = [
        r for r in rows
        if r["test_name"] in retry_names
    ]

    assert len(rows) == len(retry_names)

rows.sort(key=lambda r: r["test_name"])


RUN = RQ3 / "runs" / (
    datetime.now().strftime("%Y%m%d_%H%M%S_%f") + "_" + MODE
)
RUN.mkdir(parents=True)

shutil.copy2(ORACLE, RUN / "oracle.csv")
shutil.copy2(__file__, RUN / "runner.py")

(RUN / "image.txt").write_text(IMAGE + "\n")
(RUN / "mode.txt").write_text(MODE + "\n")

print("RUN DIRECTORY:", RUN, flush=True)

# Check black_box availability without executing a benchmark.
def probe_black_box(feature=False):
    code = (
        "#![feature(bench_black_box)]\n" if feature else ""
    )
    code += (
        "pub fn probe(x: usize) -> usize "
        "{ std::hint::black_box(x) }\n"
    )

    result = subprocess.run(
        [
            "docker", "run", "--rm", "-i",
            "--network", "none",
            "--entrypoint", "/bin/bash", IMAGE,
            "-lc",
            "rustc --crate-type lib --emit=metadata "
            "-o /tmp/probe.rmeta -"
        ],
        input=code,
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
    )

    with (RUN / "black_box_probe.log").open("a") as f:
        f.write(
            f"feature={feature}, exit={result.returncode}\n"
            + result.stdout + "\n"
        )

    return result.returncode == 0


if probe_black_box():
    BLACK_BOX = "native"
elif probe_black_box(True):
    BLACK_BOX = "nightly_feature"
else:
    BLACK_BOX = "unavailable"

print("BLACK_BOX:", BLACK_BOX, flush=True)


def adapt_project(src, dst, case_dir):
    shutil.copytree(
        src, dst,
        ignore=shutil.ignore_patterns("target", ".git")
    )

    patches = []
    changes = set()

    def update(path, new):
        old = path.read_text()
        if old == new:
            return

        rel = str(path.relative_to(dst))

        patches.extend(difflib.unified_diff(
            old.splitlines(keepends=True),
            new.splitlines(keepends=True),
            fromfile="original/" + rel,
            tofile="adapted/" + rel,
        ))

        path.write_text(new)

    # Pin only the observed cc build dependency.
    manifest = dst / "Cargo.toml"
    old = manifest.read_text()

    new = re.sub(
        r'(?m)^([ \t]*)cc[ \t]*=[ \t]*"1\.2\.18"[ \t]*$',
        r'\1cc = "=1.0.72"',
        old
    )

    cc_changed = old != new

    if cc_changed:
        changes.add("cc_1.0.72")
        update(manifest, new)

    # Only migrate the lockfile format when dependencies
    # have not been changed.
    lock = dst / "Cargo.lock"

    if cc_changed:
        changes.add("regenerate_lockfile")
    elif lock.exists():
        old = lock.read_text()
        new = re.sub(
            r'(?m)^version = 4$', "version = 3",
            old, count=1
        )
        if new != old:
            changes.add("lockfile_v3")
            update(lock, new)

    # Handle flat grouped imports of C primitive types.
    raw_types = {"c_char", "c_int"}

    def adapt_import(match):
        names = [
            x.strip()
            for x in match.group(1).split(",")
            if x.strip()
        ]
        raw = [x for x in names if x in raw_types]
        rest = [x for x in names if x not in raw_types]

        if not raw:
            return match.group(0)

        parts = [
            "use std::os::raw::{" + ", ".join(raw) + "};"
        ]

        if rest:
            parts.append(
                "use std::ffi::{" + ", ".join(rest) + "};"
            )

        return " ".join(parts)

    uses_black_box = False

    for path in sorted(dst.rglob("*.rs")):
        old = path.read_text()

        new = re.sub(
            r'use std::ffi::\{([^{}]+)\};',
            adapt_import, old
        )

        new = re.sub(
            r'\bstd::ffi::(c_char|c_int)\b',
            r'std::os::raw::\1',
            new
        )

        if old != new:
            changes.add("c_type_imports")

        before = new

        new = re.sub(
            r'\bunsafe\s+extern\s+"C"(?=\s*\{)',
            'extern "C"', new
        )

        if before != new:
            changes.add("legacy_extern_syntax")

        if "std::hint::black_box" in new:
            uses_black_box = True

        update(path, new)

    if uses_black_box and BLACK_BOX == "nightly_feature":
        for name in ["src/main.rs", "src/lib.rs"]:
            path = dst / name

            if path.exists():
                old = path.read_text()
                if "#![feature(bench_black_box)]" not in old:
                    update(
                        path,
                        "#![feature(bench_black_box)]\n" + old
                    )
                    changes.add("bench_black_box")


    build = dst / "build.rs"

    if build.exists():
        old = build.read_text()

        new = old.replace(
            'Command::new("/usr/bin/clang-14")',
            'Command::new("/usr/lib/llvm-13/bin/clang")'
        )

        if new != old:
            update(build, new)
            changes.add("clang_14_to_13_native")


    fixture_only = {
        "b62_function_nofree",
        "b64_formal_nofree_fallback",
        "b66_nofree_no_liveness",
    }

    if src.name in fixture_only:
        assert not (dst / "build.rs").exists()
        assert {
            str(p.relative_to(dst))
            for p in dst.rglob("*.c")
        } == {"src/evidence.c"}
        changes.add("uncompiled_evidence_fixture")

    external_cases = {
        "b63_formal_nocapture",
        "b65_aliased_formal_nocapture",
        "b68_unresolved_no_attributes",
        "b69_conjunction_unavailable_control",
    }

    if src.name in external_cases:
        fixture = (
            Path(os.environ["ROOT"])
            / "cqpl/fixtures/ene1_external_library"
        )

        assert (fixture / "implementation.c").is_file()

        shutil.copytree(
            fixture,
            dst / "rq3_external_fixture"
        )

        build = dst / "build.rs"
        old = build.read_text()

        old_path = (
            "../../../cqpl/fixtures/"
            "ene1_external_library/implementation.c"
        )

        assert old.count(old_path) == 1

        update(
            build,
            old.replace(
                old_path,
                "rq3_external_fixture/implementation.c"
            )
        )

        changes.add("external_fixture_relocated")

        (case_dir / "external_fixture_sha256.txt").write_text(
            hashlib.sha256(
                (fixture / "implementation.c").read_bytes()
            ).hexdigest() + "\n"
        )

    if src.name == "b67_represented_body_suppression":
        build = dst / "build.rs"
        old = build.read_text()

        assert '.args(["-c", "-O0"])' in old

        update(
            build,
            old.replace(
                '.args(["-c", "-O0"])',
                '.args(["-c", "-O0", "-flto=thin"])'
            )
        )

        changes.discard("clang_14_to_13_native")
        changes.add("clang_14_to_13_lto")
        changes.add("represented_c_bitcode")


    if "clang_14_to_13_native" in changes:
        build = dst / "build.rs"
        old = build.read_text()

        pattern = '.args(["-c", "-O0"])'

        assert old.count(pattern) == 1

        update(
            build,
            old.replace(
                pattern,
                '.args(["-c", "-O0", "-fPIC"])'
            )
        )

        changes.add("native_external_fpic")

    (case_dir / "compatibility.patch").write_text(
        "".join(patches)
    )

    return cc_changed, sorted(changes)


CONTAINER_SCRIPT = r"""
set -euo pipefail


mkdir -p /tmp/rq3-bin

cat > /tmp/rq3-bin/cc <<'WRAPPER'
#!/bin/sh
exec /usr/lib/llvm-13/bin/clang -flto=thin "$@"
WRAPPER

cat > /tmp/rq3-bin/ar <<'WRAPPER'
#!/bin/sh
exec /usr/lib/llvm-13/bin/llvm-ar "$@"
WRAPPER

chmod +x /tmp/rq3-bin/cc /tmp/rq3-bin/ar

export PATH="/tmp/rq3-bin:/usr/lib/llvm-13/bin:$PATH"

export CARGO_NET_OFFLINE=true
export RUST_LOG=info
unset CARGO_TARGET_DIR

mkdir -p /tmp/rq3-project

tar -C /input --exclude=target -cf - . |
    tar -C /tmp/rq3-project -xf -

cd /tmp/rq3-project

if [ "$REGENERATE_LOCK" = "1" ]; then
    rm -f Cargo.lock
fi

if [ ! -f Cargo.lock ]; then
    timeout 60s cargo generate-lockfile --offline
fi

echo "=== EFFECTIVE LOCKFILE ==="
cat Cargo.lock

echo "=== METADATA ==="

timeout 60s cargo metadata \
    --offline --locked --format-version 1 \
    > /tmp/metadata.json

echo "METADATA_OK"
echo "=== FFICHECKER ANALYSIS ==="

RC=0

timeout -k 10s 300s \
    cargo ffi-checker --offline --locked \
    -- --precision_filter low || RC=$?
echo "FFICHECKER_COMMAND_EXIT_CODE=$RC"

echo "=== ENTRY POINTS ==="

if [ -d target/entry_points ]; then
    find target/entry_points -type f \
        -print -exec cat {} \;
fi

echo "=== BITCODE PATHS ==="

if [ -f target/bitcode_paths ]; then
    cat target/bitcode_paths
fi


if [ "$RC" = "0" ] && [ -s target/bitcode_paths ]; then

    VALID=1

    while IFS= read -r P || [ -n "$P" ]
    do
        if llvm-dis "$P" -o /dev/null; then
            echo "VALID_BITCODE: $P"
        else
            VALID=0
        fi
    done < target/bitcode_paths

    if [ "$VALID" = "1" ]; then
        echo "VALIDATED_BITCODE_OK"
    fi

    while IFS= read -r OBJ
    do
        MAGIC=$(od -An -tx1 -N4 "$OBJ" | tr -d '[:space:]')

        if [ "$MAGIC" = "7f454c46" ] &&
           ! grep -Fxq "$OBJ" target/bitcode_paths; then
            echo "NATIVE_EXTERNAL_OK"
        fi

        if grep -Fxq "$OBJ" target/bitcode_paths; then
            if llvm-dis "$OBJ" -o /tmp/external.ll; then
                if grep -Eq '^define .*@d3_observe[(]' /tmp/external.ll; then
                    echo "REPRESENTED_C_BODY_OK"
                fi
            fi
        fi

    done < <(
        find "$PWD/target/debug/build"             -name external.o -type f 2>/dev/null || true
    )

fi

echo "FFICHECKER_EXIT_CODE=$RC"
exit "$RC"
"""

(RUN / "container_script.sh").write_text(CONTAINER_SCRIPT)

FIELDS = [
    "test_name", "status", "exit_code", "wall_seconds",
    "warning_count", "pred_ml", "pred_df", "pred_uaf",
    "oracle_ml", "oracle_df", "oracle_uaf", "oracle_am",
    "adaptations",
]

counts = Counter()

with (RUN / "results.tsv").open("w") as out:
    writer = csv.DictWriter(
        out, fieldnames=FIELDS, delimiter="\t"
    )
    writer.writeheader()

    for i, row in enumerate(rows, 1):
        name = row["test_name"]
        src = DATASET / name

        case_dir = RUN / "cases" / name
        case_dir.mkdir(parents=True)

        dst = case_dir / "input"
        log = case_dir / "execution.log"

        print(
            f"[{i}/{len(rows)}] {name}",
            flush=True
        )

        rc = ""
        elapsed = 0.0
        warnings = []
        adaptations = []

        ml = df = uaf = ""

        try:
            cc_changed, adaptations = adapt_project(
                src, dst, case_dir
            )

            start = time.monotonic()

            with log.open("w") as f:
                result = subprocess.run(
                    [
                        "docker", "run", "--rm",
                        "--network", "none",
                        "--mount",
                        f"type=bind,src={dst},dst=/input,readonly",
                        "-e",
                        f"REGENERATE_LOCK={int(cc_changed)}",
                        "--entrypoint", "/bin/bash",
                        IMAGE, "-lc", CONTAINER_SCRIPT,
                    ],
                    stdout=f,
                    stderr=subprocess.STDOUT,
                )

            elapsed = time.monotonic() - start
            rc = result.returncode

            content = log.read_text(errors="replace")

            warnings = [
                line for line in content.splitlines()
                if "Bug info:" in line
                and "Possible bugs:" in line
            ]

            invoked = (
                '+ "/root/.cargo/bin/analyzer"' in content
            )

            entries = bool(re.search(
                r"(?m)^Entry: .+$", content
            ))

            bitcode = bool(re.search(
                r"(?m)^/tmp/rq3-project/target/.+\.bc$",
                content
            ))

            has_c_source = any(dst.rglob("*.c"))

            has_c_bitcode = bool(re.search(
                r"(?m)^/tmp/rq3-project/target/debug/build/.+$",
                content
            ))

            if rc == 124:
                status = "TIMEOUT"
            elif rc != 0:
                if "METADATA_OK" not in content:
                    status = "PREPARATION_FAILURE"
                elif not invoked:
                    status = "PRE_ANALYZER_FAILURE"
                else:
                    status = "ANALYZER_FAILURE"
            elif not (
                invoked and entries and bitcode
                and "Analyzing function:" in content
                and "FFICHECKER_EXIT_CODE=0" in content
                and "VALIDATED_BITCODE_OK" in content
            ):
                status = "INCOMPLETE_ANALYSIS"

            elif (
                "clang_14_to_13_native" in adaptations
                and "NATIVE_EXTERNAL_OK" not in content
            ):
                status = "REVIEW_NATIVE_EXTERNAL"

            elif (
                "represented_c_bitcode" in adaptations
                and "REPRESENTED_C_BODY_OK" not in content
            ):
                status = "REVIEW_C_BITCODE"

            elif (
                has_c_source
                and not has_c_bitcode
                and "uncompiled_evidence_fixture" not in adaptations
                and not (
                    "clang_14_to_13_native" in adaptations
                    and "NATIVE_EXTERNAL_OK" in content
                )
            ):
                status = "REVIEW_C_BITCODE"
            else:
                status = "COMPLETED"

                types = set()

                for warning in warnings:
                    tail = warning.split(
                        "Possible bugs: ", 1
                    )[1]

                    for item in tail.split(","):
                        item = item.strip()

                        if item not in {
                            "Memory Leakage",
                            "Double Free",
                            "Use After Free",
                        }:
                            break

                        types.add(item)

                ml = int("Memory Leakage" in types)
                df = int("Double Free" in types)
                uaf = int("Use After Free" in types)

        except Exception as exc:
            status = "RUNNER_FAILURE"
            (case_dir / "runner_error.txt").write_text(
                repr(exc) + "\n"
            )

        (case_dir / "warnings.txt").write_text(
            "\n".join(warnings) + "\n"
            if warnings else ""
        )

        writer.writerow({
            "test_name": name,
            "status": status,
            "exit_code": rc,
            "wall_seconds": round(elapsed, 3),
            "warning_count": len(warnings),
            "pred_ml": ml,
            "pred_df": df,
            "pred_uaf": uaf,
            "oracle_ml": int(int(row["ml_count"]) > 0),
            "oracle_df": int(int(row["df_count"]) > 0),
            "oracle_uaf": int(int(row["uaf_count"]) > 0),
            "oracle_am": int(
                int(row["allocator_mismatch_count"]) > 0
            ),
            "adaptations": ",".join(adaptations),
        })

        out.flush()
        counts[status] += 1

        print(
            f"  {status} | rc={rc} | "
            f"warnings={len(warnings)} | {elapsed:.2f}s",
            flush=True
        )

print("\n=== CAMPAIGN SUMMARY ===")

for status, count in sorted(counts.items()):
    print(status, count)

print("TOTAL:", len(rows))
print("RESULTS:", RUN / "results.tsv")
