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
| `rq3_query_outcomes`, `rq3_project_size_runtime` | Nine authorized source snapshots, archived per-project commands and five query digests, and the Table 5 review records | Reuse CREMA flags and the producer-selected root, check the model with installed CQPL, count authored LOC, and join review labels by the original unique-witness criterion. |
| `rq3_realworld` | The selected paper projects among the RQ3 records | Seven-project presentation of the same query, LOC, timing and witness-review records; JSON, CSV, Markdown and six-column booktabs LaTeX. Missing projects are omitted, and the detailed tables retain the entire selected cohort. |

Use [reference-results/SOURCES.json](../reference-results/SOURCES.json) for original dataset locations, pinned digests and archive identities. The historical source paths embedded in records remain provenance. The installed runner rewrites the RQ3 executable, subject and output paths from the archived command and preserves its flags. All 45 historical RQ3 query entry arguments were the producer-selected entries of their graphs, so the replay consumes the new model's exported entry.

## Evaluator commands

Set the paths below for your installation and authorized archives. Omit an
archive override if the identical archive is already at its default location.
Use Bash and a non-root Docker-enabled user on Linux x86-64 for RQ2. Preserve
the reference Git objects.

```bash
export CQPL_PREFIX=/mnt/dara/cqpl-ae2-corrective.ZP4LQlKw/install
export EVAL_ROOT=/absolute/path/to/evaluation-storage
mkdir -p "$EVAL_ROOT/results" "$EVAL_ROOT/scratch"
common=(--output-root "$EVAL_ROOT/results" --scratch-root "$EVAL_ROOT/scratch")
rq3=(--rq3-archive /authorized/rq3-postfix-and-review-inputs.tar.gz)
paired=(--rusty-paired-archive /authorized/rusty-external-paired.tar.gz)

python3 artifact.py --rq all --prepare --fetch-cargo "${common[@]}" "${rq3[@]}"
```

Without overrides, preparation pulls missing pinned images, retrieves the DOI
ZIP, extracts the registry tar from the pinned FFIChecker image and runs the
historical MiriLLI cache bootstrap. To reuse existing inputs, supply
`--rusty-upstream`, `--rusty-cache` or `--mirilli-cache` pointing to the original
ZIP, exact registry tar or known full cache. `--fetch-cargo` populates a fresh
native cache. Passing an explicit `--cargo-home` opts into hydrating it.
Keep the preparation scratch directory throughout the campaigns. See the
[acquisition and adaptation matrix](../baselines/README.md).

Point `PREPARED` to the receipt in the directory printed by successful
preparation. This reads its reusable arguments into a Bash array.

```bash
PREPARED=/absolute/path/to/preparation-run/prepared.json
mapfile -d '' -t input_args < <(python3 -c '
import json, sys
for arg in json.load(open(sys.argv[1]))["reuse_argv"]:
    sys.stdout.buffer.write(arg.encode() + b"\0")
' "$PREPARED")

python3 artifact.py --rq all --preflight --check-cargo "${common[@]}" "${input_args[@]}"
python3 artifact.py --rq all --pilot 4 --repetitions 3 "${common[@]}" "${input_args[@]}"
python3 artifact.py --rq rq1 "${common[@]}" "${input_args[@]}"
python3 artifact.py --rq rq2 "${common[@]}" "${input_args[@]}"
python3 artifact.py --rq rq3 "${common[@]}" "${input_args[@]}"
# Alternatively run all three together to reuse applicable CQPL measurements.
python3 artifact.py --rq all "${common[@]}" "${input_args[@]}"

python3 artifact.py --rq all --report-only --frozen "${common[@]}" "${rq3[@]}" "${paired[@]}"
python3 artifact.py --rq all --report-only --from-run /absolute/path/to/completed-all-run "${common[@]}"
```

For a single-question reproduction use the same `--rq` for preparation,
preflight, execution and report regeneration. `--prefix` overrides
`CQPL_PREFIX`. `--output-root` defaults to `artifacts/` and `--scratch-root`
defaults to the system temporary directory. Each valid invocation reserves a
new run directory. Report-only requires neither installed tools nor Docker.
The frozen external RUSTY report needs the authorized paired archive, and the
frozen RQ3 report needs the authorized RQ3 archive.

For example, regenerate the external comparison from a sealed measurement or
from the frozen paired evidence, without executing analyzers:

```sh
python3 -B artifact.py --rq rq2 --baseline rusty-external --report-only --from-run /mnt/dara/cqpl-publication-evaluation/results/20261129T175836744289Z-rq2-kjwnofl9 --output-root /tmp/ae-rusty-report
python3 -B artifact.py --rq rq2 --baseline rusty-external --report-only --frozen --output-root /tmp/ae-rusty-frozen
```

The frozen command uses the configured paired archive, or accepts its path via
`--rusty-paired-archive`. The compact table counts each original annotation,
renames LEAK to ML, and reports distinct RUSTY warning categories; UB remains
UB. CQPL uses the existing evidence-qualified detection rule on the four
primary query records, excluding DF_FULL. Incomplete or missing query scope is
N/E; None means a completed, fully evaluated scope with no positive result.
Completion counts come from the selected cases' coverage records. Pilot reports
therefore contain only the selected cases. This is a qualitative comparison and
does not calculate classification metrics.

`--pilot N` takes up to N names per cohort ordered by SHA-256 of the exact
project identifier. Pilots default to three repetitions and full runs to one.
All repetitions are retained. Repetition 1 supplies the scientific tables.
Timing uses medians. Repeat `--baseline` to select from `ffichecker`, `rusty`,
`pincer`, `mirilli` and `rusty-external`. By default RQ2 selects all five.

