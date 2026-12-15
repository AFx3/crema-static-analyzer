# Unified evaluation interface

`artifact.py` uses the AE-2 installation and the frozen evaluation protocols. Python 3.10+, Linux x86-64 and Git are required. Keep the original reference object `efae4b9` available locally for baseline replay. Read-only reporting requires Python and Git, the retained records, and the selected evidence archives.

## Paper table inventory

| Output stem | Inputs and cohort | Execution and reporting |
|---|---|---|
| `rq1_metrics`, `rq1_per_property`, `rq1_global_micro`, `rq1_coverage` | 175 source digests and the 175-row oracle, the existing five queries, full profile, entry/target maps and audited A3 capability | The installed adapter builds through CREMA and retains the five-query protocol. It reuses the RQ1 evidence-qualified classifier. DF_NORMAL is primary and DF_FULL is diagnostic. Tables derive from one complete primary observation per project/property. |
| `rq1_paper_exact.tex`, `rq1_timing_*`, `rq1_output_index.md` | Same canonical RQ1 evidence | Additive paper LaTeX and versioned timing reports. See the [AE-3.1 timing audit](TIMING.md). |
| `rq2_ffichecker_by_{property,family}` | 114 FFI projects, pinned FFIChecker image | Original FFIChecker runner and normalization. Its UAF warning channel is compared with the frozen UAF/AM union. |
| `rq2_rusty_by_{property,family}` | 114 FFI projects, full historical RUSTY package, pinned RUSTY image and exact registry archive | Original offline RUSTY replay preserves input adaptations and per-property exclusions. Ambiguous AM remains unavailable. |
| `rq2_pincer_by_{property,family}` | 175 projects, archived input/configuration and exact Cargo cache, pinned Pincer image | Original Pincer replay, completion and diagnostic accounting for DF and UAF. The archived cache can be supplied separately if checksum-identical. |
| `rq2_mirilli_by_{property,family}` | 175 projects, exact x86 image, as-prepared offline cache, audited adaptations | Original MiriLLI V2 case runner and operation-based diagnostic evaluator. Unresolved diagnostics and unsupported outcomes are excluded according to the frozen cohort rules. The raw adaptations, diagnostics and fixture markers are retained. |
| `rq2_rusty_external_{annotations,diagnostics,coverage}` | Twelve author-annotated microbenchmarks, including two C-root probes, with a pinned upstream ZIP and historical RUSTY registry | Actual RUSTY diagnostics and installed CQPL diagnostics or the sealed historical paired evidence. Preserve original annotation text and C-root coverage status. The external report has no classification metrics. |
| `rq2_rusty_external_ds` | The selected external cases, their original annotations, raw RUSTY warnings, CQPL query records and coverage | Four-column qualitative paper comparison, including annotation multiplicities and actual completion counts. Produced in JSON, CSV, Markdown and booktabs LaTeX alongside the detailed tables. |
| `rq2_runtime` | The shared timed subset of each internal paired cohort | Independent timed repetitions, median per project/tool, then sum over the common subset. Timing stays unavailable when only heterogeneous Docker and native receipts exist. The paired receipts are reported separately. |
| `rq3_query_outcomes`, `rq3_project_runtime` | Nine authorized source snapshots, archived per-project commands and five query digests, and the Table 5 review records | Reuse CREMA flags and the producer-selected root, check the model with installed CQPL, join review labels by the original unique-witness criterion. |
| `rq3_realworld` | The selected paper projects among the RQ3 records | Seven-project presentation of the same query, timing and witness-review records; JSON, CSV, Markdown and six-column booktabs LaTeX. Missing projects are omitted, and the detailed tables retain the entire selected cohort. |

Use [reference-results/SOURCES.json](../reference-results/SOURCES.json) for original dataset locations, pinned digests and archive identities. The historical source paths embedded in records remain provenance. The installed runner rewrites the RQ3 executable, subject and output paths from the archived command and preserves its flags. All 45 historical RQ3 query entry arguments were the producer-selected entries of their graphs, so the replay consumes the new model's exported entry.

