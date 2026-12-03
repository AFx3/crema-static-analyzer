# CREMA trait-call identity and context graph consistency

## 1. Root cause and evidence

CREMA builds a canonical graph for local MIR bodies before expanding the selected root into concrete execution contexts. That canonical graph includes trait-default MIR bodies outside the root's compiler-correlated call graph. Their pre-context Rust call and return proxies can survive after the corresponding MIR bodies are omitted from execution-state construction.

The original native seal verified with 738 recorded files and manifest SHA-256 `4df5994d170841d139b33c37e741b931c008fbaeb726f312f1c6c86853031f41`. All 14 systematic canonical graphs contain the same legacy call. In all 14, a directed traversal from the recorded `main` entry reaches neither the static caller nor the pair's entry, continuation and proxy nodes. No compiler-correlated callsite link names the static caller. Twelve graphs separately certify a concrete `as_mut_u8` body. The two global cases have no certified `as_mut_u8` body. Neither situation warrants a mapping from the trait-default entry to a concrete body.

Both representative cases reproduced the original graph error with the historical binary and the verified v4 lock revision. Each producer exited 1 and the complete subject inventory was unchanged. Those reproductions are sealed separately under [historical reproduction with revised locks](/tmp/trait-historical-revised-lock-m8zu4_aw/evidence.json), manifest SHA-256 `41b46263d56939e8f7aa54a4336557a75373137c7ebb247242ce002ede916c59`. The original v2 run was read in place. [Native compatibility audit](SAFEFFI_NATIVE_COMPATIBILITY_AUDIT.md) · [Lock inventories and diffs](SAFEFFI_NATIVE_LOCK_EVIDENCE.json) · [Cache recovery report](EXTENSION_V2_RECOVERY_REPORT.md)

## 2. Source locations and causal chain

1. Local MIR acquisition collects optimized MIR bodies under rustc DefPaths. The raw operand DefPath inside the uninstantiated default body denotes the trait's item `Ptr::as_mut_u8`. For a static caller not observed in the selected-root instance walk, `resolved_local_targets` uses that existing DefPath when building the canonical graph. The producer emits an internal `DummyCall`, Rust entry edge, normal-return edges and a `RustCallMetadata` ledger row. [Local MIR extraction](/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/crema/src/icfg.rs:4146) · [Local target resolver](/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/crema/src/icfg.rs:3509) · [Canonical ICFG construction](/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/crema/src/icfg.rs:4585)
2. The selected-root walk instantiates and normalizes type arguments in the concrete caller. rustc's `Instance::try_resolve` selects a definition and concrete substitution context. DEP1 preserves both the operand and resolved definition identities, the concrete instance, and the linked caller basic block. The Rust-heap/C-free representative's `rust::normal_heap_dealloc::bb0` is one certified caller of `<*mut T as Ptr<T>>::as_mut_u8`. Its proxy, method scope, and continuation are distinct from the static default body's call ledger. [Concrete trait dispatch](/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/crema/src/icfg.rs:3271) · [DEP1 instance binding](/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/crema/src/icfg.rs:2876)
3. Context expansion associates represented instances with canonical scopes through exact callsite links. It materializes Rust blocks per concrete instance and context and replaces proxies owned by represented activations. The trait-default caller has neither such a link nor an execution state. The independent, canonical default `DummyCall` consequently reached the generic non-MIR preservation pass. The pass could neither remap its Rust destination nor find it in `static_exec_ids`, so it correctly rejected that retained edge. [Context expansion](/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/crema/src/execution_graph.rs) · [DEP1 stitching contract](cqpl/DEP1_P2_ICFG_STITCHING_V1.md) · [Execution and annotated graph conservation](cqpl/DEP1_P2_CONTEXT_EXPLICIT_EXECUTION_ICFG_V2.md)

The evidence distinguishes the two identity roles. Rustc has enough information to represent the actual reachable concrete calls. The default's static call records a different, unreachable callsite. It would be incorrect to infer equivalence from a shared method name, and materializing the default body would introduce a path unsupported by the selected-root instance evidence. The failure is a boundary between graph stages. The canonical MIR extraction already contains the disputed nodes, and compilation, input integrity, target and features were independently checked.

## 3. Original graph fragments

The following are literal endpoint forms from the sealed Rust-heap/C-free representative, with only the two long proxy IDs shown in abbreviated form. Neither abbreviated proxy is reachable from `main` in the canonical graph.

