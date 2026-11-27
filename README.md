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

## Evaluator workflow

1. Acquire the pinned toolchain, native libraries and offline Cargo caches. Acquire authorized baseline images and evidence archives for the experiments you select. [Build guide](scripts/BUILD.md) · [Baseline requirements](baselines/README.md)
2. Build and verify the installation, then run the bounded smoke. `LLVM16_AS` must point to LLVM 16.0.4's native `llvm-as`.

   ```sh
   bash scripts/bootstrap.sh
   bash scripts/verify.sh
   export LLVM16_AS="$CQPL_DEPS_DIR/llvm/bin/llvm-as"
   bash scripts/smoke.sh "$CQPL_PREFIX"
   ```

3. Choose writable output and scratch filesystems. Prepare evaluation inputs with `python3 artifact.py --rq all --prepare --fetch-cargo` and supply any authorized archive overrides. Use the arguments in the resulting `prepared.json` for `--preflight --check-cargo`, a deterministic `--pilot 4`, and full `--rq rq1`, `--rq rq2` or `--rq rq3` runs. Hold the host configuration and cache policy fixed. [Exact evaluator commands](evaluation/README.md#evaluator-commands) · [Acquisition matrix](baselines/README.md)
4. Find the unique run directory printed by the launcher. It contains canonical records, receipts, differences and tables. Render again from that immutable run or from the reviewed frozen records.

   ```sh
   python3 artifact.py --rq rq1 --report-only --from-run /path/to/completed-run
   python3 artifact.py --rq all --report-only --frozen
   ```

The researchers validated the AE-2 installation locally, including relocation, regression and 37/37 consumed SVF outputs. The unified AE-3 campaign adapters await researcher execution. Native clean-host reconstruction remains unvalidated. [Evidence and archive access](reference-results/README.md)