For RQ3 execution or preflight, repeat `--rq3-project PROJECT` to select exact
identifiers from `evaluation/rq3/inputs.json`. Unknown or duplicate identifiers
are rejected. This option cannot be combined with `--pilot`; without it, the
default is the full nine-project cohort. Preparation still covers the full
cohort. The following noninteractive command reuses the existing RQ3 preparation
receipt and executes only the seven paper projects (it launches experiments):

```bash
python3 -B artifact.py --rq rq3 \
  --prefix /mnt/dara/cqpl-ae2-corrective.ZP4LQlKw/install \
  --rq3-archive /mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/reference-results/local-archives/rq3-postfix-and-review-inputs.tar.gz \
  --cargo-home /mnt/dara/cqpl-publication-evaluation/scratch/20261130T161152255553Z-rq3-pami2j8y-inputs-srh2moj2/cargo-home \
  --output-root /mnt/dara/cqpl-publication-evaluation/results \
  --scratch-root /mnt/dara/cqpl-publication-evaluation/scratch \
  --rq3-project noGenerator --rq3-project skip-list-test --rq3-project rusant \
  --rq3-project napkin-math-test --rq3-project shared-register \
  --rq3-project Whisper-rs-example --rq3-project lock-free
```

After the run completes, replace `RUN_DIRECTORY` with its printed directory:
`python3 -B artifact.py --rq rq3 --report-only --from-run RUN_DIRECTORY --output-root /tmp/ae-rq3-report`.
For frozen evidence use `python3 -B artifact.py --rq rq3 --report-only --frozen --output-root /tmp/ae-rq3-frozen`.
The latter uses the configured RQ3 archive, or `--rq3-archive` can supply it.

The paper rows project repetition 1 query assessments and finding counts from
`rq3_query_outcomes`. Their review counts use the same unique-witness matches:
aggregate finding counts alone do not transfer a review. The available review
records cover leak witnesses; the historical shared-register DF_FULL false
alarm has no corresponding witness-qualified adjudication in these records,
so its cells remain unavailable. Zero findings and missing reviews use the
existing missing representation. LOC and median successful complete time come
from `rq3_project_size_runtime`; frozen times remain unavailable. The source
inventory is retained in each project's LOC record. Under
`physical-authored-lines-v1`, the selected snapshots contribute root `build.rs`
and Rust/C/header files under `src`; generated, dependency, vendored and
out-of-target test/example files are excluded. The paper snapshots contain no
additional Rust/C/header files outside that scope. Time is one producer plus
five query receipts, with neither preparation nor reporting included.

`--preflight` records blockers and recovery commands. `--check-cargo` also
verifies selected lockfiles using offline fetch on disposable copies. Use it
on the full selection before launching full campaigns. Cargo's dependency
resolution can fail when the original locked packages are unavailable.
Some unchanged build scripts need the receipt-matching Clang at
`/usr/bin/clang-14`. The native timeout defaults to 1,800 seconds per build,
producer or checker stage. Baseline stage limits follow the original runners.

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

CQPL records the historical subject build where applicable, one producer, four primary queries and the separate DF_FULL query. Primary elapsed time spans disposable input preparation through the last primary query receipt. Complete elapsed time adds the subsequent diagnostic step. Per-stage intervals also remain in raw records, including failed attempts. The timeout applies per native build, producer and checker subprocess. Timeouts and errors remain separate from elapsed time.

For each internal pair, CQPL's time is producer plus necessary subject preparation and the sum of the checker stages for that pair's property scope. FFIChecker includes both UAF and AM queries for the merged category. The baseline measures its configured case path from preparation through its result receipt, with its native build and analysis stages. Inherently broader baseline checks still execute as in the frozen protocol. Only projects with successful, compatible observations in every requested repetition contribute paired medians. Report the number of paired, timed and excluded projects separately. Installation, image/cache acquisition and table rendering are outside timing. Do not pool timings across different workload scopes.

## Table contract

[table-schema.json](table-schema.json) defines the exact stems, column names, keys and ordering. Each stem produces `<stem>.csv`, `<stem>.md` and `<stem>.tex` under `tables/`. Keep one typed row set per table, with stable ordering and nulls. Render all three formats from that row set in one pass. Use UTF-8, CSV headers and standard CSV quoting. Escape table syntax in Markdown and LaTeX. CSV numeric fields use an ASCII period and omit thousands separators. Markdown and LaTeX can shorten display headers and combine the two family project counts as paired/available while keeping both values.

Counts and LOC are integers. Percentages are on a 0–100 scale. Render percentages and seconds to two decimal places using round-half-to-even on the unrounded aggregate. Keep underlying timings at recorded precision. Represent missing values as JSON null in the structured records, empty CSV fields, an em dash in Markdown and `--` in LaTeX. Record the reason in the linked records or provenance. A measured or adjudicated zero stays zero. Use lowercase `true` and `false` for boolean cells in CSV.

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

Count authored Rust and C/header nonblank, noncomment physical source lines in the selected analysis target, including authored build and native FFI inputs that it uses. Exclude generated, dependency and vendored files, and tests, benches or examples outside the selected target. Track the file inventory and exceptions. `Authored LOC` is the sum of these disjoint source components. `Total execution time (s)` uses the median successful complete project duration under the recorded protocol. AE-3.1 sums one model export and all five query invocation receipts. Record one row per project. Compute frozen LOC from the same verified snapshots. Historical time remains unavailable.
