# AE-3.1 timing protocol

All new elapsed measurements use monotonic wall-clock nanoseconds from `perf_counter_ns()`. RQ1 timing tables display seconds to six decimal places. The protocol identifier travels with receipts and report bundles. AE-3 measurements retain `ae-3-runner-v1`. Reference-only bundles use `unmeasured`.

## Native intervals

| Interval | AE-3.1 start and end |
|---|---|
| Input preparation | Immediately before the per-subject copy or snapshot extraction through return of the preparation function. Includes assembling analyzer arguments and inline snapshot validation. The separate source-tree preventive hash and subsequent integrity checks are outside this interval. |
| Standalone subject compilation | Starts before launching its Cargo command and ends at exit or timeout cleanup. There is no standalone compilation stage in new internal RQ1/RQ2 or RQ3 attempts. The external adapter retains its independently measured historical build gate. |
| CREMA and individual CQPL subprocesses | Immediately before launch, after command receipt and log setup, through process exit or timeout cleanup. CREMA includes launcher checks, internal Cargo compilation, MIR extraction, native preparation it invokes, and model export. CQPL includes the required explanation write. Receipt serialization, model and explanation validation, and evidence copies are outside the interval. |
| Primary analysis | Sum of one CREMA receipt and the elapsed receipts for the four primary CQPL queries. This is wall-clock time spent in sequential configured invocations, including their launches. Inter-stage runner gaps are outside the sum. |
| DF_FULL | Its independent CQPL subprocess receipt. |
| Complete analysis | Primary analysis plus the DF_FULL receipt. |
| Total experimental runtime | Entry into `artifact.py main()` through preflight, execution, scratch cleanup and reporting, immediately before final provenance serialization and sealing. Recorded for the execution invocation only. Separate preparation commands, installation and acquisition are outside it. |

Failed and timed-out subprocesses retain elapsed receipts, including timeout cleanup. A failed aggregate retains the elapsed sum of attempted invocations and is excluded from successful aggregates. An unlaunched stage has unavailable time. Receipt boundaries exclude harness copies, preventive checks, dependency acquisition, image downloads and report generation from primary analysis. Checks and preparation performed by the installed launcher or inside the analyzer are part of the complete invocation and cannot be isolated by this runner.

The AE-3 RQ1 timer started before disposable input preparation, recorded a producer-inclusive timestamp after the post-producer source hash, recorded primary after the last primary result and explanation validation, and recorded complete after the diagnostic result validation. The prebuild, producer and query receipts independently ran from before log open through log close, before receipt serialization. See `9e5300d:evaluation/cqpl_run.py:197–254` and `9e5300d:evaluation/run_io.py:105–131`. The old broad spans remain evidence of that protocol. The old producer and query receipts remain attributable to their invoked stages, with their original log-wrapper boundary and prebuild-conditioned environment. Input-only time and monotonic campaign runtime were never recorded. No AE-3.1 primary or complete time is backfilled.

### Preliminary build decision

