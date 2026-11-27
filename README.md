# CREMA and CQPL publication artifact

CREMA exports annotated control-flow graphs from Rust and C. CQPL evaluates memory-safety queries over those graphs and records the verdict and supporting evidence. The publication evaluates labeled benchmark projects (RQ1), compares CQPL with four baseline tools and the external RUSTY dataset (RQ2), and studies nine GitHub projects (RQ3).

## Repository layout

| Location | Contents |
|---|---|
| [`crema/`](crema), [`cqpl/cqpl_checker/`](cqpl/cqpl_checker), [`SVF-example/`](SVF-example) | Analyzer and checker sources, build inputs and current SVF driver |
| `cqpl/cqpl_checker/tests/`, `cqpl/fixtures/`, `cqpl/regression/` | Tests, regression fixtures and entry overrides |
| `cqpl/queries*/`, `cqpl/analysis_profiles/`, `cqpl/schemas/` | Queries, profiles and input/output schemas |
| `tests_and_target_repos/`, `cqpl/evaluation_manifests/`, [`evaluation/config/`](evaluation/config), [`evaluation/oracles/`](evaluation/oracles) | Original corpus layout, selection manifests, target configuration and canonical oracle |
| [`evaluation/`](evaluation/README.md) | RQ1 runner and reporter, external RUSTY integration and the nine-project RQ3 input manifest |
| [`baselines/`](baselines/README.md) | Pinned baseline environments and build metadata |
| [`reference-results/`](reference-results/README.md) | Frozen results, checksums, provenance and historical archive index |
| `artifacts/` | Ignored output directories reserved by the unified interface |

`cqpl/artifact/` retains pre-publication CQPL regression references at their original paths for the development gates that use them. The paper uses the five queries in the RQ1 runner, including DF_NORMAL as the primary DF assessment and DF_FULL as a diagnostic.

## Read frozen results

See the [evidence index](reference-results/README.md) for original packages, checksum verification and access to local archives. The existing RQ1 frozen reporter can run with Python alone from the repository root. Choose a fresh output directory.

```sh
python3 evaluation/rq1/scripts/report_rq1_tables.py \
  --campaign reference-results/rq1/campaign \
  --oracle evaluation/oracles/RQ1_ORACLE_175.csv \
  --capabilities evaluation/config/A3_TARGET_CAPABILITIES.tsv \
  --fixture-source tests_and_target_repos/a-code_full_rust/cstringcargo_enum_df_only_rust/src/main.rs \
  --out artifacts/rq1-frozen-example
```

The unified command is `python3 artifact.py --rq {rq1,rq2,rq3,all}`, with optional `--report-only`. In AE-1 it reserves a UTC-stamped output directory and records the requested mode. The [interface and table contract](evaluation/README.md) defines the subsequent run and reporting behavior.

## Existing workstation workflows

The relocated RQ1 execution entry point is `bash evaluation/rq1/run_rq1.sh`. Its `--help` lists options. The bootstrap also exposes an FFI smoke as `bash evaluation/rq1/scripts/bootstrap.sh BOOTSTRAP_DIR ffi-smoke` against that worktree's matching bootstrap. Consult the [baseline instructions](baselines/README.md) for historical RQ2 replays and the [RQ3 input manifest](evaluation/rq3/inputs.json) for the nine frozen targets and recorded commands.

## Relocatable build

Use `bash scripts/bootstrap.sh` to build from the pinned local dependencies and `bash scripts/verify.sh` to verify the installed prefix. See the [AE-2 build and validation guide](scripts/BUILD.md) for dependency preparation, configuration and the bounded researcher-run smoke. The historical workstation paths and driver remain available for reference replay.

For the researcher-run functional smoke, set `LLVM16_AS` to the absolute path of the **LLVM 16.0.4** `llvm-as` from the native dependency installation. The SVF fixture suite uses it to assemble IR. After verifying the prefix, run:

```sh
export LLVM16_AS="$CQPL_DEPS_DIR/llvm/bin/llvm-as"
bash scripts/smoke.sh "$CQPL_PREFIX"
```