```text
rust::Ptr::ptr_arithmetic::bb0
  -- Rust Call -> dummyCall --> dummyCall::…::bb0_internal
dummyCall::…::bb0_internal
  -- dummyCall -> Rust Entry --> rust::Ptr::as_mut_u8::bb0
rust::Ptr::as_mut_u8::bb1
  -- Rust Return -> dummyRet --> dummyRet::…::bb0_internal
dummyRet::…::bb0_internal
  -- dummyRet -> Rust Continuation --> rust::Ptr::ptr_arithmetic::bb1

Compiler-correlated reachable call node: rust::normal_heap_dealloc::bb0
Resolved diagnostic name: <*mut T as Ptr<T>>::as_mut_u8
Resolved concrete instance: instance-hash-v1:4bc2a4fa7eb72cc9ca39def2fc226ede
```

[Original mixed canonical graph](/mnt/dara/cqpl-dataset-extension-validation/extension-v2/native/raw/compatibility/a-code_c_ffi__safeffi_raw_ptr-rust_heap-heap_dealloc_c/analysis/global_icfg.json) · [Original pure canonical graph](/mnt/dara/cqpl-dataset-extension-validation/extension-v2/native/raw/compatibility/a-code_full_rust__safeffi_raw_ptr-global-no_invalidation/analysis/global_icfg.json)

## 4. Independent fixtures

The standalone fixture defines `Step` with two defaults. `First` and `Second` override both. The generic wrappers call the concrete `value` methods through trait dispatch. The unused default `advance` retains a canonical call to the default `value`. The two similarly named concrete implementations have distinct rustc instance IDs in the corrected graph. The mixed packaging adds an original C function and a Rust-to-C call from `main`. Its `cc 1.0.72` build dependency uses the prepared offline registry, and both variants have a canonical v4 lock. The pure copy omits `step.c` because the native producer enumerates authored C independently of Cargo feature activation.

The historical analyzer rejected both variants at `rust::Step::value::bb0`. The corrected analyzer exported a complete graph for each and executed all five queries. The pure graph had 26 nodes and the mixed graph had 35, including six reachable C nodes. Each retained six compiler-correlated Rust activations, both distinct concrete methods, and one retirement certificate. The corrected fixture seal hashes to `dc05ecaa6fdc1a106870c79b602f76c144ecb75c26bbe21a896c5cffad07c8e0`. Compatibility used structural and execution checks. [Fixture source](crema/tests/trait_context/src/main.rs) · [Historical fixture receipts](/tmp/crema-trait-context.HOm5pV/original-fixtures/validation.json) · [Corrected fixture receipts](/tmp/crema-trait-context-final.PKaMdn/corrected-fixtures/validation.json)

## 5. Evaluated alternatives

| Alternative | Preconditions and invariants | Disposition |
|---|---|---|
| Exact instance reconciliation | Requires a compiler-correlated callsite binding, a unique concrete instance and a certified entry and matched return. A shared default name is insufficient, including when concrete calls have compatible types. Ambiguous or missing evidence must keep the existing failure. | Existing activation construction already covers the actual certified calls. The static caller has no link, and remapping its proxy would conflate distinct callsites and introduce synthetic behavior. |
| Proven proxy retirement | Requires typed and exclusively owned internal Rust proxies, exact canonical incident edges, a call continuation from the MIR terminator, certified endpoints from the canonical function metadata, and proof the whole pair and its Rust endpoints lie outside selected-entry and materialized-boundary reachability. | Selected. It removes an unreachable producer artifact after construction of exact activations, while retaining the context-sensitive graph and checks for every other edge. Missing, ambiguous, shared or reachable pairs remain subject to the existing check. |
| Materialize a missing body or activation | Requires authoritative evidence that the actual caller is reachable and that its exact instance and activation can be constructed within the existing profile. Additional opaque, symbolic or context-merging semantics would require review. | Unjustified for these cases. There is no missing compiler-certified activation for this static caller. The correction does not introduce new handling for genuine reachable unsupported trait dispatch. |

## 6. Implemented correction

The new pass conservatively walks the original directed edges from the selected root, all materialized static Rust blocks, remapped boundary proxies, and both ends of all reconstructed edges. It uses that superset to protect even paths that natural entry traversal alone misses because exact contextual expansion has reconstructed their entry. It then recognizes an internal, returning Rust call pair using the existing `RustCallMetadata` ledger and the canonical `DummyCall` and `DummyRet` payloads.

