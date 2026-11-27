#!/usr/bin/env bash
# Researcher-run smoke. Analyzes two existing fixtures and the bounded SVF producer suite.
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
root=$(cd -- "$here/.." && pwd -P)
if [[ ${1:-} == --help ]]; then
    printf '%s\n' 'Usage: bash scripts/smoke.sh PREFIX (set LLVM16_AS and optionally CQPL_SCRATCH_DIR)'
    exit 0
fi
[[ $# == 1 ]] || { echo 'Expected one installation prefix' >&2; exit 2; }
fixture=installation
stage='create evidence directory'
scratch=${CQPL_SCRATCH_DIR:-${TMPDIR:-/tmp}}
evidence_dir=$scratch
report_failure() {
    local status=$1
    if (( status != 0 )); then
        printf 'FAIL fixture=%s stage=%s exit_status=%s evidence=%s\n' \
            "$fixture" "$stage" "$status" "$evidence_dir" >&2
    fi
}
trap 'report_failure "$?"' EXIT

scratch=$(realpath -m -- "$scratch")
mkdir -p -- "$scratch"
out=$(mktemp -d "$scratch/cqpl-smoke.XXXXXXXX")
evidence_dir=$out
printf 'Smoke evidence: %s\n' "$out"
exec > >(tee "$out/smoke.log") 2>&1

stage=prerequisites
for tool in python3 timeout tar sha256sum find grep; do
    command -v "$tool" >/dev/null || { printf 'Missing smoke prerequisite: %s\n' "$tool" >&2; exit 1; }
done
prefix=$(realpath -e -- "$1")
source "$here/runtime.sh"
: "${LLVM16_AS:?Set LLVM16_AS to LLVM 16.0.4 llvm-as}"
[[ $LLVM16_AS == /* && -x $LLVM16_AS ]] || die "LLVM16_AS must be an absolute executable path"
as_version=$("$LLVM16_AS" --version)
[[ $as_version =~ version[[:space:]]+16\.0\.4([[:space:]]|$) ]] ||
    die "LLVM16_AS must be LLVM 16.0.4"
clang=$(resolve_clang)
stage='verify installation'
bash "$here/verify.sh" "$prefix"
export TMPDIR="$out" CREMA_SCRATCH_DIR="$out/scratch" CARGO_NET_OFFLINE=true
unset CARGO_TARGET_DIR
stage='verify inputs and read profile'
(cd "$root" && sha256sum --quiet -c reference-results/INPUTS_SHA256SUMS)
profile="$root/cqpl/analysis_profiles/full_memory_safety_v1.json"
python3 - "$profile" > "$out/profile.args" <<'PY'
import json, sys
for flag in json.load(open(sys.argv[1], encoding="utf-8"))["crema_flags"]:
    print(flag)
PY
mapfile -t flags < "$out/profile.args"

cd "$out"
for subject in a-code_full_rust/clean_alloc_read_and_drop a-code_c_to_rust_alloc/c_malloc_c_free_clean; do
    fixture=$subject
    stage='prepare fixture'
    name=${subject##*/}
    case_dir="$out/$name"
    evidence_dir=$case_dir
    mkdir -p "$case_dir/subject"
    # Use the current tracked fixture sources without copying any build outputs.
    fixture_files=(Cargo.toml Cargo.lock src/main.rs)
    if [[ $subject == a-code_c_to_rust_alloc/* ]]; then
        fixture_files+=(build.rs src/ffi.c)
    fi
    (cd "$root/tests_and_target_repos/$subject" && tar -cf - "${fixture_files[@]}") |
        tar -xf - -C "$case_dir/subject"
    (cd "$case_dir/subject" && sha256sum "${fixture_files[@]}" > "$case_dir/inputs.sha256")
    # RQ1 sets a CREMA entry override only for fixtures listed in this map.
    entry=$(python3 - "$root/cqpl/regression/reference/entry_overrides.json" "$subject" <<'PYENTRY'
import json, sys
with open(sys.argv[1], encoding="utf-8") as handle:
    print(json.load(handle).get(sys.argv[2], ""))
PYENTRY
    )
    entry_args=()
    if [[ -n $entry ]]; then
        entry_args=(--entry "$entry")
    fi
    stage='CREMA export (crema.log)'
    timeout --kill-after=10s 300s "$prefix/bin/crema" "$case_dir/subject" "${flags[@]}" "${entry_args[@]}" \
        --annotated-icfg-out "$case_dir/graph.json" \
        --allocation-identity-out "$case_dir/identity.json" --analysis-out-dir "$case_dir/analysis" \
        --cargo-plan-out "$case_dir/plan.json" --semantic-coverage-out "$case_dir/coverage.json" \
        > "$case_dir/crema.log" 2>&1
    stage='verify private FFI and SVF evidence (crema.log)'
    run_dir=$(sed -n 's/^CREMA_SCRATCH_RUN=//p' "$case_dir/crema.log")
    [[ $run_dir == "$CREMA_SCRATCH_DIR/"* && -s $run_dir/ffi_functions.json ]] ||
        die "missing private FFI summary"
    if grep -Fq 'Failed to load FFI functions' "$case_dir/crema.log"; then
        die "CREMA reported an FFI metadata read failure"
    fi
    if [[ $subject == a-code_c_to_rust_alloc/* ]]; then
        find "$run_dir" -name LLVM_MEMORY_EFFECTS_V1.json -size +0c | grep .
        find "$run_dir" -name SVF_SOLVED_POINTS_TO_V1.json -size +0c | grep .
        [[ -s $run_dir/target/libffi.a ]] || die "missing private native library"
    fi
    query="$root/cqpl/queries_v3/leak_normal_completion.cqpl"
    stage='CQPL query (query.stderr)'
    timeout --kill-after=10s 30s "$prefix/bin/cqpl_checker" "$case_dir/graph.json" "$query" \
        --json --explain-json "$case_dir/explain.json" --explain-max-witnesses 128 \
        > "$case_dir/result.json" 2> "$case_dir/query.stderr"
    stage='verify fixture inputs'
    (cd "$case_dir/subject" && sha256sum --quiet -c "$case_dir/inputs.sha256")
    stage='validate explanation and compare frozen ML result'
    python3 - "$root/reference-results/rq1/campaign/PRIMARY_RESULTS.tsv" "$subject" "$case_dir" <<'PY'
import csv, json, sys
from pathlib import Path

with open(sys.argv[1], newline="", encoding="utf-8") as handle:
    expected, = (row for row in csv.DictReader(handle, delimiter="\t")
                 if row["target_id"] == sys.argv[2] and row["query_id"] == "ML")
case = Path(sys.argv[3])
result = json.loads((case / "result.json").read_text())
explanation = json.loads((case / "explain.json").read_text())
if not isinstance(explanation, dict) or explanation.get("schema") != "cqpl_explanation_v1":
    sys.exit("Invalid explanation schema (expected cqpl_explanation_v1)")
entry = json.loads((case / "graph.json").read_text())["entry"]
assessment = explanation.get("assessment")
if (not isinstance(entry, str) or not entry or explanation.get("entry") != entry
        or explanation.get("result") != result["result"]
        or not isinstance(assessment, dict)
        or assessment.get("subresult") != result["assessment"]["subresult"]):
    sys.exit("Explanation entry, result or assessment is inconsistent with the model and query result")
findings = explanation.get("supporting_findings", [])
if not isinstance(findings, list) or any(
    not isinstance(finding, dict)
    or not isinstance(finding.get("kind"), str)
    or not isinstance(finding.get("allocation"), str)
    or not isinstance(finding.get("evidence"), list)
    for finding in findings
):
    sys.exit("Invalid supporting_findings array in explanation")
observed = (result["result"], result["assessment"]["subresult"], str(len(findings)))
frozen = (expected["result"], expected["subresult"], expected["finding_count"])
if observed != frozen:
    sys.exit(f"{sys.argv[2]}: observed {observed}, frozen {frozen}")
print(f"PASS {sys.argv[2]} ML result, assessment and finding count")
PY
done

fixture='EFX1 producer suite'
stage='SVF producer fixtures (see EFX1 evidence path in smoke.log)'
evidence_dir=$out
CREMA_CLANG="$clang" SVF_EXAMPLE="$prefix/bin/svf-example" \
    SVF_EXAMPLE_BINARY="$prefix/libexec/svf-example" LLVM16_AS="$LLVM16_AS" \
    timeout --kill-after=10s 300s bash "$root/cqpl/scripts/run_efx1_producer_fixtures.sh"
printf 'PASS bounded smoke (%s)\n' "$out"
