#!/usr/bin/env bash
set -euo pipefail
[[ $# == 5 || $# == 6 ]] || { echo "Usage: $0 REPOSITORY RELEASE RUSTY_ZIP REGISTRY_TAR NEW_OUTPUT [REVIEWED_ORACLE_TSV]" >&2; exit 2; }
ROOT=$(realpath "$1"); RELEASE=$(realpath "$2"); ARCHIVE=$(realpath "$3"); CACHE=$(realpath "$4"); OUT=$(realpath -m "$5")
HERE=$(cd -- "$(dirname -- "$0")" && pwd -P); ART=$(dirname "$HERE")
[[ ! -e "$OUT" && "$OUT/" != "$ROOT/"* ]] || { echo 'Output must be new and outside repository' >&2; exit 2; }
ORACLE=()
[[ $# == 5 ]] || ORACLE=(--reviewed-oracle "$(realpath "$6")")
(cd "$ART" && sha256sum -c SHA256SUMS)
(cd "$HERE" && sha256sum -c SHA256SUMS)
python3 "$HERE/run_rusty_baseline.py" --repository "$ROOT" --archive "$ARCHIVE" --cache "$CACHE" --check-only
mkdir -p "$OUT"
# Exclusive access to the frozen CREMA worktree is required. Run sequentially.
bash "$ART/scripts/run_rusty_external.sh" "$ROOT" "$RELEASE" "$ARCHIVE" "$OUT/cqpl" 2>&1 | tee "$OUT/CQPL.log"
python3 -u "$HERE/run_rusty_baseline.py" --repository "$ROOT" --archive "$ARCHIVE" --cache "$CACHE" --out "$OUT/rusty" 2>&1 | tee "$OUT/RUSTY.log"
python3 "$HERE/report_comparison.py" --cqpl "$OUT/cqpl" --rusty "$OUT/rusty" --out "$OUT/tables" "${ORACLE[@]}" 2>&1 | tee "$OUT/COMPARISON.log"
(cd "$OUT" && find . -type f ! -name COMPARISON_SHA256SUMS ! -path './cqpl/build-targets/*' ! -path './cqpl/subjects/*/target/*' -print0 | sort -z | xargs -0 sha256sum > COMPARISON_SHA256SUMS && sha256sum -c COMPARISON_SHA256SUMS > /dev/null)
echo "COMPARISON COMPLETE: $OUT/tables/RESULTS.md"