The proof checks unique proxy ownership, matching MIR Call and Return kinds, a MIR-derived same-body continuation, exact edge directions and labels, a unique set of declared callee return blocks, and all incident edges on both proxies. Each relevant canonical endpoint and proxy must be outside the protected closure. Previously replaced or remapped proxies, malformed pairs, and pairs with any additional incident edge are ineligible. In particular, reachable native/FFI boundaries cannot certify retirement through this pass. A certificate lists the removed canonical pair and why it was eligible. The graph exports that optional field only when a pair was retired.

The correction is scoped to the pre-existing non-MIR preservation step. It leaves the original endpoint, closure, required body, ambiguous identity, exact call-to-entry, no bypass, and matched return checks in place. It does not derive identities from name similarity. The emitted concrete identities, exact and bounded context policies, ordinary and exceptional control relations, memory transfers and checker scopes remain governed by their existing logic. A previously valid graph whose static destination already had an execution state cannot meet the retirement proof for that pair. The sealed publication reference is available to test that expectation across supported subjects.

## 7. Source changes and test evidence

The analyzer change is in [`crema/src/execution_graph.rs`](/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/crema/src/execution_graph.rs), including three focused Rust tests. They cover a closed unreachable pair, an unresolved pair reached through a non-MIR boundary, and a private-looking proxy with an extra incident native edge. The two negative cases require the fail-closed error. The [staged runner](/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration/evaluation/crema_trait_validation.py) checks graph closure, activation identity and context, call/return paths, evidence seals and analyzer version. Its tests verify that graph comparison preserves concrete identities and scope and that the graph validator rejects mismatched returns and dangling edges.

| Verification | Result |
|---|---|
| Pinned offline CREMA test suite | 642 passed, one pre-existing ignored |
| Pinned offline CQPL test suite | 352 passed |
| Lightweight Python evaluator tests | 73 passed |
| Independent producer fixtures | Both historical failures reproduced, both corrected fixtures passed |
| Native SVF operational fixtures | 37 consumed outputs matched across 12 fixtures |
| `git diff --check` and frozen input checksums | Passed |

The 14 original SafeFFI failures are audited at the graph level. The corrected SafeFFI compatibility stages and 175-subject operational comparison remain researcher-run. Current evidence gives no compatibility or detection verdict for the systematic cases under the corrected executable. The repair deliberately leaves unresolved reachable proxies, divergent unpaired legacy edges, ambiguous ownership, and cross-language context remapping limits fail-closed.

## 8. Separate installation and build identity

The historical installation stays at `/mnt/dara/cqpl-ae2-corrective.ZP4LQlKw/install`. Its build records source commit `3c02967baa5c06e6c73d2963426e10a1bb395b53`. The historical `execution_graph.rs` bytes also match the starting branch's source SHA-256 `980a4f23863bf0fd9bc90d39bee25bcdafd34d2321a28760556b763b999df933`. The correction is uncommitted on `artifact/cqpl-dataset-extension` at HEAD `bd7cadfe064b2c7e4f7e2adce8d27d194f1ac573`, with corrected source SHA-256 `a1c400800aed4f30721b07ee8d19b3c3121841f444794965d14f594bf33e7104`. Its [source diff](/tmp/crema-trait-context-final.PKaMdn/context-source.diff) has SHA-256 `05ca04863bb1fc4d7361e9e976d2d6dcf5a0695b7f6408f76a5b6ff6b602535b`.

The verified local corrected prefix is `/tmp/crema-trait-context-final.PKaMdn/install`. Its [configuration](/tmp/crema-trait-context-final.PKaMdn/install/share/cqpl/configuration.txt) and [installation manifest](/tmp/crema-trait-context-final.PKaMdn/install/share/cqpl/SHA256SUMS) record the exact build paths and hashes. The bootstrap used the pinned Rust nightly-2024-11-21, rustc `3fee0f12e`, Cargo `66221abde`, Rust-internal LLVM 19.1.3, Clang 14.0.0-1ubuntu1.1, GCC/G++ 11.4.0, CMake 3.31.4 and two jobs. The driver reused LLVM 16.0.4 and SVF 3.1 static build inputs, SVF source revision `c28040934003d16c4740faa36610147a9b96d823`, jsoncpp 1.9.5, Z3 4.8.8.0 with 4.8.12 headers, and historical `extapi.bc` SHA-256 `4a69cca93f7031982011012bfd6e6b11440363032556c1012bde9a3c96e4d020`. Rust used the locked, offline, nonincremental debug profile. The driver was rebuilt in CMake Debug from the archived dependency configuration.

