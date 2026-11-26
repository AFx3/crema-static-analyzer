#!/usr/bin/env bash

set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export ROOT="$(git -C "$HERE" rev-parse --show-toplevel)"
export RQ3="$HERE"

export DATASET="$ROOT/tests_and_target_repos"
export ORACLE="$ROOT/cqpl/artifact/RQ1_ORACLE_175.csv"

export RQ1_CLASSIFICATION="${RQ1_CLASSIFICATION:-$HERE/reference/RQ1_REFERENCE.tsv}"

export IMAGE="$(cat "$HERE/reference/image.txt")"

export GIT_PAGER=cat

exec python3 "$HERE/scripts/evaluate_rq3.py" "$@"