## Evaluator commands

The [main README](../README.md) provides one-time configuration, preparation,
and the short RQ commands. `--configure` records a workspace and registers
independent sealed preparation receipts with repeatable `--register` options.
Successful new preparation registers itself. The resolver verifies receipts
again before execution and retains their checksums in run provenance.
The selected benchmark, RQ3 and external RUSTY native Cargo homes are separate.
Conflicting registered paths require an explicit override or a revised receipt
list. Use `--configure --clear-registrations --register ...` to replace that
list without modifying the preparation evidence.

The workspace defaults to `cqpl-evaluation/` under the checkout. A configured
workspace is remembered locally. Explicit `--work-root` selects a workspace;
`--output-root` and `--scratch-root` override its directories. Seven paper
projects are the default RQ3 cohort. `--rq3-all-projects` selects the original
nine. Repeat `--rq3-project` for explicit selection.

`--pilot N` deterministically selects up to N existing subject identifiers.
Pilots default to three repetitions, full runs to one. All repetitions are
retained and successful timing medians are reported. Preflight inspects the
selected installation, inputs and images. Add `--check-cargo` for an offline
locked dependency check on disposable copies. Report-only requires a sealed
completed run or explicit frozen records and launches no analyzers.

## Canonical records and run directory

A unique run has `YYYYMMDDTHHMMSSffffffZ-<rq>-<suffix>` below the output root.

| Path | Content |
|---|---|
| `raw/<rq>/records.json` | Canonical bundle used by every format. RQ1/RQ3 query keys are `(target_id, query_id, repetition)`. RQ2 internal cells are keyed by baseline, project, property and repetition. |
| `raw/cqpl-benchmark/rep-*/…`, `raw/rq3/cqpl/rep-*/…` | Commands, stage receipts, producer/checker stdout and stderr, models, explanation JSON, SVF evidence and atomic `attempt.json` records. |
| `raw/rq2/<baseline>/rep-*/…` | Original runner records, retained adaptations, diagnostics, result files, normalized per-project statuses and timing. |
| `tables/<stem>.{json,csv,md,tex}` | Structured rows and three presentations of the same table. |
| `environment.json`, `provenance.json`, `preflight.json`, `execution-plan.json` | Host, Git revision and dirty status, verification and input hashes, installed build receipt, configurations and the execution plan when applicable. |
| `prepared.json`, `logs/prepare/` | Verified input locations, acquisition receipts, blockers and CLI arguments for reusing prepared inputs. Large caches and archives stay under the preparation scratch directory. |
| `SHA256SUMS` | Checksums over all result files, excluding the manifest itself. |

Query rows retain result, subresult, direction, strength, finding count, query/model digests and elapsed nanoseconds when observed. Primary RQ1 rows add oracle truth, prediction and classification. Failures carry a stage, exit code or timeout and null unavailable observations. RQ1 drift lists show per-field comparisons for all selected repetitions against the post-fix freeze. Model digest differences have their own list. RQ2 rows retain frozen paired eligibility and both tools' frozen and fresh predictions. Fresh failures never replace the frozen fields or count as negatives. Attempts publish records by atomic replacement. Work interrupted before final records preserves completed attempt files and scratch evidence. Terminal states are `completed`, `blocked`, `incomplete`, `failed` and `interrupted`. A completed measurement can differ from its reference and records those differences.

Report-only requires exactly one of `--frozen` or `--from-run`. The latter checks the completed run's manifest and reuses its canonical data. It never invokes an analyzer. Keep the original run for the raw data referenced by its reports.

## Timing

The runner measures with `time.perf_counter_ns()`. Projects and repetitions execute sequentially. Native Cargo and the applicable baseline adapters use two build jobs internally. Leave supplied caches prehydrated and use fresh subject/target copies per attempt. Record CPU topology, affinity, available governor/turbo information, RAM, swap and kernel. Preserve unavailable host fields as missing.