The AE-3 standalone build placed all outputs under `work/prebuild-target`. `execution_env()` removes inherited `CARGO_TARGET_DIR`. The installed launcher supplies compilers and private scratch, and the application-mode profile enables DEP1. CREMA selects a private target directory and runs its own Cargo build and wrapper phases there. No argument, environment variable, or artifact lookup passes the standalone output into CREMA. The prebuild additionally served as a validation gate and could warm Cargo or filesystem caches; the offline lock/cache preflight and source-integrity checks remain, and CREMA compilation failure still fails the attempt. Removal eliminates that redundant compiler invocation and its incidental cache effects. See [environment and attempt](cqpl_run.py), [launcher](../scripts/crema-launcher), [private target selection](../crema/src/main.rs#L850), and [DEP1 Cargo arguments](../crema/src/cargo_project.rs#L925).

## Comparator boundaries

The historical envelopes are retained as raw evidence where collected. The new per-stage Docker receipts are separate from those envelopes. Docker time includes startup, teardown, and any timeout cleanup performed inside its wrapper. Offline image selection and cache hydration occur outside the analysis receipts. In-container setup remains inseparable where the historical driver runs preparation and analysis in one invocation.

| Adapter | AE-3 interval | AE-3.1 comparison receipt |
|---|---|---|
| FFIChecker | Before case lookup/adaptation through results TSV flush. | Just before opening the container log through Docker return and log close. Includes the historical in-container source staging, lock/metadata preparation and analyzer path. |
| Internal RUSTY | Before case input copy through results TSV flush. | Before the Docker subprocess call through return. Includes historical container cache staging, compilation and analyzer work. |
| Pincer | Before per-case copy through metadata, analysis, input verification and results TSV rewrite. | Analyzer Docker stage wrapper only. The separate metadata Docker stage has its own receipt and governs eligibility. |
| MiriLLI | After per-case workspace creation through inner result JSON, before cleanup and outer diagnostic adjudication. | The `cargo miri run` Docker stage including its build and timeout cleanup, before stage receipt serialization. Offline fetch, metadata and infrastructure checks have separate stage receipts. A reviewed, useful diagnostic can be a successful analysis even with a nonzero tool exit. |
| External RUSTY | Historical rounded case wall starts before log open/Docker launch and ends after host result validation. The outer receipt covers the entire driver including source staging and verification. | Docker subprocess launch through return, including historical in-container preparation. External CQPL records source preparation, the existing separate locked build gate, CREMA and queries independently. The build gate is outside the CQPL analysis sum. |

The RUSTY legacy `analysis_seconds` field measures the final analyzer stage from before stage-log open through writing its exit-code file, per the pinned `cqpl/artifact/rq3_rusty/published_run/runner.py:49–61` at `efae4b9`. It excludes `cargo-rusty` compilation and IR preparation. It remains raw evidence and supplies no AE-3.1 aggregate.

Internal per-tool pairs require the full frozen mapped property set and successful observations from both tools in every requested repetition. Pincer uses DF/UAF, FFIChecker uses ML/DF and combined UAF/AM, and internal RUSTY and MiriLLI use ML/DF/UAF/AM. CQPL charges the shared export once per project and comparison, then only the mapped primary queries. Its diagnostic DF_FULL adds no comparison cost. The historical mapping identifies corresponding properties. Exact tool semantics and host/container boundaries differ, so paired receipts are descriptive and are excluded from the comparable runtime aggregate. Do not add the CQPL export cost across overlapping baseline cohorts.

The external comparison has the same container/native boundary differences and is diagnostic. A timing candidate requires a successful scientific pair and all four mapped primary CQPL observations in that repetition. Cases needing C-root review remain outside timing pairs. Raw per-case receipts and execution counts are available independently of pairing. The scientific RQ2/RQ3 tables keep their existing format.

## Researcher validation

Run the static checks and regenerate the reports without launching an analyzer.

```bash
python3 -B -m unittest evaluation.test_reporting
git diff --check
python3 -B artifact.py --rq rq1 --report-only \
  --from-run /mnt/dara/cqpl-publication-evaluation/results/20261127T180853179228Z-rq1-90_cexth \
  --output-root /tmp/cqpl-ae31-rq1-reports
```

For AE-3.1 measurements, run the full 175-project RQ1 cohort with the verified installation and already hydrated cache. This command executes analyzers and is for the researcher after the audit.

```bash
python3 -B artifact.py --rq rq1 --repetitions 1 \
  --prefix /mnt/dara/cqpl-ae2-corrective.ZP4LQlKw/install \
  --cargo-home /mnt/dara/dara-dev/toolchains/cargo \
  --output-root /mnt/dara/cqpl-publication-evaluation/results \
  --scratch-root /mnt/dara/cqpl-publication-evaluation/scratch
```

Check `raw/rq1/comparison.json` for all 875 matching observations and the absence of artifact differences. Verify all 175 producer exports and `tables/rq1_output_index.md`. The original scientific table and the re-rendered AE-3 timing evidence require no repeat. Corrected-protocol RQ2 or RQ3 timing requires fresh runs of the corresponding selected cohorts. Report-only regeneration preserves the source run's protocol and writes a separate sealed directory.
