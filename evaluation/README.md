# Evaluation interface

The publication RQ labels are RQ1 for the 175-project CQPL evaluation, RQ2 for the four internal baseline comparisons and the external RUSTY comparison, and RQ3 for the nine GitHub projects. Historical filenames retain their original RQ labels.

## Commands

```sh
python3 artifact.py --rq rq1
python3 artifact.py --rq rq2
python3 artifact.py --rq rq3
python3 artifact.py --rq all
python3 artifact.py --rq all --report-only
```

`--report-only` works with each RQ selector. Its inputs are the frozen records indexed in [reference-results](../reference-results/README.md). The reporting mode reads and verifies its inputs and produces the selected tables offline. Analyzer, compiler and Docker processes belong to execution mode. `--rq all` selects RQ1, RQ2 and RQ3 in that order. Serialize campaign execution until the shared-state dependency is resolved.

AE-1 provides the CLI, output reservation and receipts. Accepted invocations write the directory and exit 3 with status `not_implemented`. Campaign dispatch and publication-table generation are subsequent phases. Help and usage errors exit before reserving a directory. For the existing RQ1 and historical reporting commands, see the [repository entry page](../README.md).

## Run directory

A valid invocation atomically reserves a fresh directory under the repository's `artifacts/`, independent of the current working directory. Its name uses `YYYYMMDDTHHMMSSffffffZ-<rq>-<unique suffix>` with a six-digit UTC microsecond field. Output paths below are relative to that directory.

| Path | Content |
|---|---|
| `raw/<rq>/` | Original or exported machine-readable outcomes, input and coverage records, per-finding review records, and timing observations where available. Frozen-run reporting links each imported record to an input and digest. |
| `logs/` | `artifact.log` and RQ-scoped subprocess logs, including failures. |
| `tables/` | CSV, Markdown and LaTeX files defined by the table schema. |
| `environment.json` | OS, architecture, Python and, when applicable, analyzer, compiler, SVF, baseline image and dependency versions and hashes. |
| `provenance.json` | Contract version, run ID, UTC time, mode, selected RQs and completion status. A completed run also records the Git revision and worktree state, commands, input/oracle/configuration/query hashes, archive origins, coverage, review lineage and reasons for unavailable measurements. |
| `SHA256SUMS` | Sorted relative-path SHA-256 manifest of every regular file in the directory except the manifest itself. |

Retain output and record the failure status on an incomplete execution. A future implementation returns zero when all requested run or reporting steps succeed and returns a nonzero status for missing, inconsistent or incomplete required inputs. Historical runs remain under their original provenance paths.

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

Count authored Rust and C/header nonblank, noncomment physical source lines in the selected analysis target, including authored build and native FFI inputs that it uses. Exclude generated, dependency and vendored files, and tests, benches or examples outside the selected target. Track the file inventory and exceptions. `Authored LOC` is the sum of these disjoint source components. `Total execution time (s)` is the project wall interval covering one model export and all five query invocations through recorded outcomes, under the same project timing boundaries used above. Record one row per project. Use null for unmeasured LOC and time in the frozen campaign.