Under `ae-3.1-subprocess-v2`, primary analysis sums one CREMA invocation and the primary CQPL query subprocesses. Complete analysis adds DF_FULL. The standalone prebuild and input staging have separate receipts and are outside these analysis intervals. Legacy v1 wall spans retain their original boundaries and cannot be mixed with v2. Failed and unavailable observations remain explicit.

Baseline timings describe their recorded container boundaries. Native and baseline scopes are not established as directly comparable, so no relative speedups or rankings are derived. Installation, acquisition and report generation are outside analysis timing.

## Table contract

[table-schema.json](table-schema.json) defines the exact stems, column names, keys and ordering. Each stem produces `<stem>.csv`, `<stem>.md` and `<stem>.tex` under `tables/`. Keep one typed row set per table, with stable ordering and nulls. Render all three formats from that row set in one pass. Use UTF-8, CSV headers and standard CSV quoting. Escape table syntax in Markdown and LaTeX. CSV numeric fields use an ASCII period and omit thousands separators. Markdown and LaTeX can shorten display headers and combine the two family project counts as paired/available while keeping both values.

Counts are integers. Percentages are on a 0–100 scale. Render percentages and seconds to two decimal places using round-half-to-even on the unrounded aggregate. Keep underlying timings at recorded precision. Represent missing values as JSON null in the structured records, empty CSV fields, an em dash in Markdown and `--` in LaTeX. Record the reason in the linked records or provenance. A measured or adjudicated zero stays zero. Use lowercase `true` and `false` for boolean cells in CSV.

### RQ1

Pivot the post-fix primary project-property classifications so the metrics are rows and ML, DF, UAF, AM and Total are columns. DF uses DF_NORMAL. AM maps to ALLOC_MISMATCH. DF_FULL remains in raw diagnostics. Compute precision as TP/(TP+FP), recall as TP/(TP+FN), accuracy as (TP+TN)/(TP+FP+TN+FN), and F1 as 2TP/(2TP+FP+FN). Sum counts across properties before deriving Total rates. A zero denominator yields null. Preserve the frozen detection policy and require complete primary coverage for the canonical RQ1 table.

### RQ2 internal comparisons

Expand `{baseline}` once per entry in `baseline_order` for the property and family tables. Within each property or family, show CQPL before the named baseline. Order properties and families using the schema, omitting families outside the baseline's available cohort. Family names correspond to the corpus families `a-code_full_rust`, `a-code_c_ffi`, `a-code_c_to_rust_alloc` and `a-code_c_ffi_bodyless_gate`, respectively. Derive each pair's scores from its frozen, eligible project-property cells and shared oracle. Overall and family rates use summed confusion counts. Family project counts are distinct projects, before and after the baseline's pairing rules. Leave unsupported or ambiguous cells out according to the original policy and retain coverage and exclusions in raw records.

FFIChecker keeps the merged UAF/AM property. RUSTY keeps unavailable AM cells as unavailable. Pincer uses DF and UAF. MiriLLI retains its original operation mapping, unsupported cases and the four-fixture sensitivity evidence. Use post-fix CQPL predictions under the audited row-level agreement and keep the original CQPL references for provenance. There is no pooling of cohorts.

### RQ2 external RUSTY

Order by case ID in the original manifest's lexicographic order, then by source annotation order or tool (CQPL then RUSTY) and source diagnostic order. Use original annotation IDs when present, or a stable source row reference. Use a recorded identifier or source record and ordinal for diagnostics. `Source record` identifies the frozen input plus the original row, line, or JSON record. Report actual tool diagnostics, including diagnostics lacking an author annotation, from the paired campaign. Preserve the original author's annotation text and label, even when a mapping is disputed. Leave unannotated truth cells unknown. Mark the two CQPL C-root probes with their original completion status and keep their diagnostic results. Produce coverage for all 12 attempts. The publication tables carry annotations, diagnostics and completion coverage without aggregate classification statistics. Historical author-reference and sensitivity reports remain available with their provenance.

