# CREMA and CQPL publication artifact

These are provisional native Artifact Evaluation instructions. CREMA constructs annotated Rust/C control-flow models. CQPL checks the frozen memory-safety queries against those models. RQ1 evaluates 175 labeled projects, RQ2 compares four baseline tools and a qualitative external RUSTY dataset, and RQ3 examines real-world projects with manually reviewed findings.

The native installation has passed local build, relocation, smoke and regression checks. Independent clean-host reconstruction remains unvalidated. A Docker distribution is planned.

## Requirements and installation

Use Linux x86-64, Python 3.10 or later, Git with historical objects including `efae4b9`, and a non-root Docker-enabled account for RQ2. Preparation requires network access to the pinned Docker Hub images and locked packages. Obtain authorized RQ3 and paired external RUSTY archives separately. Their distribution and licensing remain unresolved. Allow substantial disk space for image layers, compiler dependencies, disposable subject copies and raw evidence.

The native toolchain uses Rust nightly-2024-11-21, Clang 14, GCC/G++ 11.4, LLVM 16.0.4 and SVF 3.1. The exact Z3, jsoncpp, component, source and compiler pins and space estimates are in [the build guide](scripts/BUILD.md). Baseline images, dataset identities, adaptation provenance and access restrictions are in [the acquisition matrix](baselines/README.md).

For a new installation, prepare the source and native dependencies using the commands in the build guide, set its documented environment variables and run:

```bash
bash scripts/bootstrap.sh
bash scripts/verify.sh
export LLVM16_AS="$CQPL_DEPS_DIR/llvm/bin/llvm-as"
bash scripts/smoke.sh "$CQPL_PREFIX"
```

An existing validated installation can be reused by setting `CQPL_PREFIX` and running `bash scripts/verify.sh "$CQPL_PREFIX"` and the bounded smoke command above. Local validation covered 639 CREMA tests, 352 CQPL tests, 37 SVF equivalence outputs and relocated installation paths.

## Workspace and input preparation

The default workspace is `cqpl-evaluation/` at the checkout root, with `results/` and `scratch/`. The launcher creates them. Set `--work-root "$EVAL_ROOT"` for another location. Explicit `--output-root` and `--scratch-root` override the respective workspace paths. Paths can contain spaces.

For each selection, run preparation with `--fetch-cargo` as appropriate. Set `PREPARED` to the printed preparation run's `prepared.json`. Later stages accept `--prepared "$PREPARED"` and recheck its inputs. Preparation is outside analysis timing. Keep the preparation scratch directory available.

The receipt and its preparation provenance must be sealed by that run's
`SHA256SUMS` and record a completed preparation covering the requested RQs
and baselines. Explicit input paths may repeat a receipt value. A conflicting
path is rejected. The normal preflight checks input checksums and runtime
dependencies again. Use the same `--rq` and `--baseline` selection for
single-comparison preparation, preflight, pilot and execution.

```bash
export CQPL_PREFIX=/absolute/path/to/verified-install
export EVAL_ROOT=/absolute/path/to/evaluation-workspace
export RQ3_ARCHIVE=/absolute/path/to/authorized-rq3-postfix-and-review-inputs.tar.gz

python3 -B artifact.py --rq all --work-root "$EVAL_ROOT" \
  --rq3-archive "$RQ3_ARCHIVE" --prepare --fetch-cargo
export PREPARED=/absolute/path/to/printed-preparation-run/prepared.json
python3 -B artifact.py --rq all --work-root "$EVAL_ROOT" --prepared "$PREPARED" --preflight --check-cargo
python3 -B artifact.py --rq all --work-root "$EVAL_ROOT" --prepared "$PREPARED" --pilot 4 --repetitions 3
```

The pinned RUSTY external source is Zenodo DOI 10.5281/zenodo.16677331. Preparation checks its original archive and per-file hashes. The RQ3 archive supplies the exact nine snapshots and configurations. No upstream updates are substituted. When selecting a single RQ, use its matching `--rq` and, for RQ2, its `--baseline` on preparation and preflight as well as execution.

## Execution

Publication measurements use one repetition. RQ1's validated pilot used three repetitions, while RQ2 pilots used one. The RQ3 pilot was voluntarily interrupted during Whisper, and the seven-project campaign was run directly.

