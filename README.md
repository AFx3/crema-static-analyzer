# CREMA and CQPL publication artifact

These are provisional native Artifact Evaluation instructions. CREMA constructs annotated Rust/C control-flow models. CQPL checks the frozen memory-safety queries against those models. RQ1 evaluates 175 labeled projects, RQ2 compares four baseline tools and a qualitative external RUSTY dataset, and RQ3 examines real-world projects with manually reviewed findings.

The native installation has passed local build, relocation, smoke and regression checks. Independent clean-host reconstruction remains unvalidated. A Docker distribution is planned.

See the [CQPL query syntax guide](cqpl/QUERY_SYNTAX.md) to write queries for an existing annotated control-flow model.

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

## One-time workspace setup

Set up a workspace after installing the tools and obtaining the authorized
RQ3 archive. This step records machine-specific paths outside tracked sources.
Run it as a non-root Docker-enabled user. Set the paths for your host.

```bash
python3 artifact.py --configure --work-root /absolute/path/to/workspace \
  --prefix /absolute/path/to/verified-install \
  --rustup-home /absolute/path/to/rustup \
  --cargo-home /absolute/path/to/native-cargo-home \
  --crema-clang /absolute/path/to/clang-14

python3 artifact.py --rq all --prepare --rq3-archive /absolute/path/to/authorized-rq3.tar.gz
```

Preparation fetches locked Cargo dependencies and missing pinned Docker images.
It checks existing image identities, subject hashes and archive checksums.
It writes a sealed receipt and registers it automatically. RUSTY's original
archive is obtained from Zenodo DOI 10.5281/zenodo.16677331. RQ3 snapshots and
paired historical RUSTY evidence require separately authorized archives.
Acquisition, licensing and redistribution restrictions are described in the
[acquisition matrix](baselines/README.md).

To reuse existing preparations, pass their `prepared.json` paths as repeatable
`--register` arguments to `--configure`. Each must be a completed, sealed
preparation. Independent RQ and baseline receipts can be combined. A receipt's
original path and checksum are retained in run provenance. Use
`--clear-registrations` with `--configure` to replace the registration list.
Keep preparation scratch and evidence available. If a workspace is moved,
reconfigure and register its valid receipts at their new locations.

The default workspace is `cqpl-evaluation/` at the repository root.
Configuration remembers an explicitly selected workspace for this checkout.
`--work-root PATH` selects a different workspace per invocation. Legacy
`--output-root` and `--scratch-root` override its individual directories.

## Execute the evaluation

After setup, each command performs preflight and then runs one repetition.

```bash
python3 artifact.py --rq rq1
python3 artifact.py --rq rq2
python3 artifact.py --rq rq3
python3 artifact.py --rq all
```

RQ2 runs FFIChecker, RUSTY, Pincer, MiriLLI and the external RUSTY dataset.
Select one comparison by adding `--baseline ffichecker`, `--baseline rusty`,
`--baseline pincer`, `--baseline mirilli` or `--baseline rusty-external`.
The original RQ2 eligibility gate remains in effect.

RQ3 defaults to the seven paper projects. Add `--rq3-all-projects` for the
original nine-project corpus, or repeat `--rq3-project NAME` for an explicit
selection. Optional `--pilot 4 --repetitions 3` runs a deterministic subset.
The recorded RQ1 pilot used three repetitions, RQ2 pilots used one, and the
RQ3 pilot was voluntarily interrupted before the final seven-project run.

`--rq all` shares one CQPL benchmark run across RQ1 and applicable RQ2
comparisons. RQ3 and external RUSTY use their own snapshots and Cargo homes.
The workspace stores their verified input paths separately. Missing, stale or
conflicting registrations stop preflight with recovery instructions. Normal
measurement commands do not acquire dependencies or pull images.
Configured execution also checks the selected locked native dependencies
offline during preflight, before measurement begins.

### Advanced overrides

Use `--prefix`, `--cargo-home`, `--rusty-cache`, `--pincer-cache`,
`--mirilli-cache`, `--rusty-upstream` and `--rq3-archive` to select explicit
inputs. Explicit paths take precedence over registered paths and remain subject
to preflight verification. `--cargo-home` explicitly applies to all native
scopes. `--prepared PATH` retains the earlier single-receipt interface.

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