### RQ2 runtime

Use the four internal comparison cohorts in schema order and two rows per cohort, CQPL first. `Paired projects` is the number of eligible projects in the corresponding comparison. `Timed projects` counts the shared subset with comparable time records from both tools. `Execution time (s)` is the sum of per-project elapsed wall seconds on that same subset. A time covers the tool's configured project analysis, including work it invokes to prepare the analyzed representation. Start at the configured project invocation and stop when its result and status are written. Keep installation, image acquisition, cache hydration and report rendering outside the interval. Record the actual scope and configuration for each timing input. Leave the timed count and time null when comparable measurements are unavailable, as they are for the frozen internal comparisons. Keep historical timing fields in their original evidence.

### RQ3

Use all nine exact project IDs and all five query IDs in schema order. `Assessment` is the recorded subresult, with logical verdict and evidence strength retained in raw data. Preserve zero finding counts. Leave issue and false-alarm counts null for zero findings, incomplete runs, or findings without complete review applicable to the post-fix witnesses. Use `none`, `unreviewed`, `partial`, `reviewed` or `unavailable` for review status. Join adjudications only to matching reviewed witnesses. The historical November Table 5 checks have separate lineage.

Execution time uses the median successful complete project duration under the recorded protocol. AE-3.1 sums one model export and all five query invocation receipts. Historical time remains unavailable.


## Candidate dataset extension

The default dataset is `publication-175`. Select the separate
`extension-v1` dataset with `--dataset extension-v1`. Its source verification,
approved candidate counts, packaging variants and prospective coverage policy
are in the [implementation report](../DATASET_EXTENSION_IMPLEMENTATION_REPORT.md).
Until the researcher approves final membership, use
`--rq all --dataset extension-v1 --compatibility` with `--prepare`, or execute
that same compatibility scope offline using its sealed preparation receipt.
It validates only the 20 approved additions and records a separate C-root
probe. The RQ3 selection stays outside this procedure. Compatibility runs
produce technical evidence and are not measurement inputs for reports.

A future extension measurement requires a separate researcher-approved
`--dataset-freeze` receipt. Preparation and report-only regeneration use the
same dataset identity. A successful extension run includes the RQ1 and RQ2
paper table types plus coverage by source, family and property. The external
RUSTY table still belongs to `publication-175`.

## Qualified extension-v2

The versioned candidate files remain sealed. The separate scientific approval
confirms all 16 SafeFFI annotations under the intended-temporal-patterns
convention. It does not admit targets technically or authorize measurement.
The 210-project inventory includes 142 FFI projects and 840 primary cells,
with 194 positive and 646 negative cells.

Run the following from the repository root. The qualified output can be
reopened in separate shell sessions using the same paths. Consolidation
reads the four sealed native phases and writes new derived evidence. The
patch checks the source-tree guard for the 19 supplemental cases, for which
the evaluator did not emit SafeFFI per-file receipts. Bodyless external
calls are checked in the archived model without requiring a local C body.

```bash
export PATH="/mnt/dara/dara-dev/toolchains/cargo/bin:$PATH"
work=/mnt/dara/cqpl-dataset-extension-validation
session="$work/extension-v2"
qualified="$work/assessment-restored-v1/extension-v2-compatibility"

python3 -B -m unittest -v evaluation.test_safeffi_qualification evaluation.test_safeffi_extension evaluation.test_safeffi_native_locks evaluation.test_extension_recovery evaluation.test_dataset_extension
python3 -B -m evaluation.safeffi_workflow consolidate-native --work-root "$work" --session "$session" --qualified-root "$qualified"
python3 -B -m evaluation.safeffi_workflow baseline-preflight --work-root "$work" --session "$session" --qualified-root "$qualified"
python3 -B -m evaluation.safeffi_workflow baselines --work-root "$work" --session "$session" --qualified-root "$qualified"
python3 -B -m evaluation.safeffi_workflow aggregate --work-root "$work" --session "$session" --qualified-root "$qualified"
```