```bash
python3 -B artifact.py --rq rq1 --work-root "$EVAL_ROOT" --prepared "$PREPARED" --repetitions 1
python3 -B artifact.py --rq rq2 --baseline ffichecker --work-root "$EVAL_ROOT" --prepared "$PREPARED" --repetitions 1
python3 -B artifact.py --rq rq2 --baseline rusty --work-root "$EVAL_ROOT" --prepared "$PREPARED" --repetitions 1
python3 -B artifact.py --rq rq2 --baseline pincer --work-root "$EVAL_ROOT" --prepared "$PREPARED" --repetitions 1
python3 -B artifact.py --rq rq2 --baseline mirilli --work-root "$EVAL_ROOT" --prepared "$PREPARED" --repetitions 1
python3 -B artifact.py --rq rq2 --baseline rusty-external --work-root "$EVAL_ROOT" --prepared "$PREPARED" --repetitions 1
python3 -B artifact.py --rq all --work-root "$EVAL_ROOT" --prepared "$PREPARED" --repetitions 1
```

For individual optional pilots add `--pilot 4 --repetitions 1`. The RQ3 paper cohort comprises seven projects. The default RQ3 invocation evaluates the original nine-project cohort. After RQ3 preparation, `--prepared` provides its archive and Cargo home. For an explicit invocation set `RQ3_CARGO_HOME` to the `--cargo-home` value in `prepared.json`.

```bash
export RQ3_CARGO_HOME="$(python3 -c 'import json,os; a=json.load(open(os.environ["PREPARED"]))["reuse_argv"]; print(a[a.index("--cargo-home")+1])')"
python3 -B artifact.py --rq rq3 --work-root "$EVAL_ROOT" \
  --rq3-archive "$RQ3_ARCHIVE" --cargo-home "$RQ3_CARGO_HOME" \
  --rq3-project noGenerator --rq3-project skip-list-test --rq3-project rusant \
  --rq3-project napkin-math-test --rq3-project shared-register \
  --rq3-project Whisper-rs-example --rq3-project lock-free --repetitions 1
```

## Reports and methods

Every invocation prints its unique result directory. Tables are under `tables/`, with CSV, JSON, Markdown and LaTeX forms. Use report-only mode to regenerate from a completed sealed run or frozen records. The latter needs the authorized RQ3 and paired external archives for those reports.

```bash
python3 -B artifact.py --rq rq1 --work-root "$EVAL_ROOT" --report-only --from-run /absolute/path/to/sealed-rq1-run
python3 -B artifact.py --rq all --work-root "$EVAL_ROOT" --report-only --frozen \
  --rq3-archive "$RQ3_ARCHIVE" --rusty-paired-archive /absolute/path/to/authorized-rusty-external-paired.tar.gz
(cd /absolute/path/to/sealed-rq1-run && sha256sum -c SHA256SUMS)
```

Report-only runs create new directories and leave source evidence intact. The scientific outputs include `rq1_paper_exact`, `rq1_metrics`, `rq1_per_property`, `rq1_global_micro`, `rq1_coverage`, `rq1_timing_summary`, `rq1_timing_breakdown`, `rq1_timing_by_family`, `rq1_timing_per_project` and `rq1_timing_per_query`. RQ2 provides `rq2_{ffichecker,rusty,pincer,mirilli}_by_{property,family}`, `rq2_runtime`, `rq2_rusty_external_ds` and the external annotation, diagnostic and coverage tables. RQ3 provides `rq3_realworld`, `rq3_query_outcomes` and `rq3_project_runtime`.

RQ1 uses the evidence-qualified query classifier and DF_NORMAL for primary double-free results. DF_FULL is diagnostic. FFIChecker combines UAF and AM, RUSTY uses four properties, Pincer uses DF and UAF, and MiriLLI uses the operation-based diagnostic review. Comparisons use each tool's recorded paired cohort and exclusions. Metrics sum confusion counts before computing rates. External RUSTY annotations and RQ3 reviewed findings do not provide exhaustive negative or false-negative oracles.

The existing RQ2 pairing protocol also requires the frozen eligibility flag.
Consequently a newly successful attempt of a historically excluded cell
remains outside the paired tables. Its fresh status and prediction are retained
for review. Changing that eligibility policy requires separate scientific
approval.

RQ3 review transfers the archived leak adjudications only for matching witnesses and transfers the documented double-free false alarm only for the matching explanation and assessment. Timing protocol `ae-3.1-subprocess-v2` sums one CREMA subprocess and the applicable CQPL query subprocesses. See [timing details](evaluation/TIMING.md). Native and heterogeneous baseline container boundaries do not establish comparable speedups.

Historical archives need an authorized distribution mechanism. Licensing and redistribution checks and future Docker packaging remain pending. Consult [the complete evaluation contract](evaluation/README.md), [input provenance](reference-results/README.md) and [the build guide](scripts/BUILD.md).