| Payload | Corrected SHA-256 |
|---|---|
| CREMA binary | `3336f713607873e32fd9b74ed602bc85215e45c01f769ee1df5f4d09f995eb60` |
| FFI extractor | `c660cff0775106e0b52ad9f660bcee6e41906a3ce76588665b44b3e9106a922f` |
| CQPL checker | `7dea88773b2d9922ee709434c5f699b157b4afa9411784d796545b247fe2ee98` |
| SVF driver | `d395da1377b1691f61bc5fc76b0bb0424926faba01cfe33a3537960168393f8c` |
| Installation manifest | `bdc539a67136aaec5545a5f9d8340ea6f876ac9886e5f8e1394e7f62a89519c8` |

| Analysis input | SHA-256 |
|---|---|
| Full memory-safety profile | `b73cb00e28a3afe8e74b13da34445ffeb0b5186cfb2cf07ac4a22df253870531` |
| ML | `3976464a37e9f87b52fb0e4280cc317ccc5cc87dc1e278938206feb4706b3594` |
| DF_NORMAL | `b66ec725ccb9eadd6a562e70fabcfaf95f2f9ea57ff9ed6d02a976bb7c16fe77` |
| DF_FULL | `9e8e50ae384d78db6dea4f2cca3e0667bfea9e1e6962223ecb220adaac2af7eb` |
| UAF | `4def454e37cda3f1fa88305a85bdd2e59d03add8bfa8c5ceb92e68104981b6f7` |
| ALLOC_MISMATCH | `3f55b9bf792527dfae6f686a659119191628af89a9a362b8b1bb6eefdb336eed` |

## 9. Researcher build and staged validation commands

Run on the configured workstation with the already prepared native dependency tree. This uses a fresh persistent directory. Use a new directory name for an independent rebuild.

```bash
set -euo pipefail
cd /mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration
work=/mnt/dara/cqpl-dataset-extension-validation
run="$work/trait-context-v1"
old=/mnt/dara/cqpl-ae2-corrective.ZP4LQlKw/install
mkdir -- "$run"
export CQPL_BUILD_DIR="$run/build" CQPL_PREFIX="$run/install" CQPL_SCRATCH_DIR="$run/scratch"
export CQPL_CC=gcc-11 CQPL_CXX=g++-11 CQPL_JOBS=2 CREMA_CLANG=/usr/lib/llvm-14/bin/clang
export RUSTUP_HOME=/mnt/dara/dara-dev/toolchains/rustup CARGO_HOME=/mnt/dara/dara-dev/toolchains/cargo
export CQPL_SVF_SOURCE=/mnt/dara/cqpl-ae2-corrective.ZP4LQlKw/svf-source
export LLVM_DIR=/home/af/Documenti/a-phd/SVF/llvm-16.0.0.obj/lib/cmake/llvm
export SVF_DIR=/home/af/Documenti/a-phd/SVF/Release-build/lib/cmake/SVF
export jsoncpp_DIR=/usr/lib/x86_64-linux-gnu/cmake/jsoncpp
export Z3_LIBRARY=/home/af/Documenti/a-phd/SVF/z3.obj/bin/libz3.so Z3_INCLUDE_DIR=/usr/include
export CQPL_EXTAPI="$old/share/cqpl/extapi.bc"
git rev-parse HEAD > "$run/source-head.txt"
git diff -- crema/src/execution_graph.rs > "$run/context-source.diff"
git status --porcelain --untracked-files=all > "$run/source-status.txt"
bash scripts/bootstrap.sh --stage preflight
bash scripts/bootstrap.sh
bash scripts/verify.sh "$CQPL_PREFIX"
sha256sum --quiet -c reference-results/INPUTS_SHA256SUMS
(
  source scripts/toolchain.env
  sysroot=$(rustup run "$RUST_TOOLCHAIN" rustc --print sysroot)
  export LD_LIBRARY_PATH="$sysroot/lib" CARGO_INCREMENTAL=0
  rustup run "$RUST_TOOLCHAIN" cargo test --jobs 2 --locked --offline --manifest-path crema/Cargo.toml --target-dir "$CQPL_BUILD_DIR/crema"
  rustup run "$RUST_TOOLCHAIN" cargo test --jobs 2 --locked --offline --manifest-path cqpl/cqpl_checker/Cargo.toml --target-dir "$CQPL_BUILD_DIR/cqpl"
)
```