Baseline preflight verifies the local pinned image identities and recomputes
reuse from sealed v1 records. It probes the affected revised locks offline,
using the existing portable caches. The expected remaining attempts are
18 FFIChecker, 18 RUSTY, 25 Pincer and 25 MiriLLI. Baseline failures remain
unavailable, and each sealed tool checkpoint is reusable on interruption.

After inspecting the aggregate and explicitly authorizing final membership,
provide a freeze receipt via `--dataset-freeze`. The receipt specifies
`dataset` as `extension-v2`, `protocol` as `extension-pair-observed-v2`,
`eligibility_policy` as `prospective-observed-v1`, the sealed candidate
`candidate_sha256`, the verified `scientific_approval_sha256`, `approved_by`,
`compatibility_run` pointing to `"$qualified/aggregate"`, and that directory's
`compatibility_manifest_sha256`. Its `decisions` cover all 35 additions with
a status and reason. Admitted SafeFFI cases retain their confirmed counts
and family. Baseline unavailability alone is insufficient for exclusion.

```bash
freeze="$work/approvals/extension-v2-freeze.json"
python3 -B artifact.py --dataset extension-v2 --rq rq1-rq2 --work-root "$work" --v2-session "$session" --dataset-freeze "$freeze" --prefix "$work/assessment-restored-v1/install" --preflight --check-cargo
```

After preflight succeeds, remove `--preflight --check-cargo` for normal
measurement with one shared native RQ1/RQ2 execution per target and
repetition. Publication inputs and additions use separate private Cargo
homes. Run RQ3 separately through `--rq rq3`, which keeps its seven-project
paper cohort.

## Earlier SafeFFI candidate workflow

`extension-v2` is separate from the publication and extension-v1 datasets.
The candidate oracle retains 19 approved additions and 16 SafeFFI proposals.
Use the phased `python3 -B -m evaluation.safeffi_workflow` commands in the
[SafeFFI implementation report](../SAFEFFI_EXTENSION_IMPLEMENTATION_REPORT.md)
to verify inputs, prepare isolated caches, run selective compatibility checks,
and seal the compatibility aggregate. Measurement through `artifact.py`
requires explicit researcher authorization through a v2 freeze and the
matching `--v2-session`.

For an interrupted baseline phase, use a new `--recovery` identifier with the
existing session. Run `recover-caches`, `probe-caches`, `baselines` and
`aggregate` in that order. The probe checks locked offline metadata with the
four pinned Cargo clients. A retry of `baselines` with the same identifier
reuses sealed tool checkpoints and keeps interrupted attempts for inspection.
The original packages, native attempts and MiriLLI review are used in place.
See the [recovery report](../EXTENSION_V2_RECOVERY_REPORT.md) for the commands
and the status of the recorded compatibility attempts.

The [SafeFFI native audit](../SAFEFFI_NATIVE_COMPATIBILITY_AUDIT.md) documents
the versioned Cargo.lock serialization repair and the single-case
`native-repair` command. Use the same named recovery for the revised
packages and their later baseline evidence. A reviewer-supplied
`--membership` JSON limits baseline checks without changing the candidate
oracle or creating a freeze. For combined benchmark measurement or report
generation, use `artifact.py --rq rq1-rq2` to share native executions across
RQ1 and RQ2 without selecting RQ3.

## Publication validation and Cargo recovery

The `publication` stage of `evaluation.crema_trait_validation` requires
`--reference`, `--publication-seed`, and `--publication-preflight`. Fixture and
SafeFFI stages still use the extension preparation. Publication uses a private
copy of its own seed and ignores ambient Cargo configuration. The seed contains
only crates.io sparse index inputs and the archives named by the frozen
publication locks. Every archive and corresponding index version is checked
against its locked SHA-256. Use `python3 -B -m evaluation.publication_recovery
--help` for the four workflow commands.

The following commands target the audited publication recovery. Run them from
the repository root in Bash. Set the paths and hashes again if continuing in a
different shell session. Each output directory must be new.

