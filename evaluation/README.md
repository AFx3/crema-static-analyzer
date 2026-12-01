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