Stage A reproduces the original failure and validates both corrected fixtures. The runner executes from a private installation copy because SVF writes a preprocessed file beside `extapi.bc`.

```bash
python3 -B -m evaluation.crema_trait_validation fixtures --work-root "$work" --prefix "$old" --out "$run/original-fixtures" --expect-original-failure
python3 -B -m evaluation.crema_trait_validation fixtures --work-root "$work" --prefix "$CQPL_PREFIX" --out "$run/corrected-fixtures"
```

Stages B and C use the versioned lock revision. The representative gate checks one Pure Rust configuration and one Rust/C configuration. The remaining stage requires a sealed successful representative receipt with matching executable, query, profile, Cargo preparation and revised package identities.

```bash
session="$work/extension-v2"
revision="$session/recovery/native-locks-v1/lock-revision"
if [[ ! -f "$revision/SHA256SUMS" ]]; then
  python3 -B -m evaluation.safeffi_workflow revise-locks --work-root "$work" --session "$session" --recovery native-locks-v1
fi
python3 -B -m evaluation.crema_trait_validation representative --work-root "$work" --prefix "$CQPL_PREFIX" --lock-revision "$revision" --after "$run/corrected-fixtures" --out "$run/representative"
python3 -B -m evaluation.crema_trait_validation remaining --work-root "$work" --prefix "$CQPL_PREFIX" --lock-revision "$revision" --after "$run/representative" --out "$run/remaining"
```

## 10. Operational-equivalence validation

Stage D runs only the historical 175 native subjects and five queries per subject as an isolated validation. The reference campaign contains all 175 exported graphs and 875 query records in its original seal. The later `tables.zip` beside the sealed files is outside the comparison inputs. The runner checks the source digests, historical analyzer/checker identities and query hashes, then records exact differences per subject and query. Both the historical graphs and their manifest were read and their comparison schema checked before handing off this stage.

```bash
reference=/mnt/dara/cqpl-publication-evaluation/results/20261201T064301422739Z-all-wm7rze1g
python3 -B -m evaluation.crema_trait_validation publication --work-root "$work" --prefix "$CQPL_PREFIX" --reference "$reference" --out "$run/publication-equivalence"
```

The separately checked native sidecar equivalence can be reproduced from the pinned archive with a disposable installation copy.

```bash
cp -a -- "$CQPL_PREFIX" "$run/svf-probe-install"
python3 -B scripts/verify-svf-equivalence.py --prefix "$run/svf-probe-install" --archive "$PWD/reference-results/local-archives/svf-operational-equivalence.tar.gz" --out "$run/svf-equivalence"
```

The comparison sorts JSON object keys and the top-level collections of nodes, successors, typed edges, capabilities, execution states, activation and relation records. It preserves multiplicity, concrete instance IDs, call keys, node IDs, and nested order such as call context. In annotation and model provenance fields named `file` or `raw_span`, absolute locations anchored at `/tests_and_target_repos/` are converted to the corresponding repository-relative location. All other fields retain their original values. Raw graph SHA-256 values accompany normalized additions and removals. Query deltas cover execution status and exit code, verdict and assessment, finding counts, and operational predictions and reasons. A discrepancy produces a sealed report and a review-required exit code. Scope or query changes cannot be justified by an unchanged aggregate. Investigate every unexpected delta against raw outputs and the certificate before deciding whether any old result is equivalent.

## 11. Receipt invalidation and Git status

The corrected CREMA executable has a new hash. Previously sealed analyzer results remain evidence for their recorded executable. This includes the successful sanitizer repair and minimal working example and the 19 reused v1 native records. A future corrected compatibility aggregate requires new attempts or a separate verified equivalence determination for the exact subject, tool, packaging and queries. The staged runner creates separate receipts and performs no such reuse. The underlying baseline tools have their own identities and their previous execution receipts do not certify new CQPL predictions.

The branch remains `artifact/cqpl-dataset-extension` with the incoming uncommitted dataset work intact. The tracked analyzer diff is confined to `crema/src/execution_graph.rs` with 201 insertions and two deletions, including the three focused Rust tests. The standalone fixture files under `crema/tests/trait_context/`, `evaluation/crema_trait_validation.py`, `evaluation/test_crema_trait_validation.py` and this report are new untracked files. Historical analyzer files, subject sources, oracle, queries, profile and sealed evidence retain their identities. The candidate inventory remains 210 and unfrozen. No full benchmark evaluation or baseline recovery was launched, and no commit or publication was made.