```bash
workspace=/mnt/dara/cqpl-dataset-extension-validation/projected-store-sound-v1
prefix="$workspace/install"
original="$workspace/publication-regression-175"
historical=/mnt/dara/cqpl-publication-evaluation/results/20261201T064301422739Z-all-wm7rze1g
audit=/tmp/cqpl-publication-audit.5J78rm/report
tools=/mnt/dara/dara-dev/toolchains
seed="$workspace/publication-cargo-seed-v1"
preflight="$workspace/publication-cargo-preflight-v1"
attempts="$workspace/publication-cargo-recovery-v1"
report="$workspace/publication-cargo-aggregation-v1"

export PATH="$tools/cargo/bin:$PATH"

reference_args=(
  --reference "$historical"
  --reference-sha256 8d82326a3f9f7aaea38c9a04454de70905485ab47a489a02ce5ee88d00d81fd4
)
recovery_args=(
  "${reference_args[@]}"
  --original "$original"
  --original-sha256 c5f7fafcccc19890281d106b0f295f89a59f932586454dca83b54419b1abd895
  --audit "$audit"
  --audit-sha256 09f89e85969e9de6b9dde8ccb0b536406b35222a37ee416928ebe10750a12660
  --installation-sha256 1dfc060d12fe4e348e518c36ddb2c9d1ec2af53868ca83c8d28fa4b243f3a32f
  --seed "$seed"
  --preflight "$preflight"
)
```

Verify the focused infrastructure tests, build the local seed, and run offline
dependency preflight. Preflight invokes pinned Cargo metadata for all 175
projects with the same staged source, target, features and private cache layout
used by the producer. It verifies the feature resolution and target against the
sealed historical plan. It performs dependency resolution without compilation.

```bash
python3 -B -m unittest evaluation.test_publication_recovery evaluation.test_crema_trait_validation -v
git --no-pager diff --check
python3 -B -m evaluation.publication_recovery prepare-seed \
  --source "$tools/cargo" --rustup-home "$tools/rustup" --out "$seed"
python3 -B -m evaluation.publication_recovery preflight \
  "${reference_args[@]}" --seed "$seed" --out "$preflight"
```

Launch recovery only after preflight succeeds. To run aggregate, require a
successful recovery exit and retain all three input seals and the new recovery
seal. An interrupted or unsuccessful recovery is preserved at its own path.
Use a new recovery output path for a retry.

```bash
python3 -B -m evaluation.publication_recovery recover \
  "${recovery_args[@]}" --prefix "$prefix" --out "$attempts"
python3 -B -m evaluation.publication_recovery aggregate \
  "${recovery_args[@]}" --recovery "$attempts" --out "$report"
```

Recovery selects exactly the sixteen failed producer records authenticated by
the sealed audit. It records attempt inventory and successful coverage
separately. Aggregation requires five successful queries for every retained
original or recovered attempt. Its RQ1 and assessment tables use the four
primary properties, and its raw evidence checks also verify the fifth query
(DF_FULL). Timing rows retain their original or recovery stream. No elapsed time
is estimated from a report-only operation, and the two streams have no combined
runtime summary. Keep the audit and seed available at paths that will persist
until aggregation is complete.

## Paper rCanary comparison

The explicit `artifact.py rcanary` subcommand reproduces the extension-v2 ML
comparison on the 68 frozen pure Rust targets using existing CQPL observations.
It uses a distinct entry point because its prepared subjects, image identity and
paired CQPL campaign are mandatory inputs. The general RQ2 launcher still
selects its existing four baselines. Pincer covers DF/UAF, FFIChecker covers
ML/DF/merged UAF-AM on its FFI cohort, and RUSTY and MiriLLI cover the four
primary properties on their eligible paired cohorts.

Obtain the authorized external evidence directory indexed by
[paper-release.json](../reference-results/paper-release.json). Verify its
`SHA256SUMS` using the digest supplied with the release. Extract the final
campaign and rCanary input archives into an empty reviewer-owned directory.
Their original absolute paths are historical receipts. The commands below use
only the extracted directory and current checkout.

