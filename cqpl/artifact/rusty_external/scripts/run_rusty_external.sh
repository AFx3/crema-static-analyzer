#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: bash $0 REPOSITORY RELEASE ORIGINAL_RUSTY_ZIP NEW_OUTPUT [--preflight]" >&2
    exit 2
}
[[ $# == 4 || ( $# == 5 && $5 == --preflight ) ]] || usage
ROOT=$(realpath "$1")
RELEASE=$(realpath "$2")
ARCHIVE=$(realpath "$3")
OUT=$(realpath -m "$4")
MODE=${5-}
ART=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
[[ "$OUT/" != "$ROOT/"* ]] || { echo 'Output must be outside the repository' >&2; exit 2; }
[[ -f "$ARCHIVE" && -d "$RELEASE/bootstrap/tmp" && -e "$ROOT/.git" ]] || { echo 'Missing archive, bootstrap/tmp, or Git worktree' >&2; exit 2; }
[[ ! -e "$OUT" ]] || { echo "Output already exists: $OUT" >&2; exit 2; }
(cd "$ART" && sha256sum -c SHA256SUMS)
mkdir -- "$OUT"
export RUSTUP_TOOLCHAIN=nightly-2024-11-21
export CARGO_INCREMENTAL=0 CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=2
export CREMA_CLANG=/usr/bin/clang-14 GIT_PAGER=cat
export TMPDIR="$RELEASE/bootstrap/tmp"
unset CARGO_TARGET_DIR PYTHONOPTIMIZE
SYSROOT=$(rustup run "$RUSTUP_TOOLCHAIN" rustc --print sysroot)
export LD_LIBRARY_PATH="$SYSROOT/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
args=()
[[ -z "$MODE" ]] || args+=("$MODE")
printf 'OUTPUT: %s\n' "$OUT"
# Do not run simultaneously with another CREMA/SVF experiment in this worktree.
python3 -u "$ART/scripts/run_rusty_external.py" "$ROOT" "$RELEASE" "$ARCHIVE" "$OUT" "${args[@]}" 2>&1 | tee "$OUT/RUSTY_FINAL_REPORT.txt"
if [[ "$MODE" == --preflight ]]; then
    echo 'PREFLIGHT COMPLETE (no analysis performed)'
    exit 0
fi
python3 "$ART/scripts/report_rusty_external.py" --campaign "$OUT" --out "$OUT/tables" 2>&1 | tee "$OUT/REPORTING.log"
python3 - "$OUT" <<'PY'
import json, sys
from pathlib import Path
out = Path(sys.argv[1])
p = json.loads((out/'tables/REPORT_PROVENANCE.json').read_text())
assert p['report_status'] == 'INPUTS_AND_RAW_QUERY_RECORDS_VERIFIED'
assert p['monitored_input_files'] == 62 and p['lock_order_only_changes'] == 0
assert p['dataset_cases'] == 12 and p['complete_cases'] == 10
assert p['successful_five_query_rows'] == 50 and p['successful_primary_rows'] == 40
print('PASS: expected coverage, exact input hashes and raw query records')
PY
(
    cd "$OUT"
    sha256sum RUSTY_FINAL_REPORT.txt REPORTING.log RUSTY_FINAL_EVIDENCE.zip \
        PROVENANCE.json SUMMARY.json INPUT_SHA256SUMS.json COVERAGE.tsv \
        ALL_FIVE_QUERY_RESULTS.tsv PRIMARY_RESULTS.tsv FROZEN_DETECTION_POLICY.py \
        run_rusty_external.py tables/* > REPORT_SHA256SUMS
    sha256sum -c REPORT_SHA256SUMS
)
echo "REPORT: $OUT/tables/RESULTS.md"
echo "EVIDENCE: $OUT/RUSTY_FINAL_EVIDENCE.zip"
echo 'RUSTY EXTERNAL REPLAY COMPLETE'