```bash
bundle=/absolute/path/to/verified-release
inputs=$(mktemp -d)
(cd "$bundle" && sha256sum -c SHA256SUMS)
tar -xzf "$bundle/rq2-final.tar.gz" -C "$inputs"
tar -xzf "$bundle/rcanary-inputs.tar.gz" -C "$inputs"

common=(
  --cohort "$inputs/rcanary/binding/execution-manifest.json"
  --cqpl-run "$inputs/rq2"
  --scientific-revision 0edaf89c8d5e39e5b719d853be3ecdc42a5db607
  --cqpl-manifest-sha256 609b20c2b2c9adbfd1626330f40000e76b1cddbb0b9ec674860dd72c049fe8f1
)
python3 artifact.py rcanary prepare --cohort "$inputs/rcanary/binding/execution-manifest.json" \
  --preflight "$inputs/preflight"
python3 artifact.py rcanary report "${common[@]}" --campaign "$inputs/rcanary" \
  --campaign-manifest-sha256 db73ec9c027a1a1092dbb1c1fa0be78bea00f93ba5b0463ac1f9abce942e11d9 \
  --output "$inputs/replayed"
(cd "$inputs/replayed" && sha256sum -c SHA256SUMS)
```

Preparation verifies the extracted Cargo cache, dependency receipt, subject
bytes, lockfiles, Cargo plans, target selection and retained offline metadata.
Preflight adds live image inspection and binds the sealed CQPL observations to
the dataset freeze, scientific revision, analyzer/checker hashes, oracle and ML
query. Report mode verifies the sealed raw logs and re-applies the original
completion and diagnostic checks. These steps perform no analyzer execution.
The sealed combined tables are in `rq2/tables`. The external freeze also includes
a replay produced using the existing canonical-bundle reader and renderer.
The legacy combined CLI still applies its extension-v2 compatibility lineage
checks, including historical source and installation validation.
The combined report and the ML-only report are separate. Their runtime evidence
has incompatible measurement boundaries, so no comparable runtime or speedup
is reported.

The launcher defaults to the [published rCanary digest](../baselines/rcanary/DOCKERHUB_IMAGE.txt).
Acquire it explicitly before preflight or execution. Both modes verify the
local config digest and platform. Preparation and report replay require no
Docker image. Run the execution command only when ready to launch a new
68-project comparison. The serial comparison runs Linux amd64 containers
with networking disabled, locked offline Cargo and an 1800-second timeout per
project. Unavailable outcomes carry a reason and are excluded from both tools'
paired metrics.

```bash
docker pull --platform linux/amd64 "$(cat baselines/rcanary/DOCKERHUB_IMAGE.txt)"
python3 artifact.py rcanary preflight "${common[@]}" --preflight "$inputs/preflight"
python3 artifact.py rcanary execute "${common[@]}" --preflight "$inputs/preflight" \
  --output "$inputs/new-rcanary"
new_sha=$(sha256sum "$inputs/new-rcanary/SHA256SUMS" | cut -d ' ' -f 1)
python3 artifact.py rcanary report "${common[@]}" --campaign "$inputs/new-rcanary" \
  --campaign-manifest-sha256 "$new_sha" --output "$inputs/new-replayed"
```

Use `--image cqpl-rcanary:smt-ab40b813` for the historical local tag or
pass another local reference to the same config. A fresh comparison records
the selected image reference, verified config ID, artifact revision and source
hashes separately from the
measured scientific revision. Both historical runners and their binding patch
are preserved in the final archive. The patch changes two provenance assertions.
The portable implementation replaces those assertions with sealed input checks,
uses archived checksum-identical staged subjects and shares the measured Cargo
invocation, watchdog, and log interpretation between execution and replay.
See [Docker publication and verification](../baselines/rcanary/RELEASE.md) for the registry receipts. Clean-machine execution remains to be qualified.
