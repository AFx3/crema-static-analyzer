# Extension-v2 compatibility recovery

## A. Root cause and traceback

All four baseline adapter processes returned exit 0 and wrote their normalized per-case records. The workflow then left its shared `tempfile.TemporaryDirectory` context. CPython's cleanup tried to unlink a generated file under the FFIChecker registry. When that failed, it called `os.chmod(parent, 0o700)` in `tempfile._resetperms`. The process could not change the mode of the foreign-owned `entry_points` directory. That raised EPERM before the workflow wrote `baselines/attempts.json` or the baseline seal.

The original CLI caught the exception and printed one line. The following is the relevant part of a disposable reproduction on CPython 3.10.12 with the observed permission errors injected. It uses the real `TemporaryDirectory.cleanup()` and `shutil.rmtree()` code.

```text
File "/usr/lib/python3.10/shutil.py", line 679, in _rmtree_safe_fd
    os.unlink(entry.name, dir_fd=topfd)
PermissionError: [Errno 13] simulated foreign directory: 'jemalloc_sys'

During handling of the above exception, another exception occurred:

File "/usr/lib/python3.10/tempfile.py", line 1021, in cleanup
    self._rmtree(self.name, ignore_errors=self._ignore_cleanup_errors)
File "/usr/lib/python3.10/tempfile.py", line 1003, in _rmtree
    _rmtree(name, onerror=onerror)
File "/usr/lib/python3.10/shutil.py", line 681, in _rmtree_safe_fd
    onerror(os.unlink, fullname, sys.exc_info())
File "/usr/lib/python3.10/tempfile.py", line 987, in onerror
    _resetperms(_os.path.dirname(path))
File "/usr/lib/python3.10/tempfile.py", line 425, in _resetperms
    _dont_follow_symlinks(_os.chmod, path, 0o700)
File "/usr/lib/python3.10/tempfile.py", line 416, in _dont_follow_symlinks
    func(path, *args)
PermissionError: [Errno 1] simulated foreign owner: '/tmp/…/target/entry_points'
```

In the original session the path ended in `baselines-8emh731j/ffichecker/ffichecker-cargo/registry/src/github.com-1ecc6299db9ec823/jemalloc-sys-0.3.2/target/entry_points`. The later missing-seal error came from aggregation reading the interrupted baseline phase.

## B. Filesystem and process identities

The read-only inspection saw the session on ext4 at `/mnt/dara` (`/dev/sda3`, `ro,nosuid,nodev,noatime` in the audit environment). The host audit process ran as UID:GID 1000:1000. The sealed preparation has the crate directory but no `target/entry_points` at that location. The scratch directory contains the following ordinary directories and file.

| Scratch path relative to the extracted crate | Type | Mode | UID:GID observed |
|---|---|---:|---|
| `.` | directory | 0755 | 1000:1000 |
| `target` | directory | 0755 | 65534:65534 |
| `target/entry_points` | directory | 0755 | 65534:65534 |
| `target/entry_points/jemalloc_sys` | regular file | 0644 | 65534:65534 |

These are the IDs visible in the audit mount. The original host namespace mapping for the container UID was unavailable. The FFIChecker preparation explicitly used container UID:GID 0:0. Its analysis adapter had no `--user` override and mounted the cache read-write into its root Cargo environment. MiriLLI explicitly uses 0:0 with `DAC_OVERRIDE` and also mounts its cache read-write. Its historical per-case cleanup reaches the disposable subject tree only. RUSTY uses host UID:GID and unpacks a read-only tar mount inside the container. Pincer uses host UID:GID, a host scratch tar extraction and a separate in-container `CARGO_TARGET_DIR`. The observed failure involved generated files in an unpacked dependency, which explains why archive checksums and the initial copy could succeed.

## C. Existing phase integrity

Each listed seal passed member-by-member SHA-256 verification against the actual directory inventory. The original preparation, preflight and native plan hashes match. The interrupted baseline and aggregate copied that same plan. The verified v1 source is `results/20261202T074306938506Z-all-3dvj2349` under the validation workspace, manifest SHA-256 `135cef63d6e018cb537efd2077b977d6ab4b280a563eb58afe1dca0f6c2171e5`.

| Session phase | Verified members | SHA-256 of `SHA256SUMS` |
|---|---:|---|
| `packages` | 1,362 | `4608c93e64084d6aca2309432083e31c3d88adcc756708b6a3cd904da86e7793` |
| `prepare` | 42,092 | `572bf7f68414ad1e21c0f956e50ca82c8edcd9f9639f39bb1d14f333563e8cae` |
| `preflight` | 14 | `98fdcb9937079451cf53fe43f39207f049a47bf9d75c9c5385412a39b4794e14` |
| `native` | 738 | `4df5994d170841d139b33c37e741b931c008fbaeb726f312f1c6c86853031f41` |
| `review-mirilli` | 1 | `c4bf32521dfa437214c258f7f91896f314a221d7aa4298e96814019def3a49b4` |

Preflight attests the four pinned image IDs, native installation verification and GCC/G++ 11.4.0. The sealed MiriLLI review has nine v1 RUSTY subjects. It maps AM for df-01, df-03, ub-01, ub-02 and ub-03, DF for df-02, and ML for leak-01 and leak-02. It retains the uaf-01 diagnostic as `OTHER_UB` under the existing mapping. The review stores diagnostic hashes and text under `review-mirilli/review.json`. All 19 native and 40 baseline v1 records already accepted by the plan retain their existing lineage.

## D. Native compatibility by SafeFFI case

All 16 offline locked fetches and all 16 standalone locked builds succeeded with unchanged standalone inputs. The separate producer attempts have different outcomes. All recorded Cargo plans selected the specified target and root `main`, used `--no-default-features`, and left `--all-features` off. Systematic rows below request the representation in the case name, `flow_creationInvalidation`, and the two features in the second column. The third column lists the only features added by resolution. Standalone rows have empty requested and resolved feature sets.

| SafeFFI case suffix | Other requested features | Added by closure | Model and reachability | Queries |
|---|---|---|---|---|
| `raw_ptr-global-no_invalidation` | `creation_global`, `no_invalidation` | — | G, Rust-only configuration | I |
| `raw_ptr-rust_heap-heap_dealloc_rust` | `creation_rust_heap`, `heap_dealloc_rust` | `creation_rust` | G, Rust-only configuration | I |
| `raw_ptr-rust_heap-heap_dealloc_c` | `creation_rust_heap`, `heap_dealloc_c` | `creation_rust` | G, C reachability unresolved | I |
| `raw_ptr-rust_heap-no_invalidation` | `creation_rust_heap`, `no_invalidation` | `creation_rust` | G, Rust-only configuration | I |
| `raw_ptr-c_heap-heap_dealloc_rust` | `creation_c_heap`, `heap_dealloc_rust` | `creation_c` | G, C reachability unresolved | I |
| `raw_ptr-c_heap-heap_dealloc_c` | `creation_c_heap`, `heap_dealloc_c` | `creation_c` | G, C reachability unresolved | I |
| `raw_ptr-c_heap-no_invalidation` | `creation_c_heap`, `no_invalidation` | `creation_c` | G, C reachability unresolved | I |
| `reference-global-no_invalidation` | `creation_global`, `no_invalidation` | — | G, Rust-only configuration | I |
| `reference-rust_heap-heap_dealloc_rust` | `creation_rust_heap`, `heap_dealloc_rust` | `creation_rust` | G, Rust-only configuration | I |
| `reference-rust_heap-heap_dealloc_c` | `creation_rust_heap`, `heap_dealloc_c` | `creation_rust` | G, C reachability unresolved | I |
| `reference-rust_heap-no_invalidation` | `creation_rust_heap`, `no_invalidation` | `creation_rust` | G, Rust-only configuration | I |
| `reference-c_heap-heap_dealloc_rust` | `creation_c_heap`, `heap_dealloc_rust` | `creation_c` | G, C reachability unresolved | I |
| `reference-c_heap-heap_dealloc_c` | `creation_c_heap`, `heap_dealloc_c` | `creation_c` | G, C reachability unresolved | I |
| `reference-c_heap-no_invalidation` | `creation_c_heap`, `no_invalidation` | `creation_c` | G, C reachability unresolved | I |
| `simple-sanitizer-uaf` | — | — | Valid model, 0 reachable C nodes, producer exit 0, outer input integrity failed | I |
| `minimal-working-example` | — | — | Valid model, 38 reachable C nodes, producer exit 0, `COMPATIBLE` | All five OK |

G means CREMA selected bin `safeffi-simple-tests` at `src/main.rs`, then exited 1 during model construction. All 14 producer logs end with `DEP1-P2 context graph incomplete: non-MIR producer edge targets an unrepresented Rust body node: rust::Ptr::as_mut_u8::bb0`. The failures prevented export of a complete graph, identity and coverage artifact set. The eight FFI configurations have sealed `REVIEW_NO_REACHABLE_C` states because graph construction failed before they could establish reachability. The six other systematic cases are configured as Rust-only.

I means all five queries have `PRODUCER_INPUT_CHANGED` in the outer receipt and no checker execution. That outer status also applies to the simple sanitizer case, whose selected target is the original example `use-after-free` at `examples/use-after-free.rs`. Its complete model is independent of the outer input-integrity verdict. The native producer scratch was unavailable for a byte-by-byte diagnosis of the integrity change. The minimal working example selected bin `minimal_working_example` at `src/main.rs`. The five query IDs are ML, DF_NORMAL, UAF, ALLOC_MISMATCH and diagnostic DF_FULL.

Sources for the table are `native/attempts.json` and, for each target, `native/raw/compatibility/<family>__<case>/analysis/{cargo-plan.json,producer.status.json,producer.stderr}`.

## E. Per-tool dependency preparation

Each verified closure below has its active registry archives present and checked against the sealed lockfile checksums. The counts come from the individual preparation receipts and their subprocess records.

| Tool | Recorded Cargo | Cases | Fetch OK | Locked offline metadata OK | Active checksum closure verified | Offline build OK | Acquisition or other preparation failures |
|---|---|---:|---:|---:|---:|---:|---:|
| FFIChecker | 1.58.0-nightly `294967c53` | 18 | 18 | 18 | 18 | 18 | 0 |
| RUSTY | 1.73.0-nightly `7ac9416d8` | 18 | 18 | 18 | 18 | 18 | 0 |
| Pincer | 1.83.0-nightly `15fbd2f60` | 25 | 25 | 25 | 25 | 25 | 0 |
| MiriLLI | 1.81.0-nightly `a1f47ec3f` | 25 | 25 | 25 | 25 | 25 | 0 |

Evidence is in `prepare/<tool>/cargo-version.stdout` and `prepare/<tool>/cases/<target>/{receipt.json,closure.json,metadata-offline.stdout}`. These are preparation outcomes. Analyzer outcomes from the interrupted phase are listed separately below.

## F. Corrective implementation

- Portable cache materialization preserves crate archive and index bytes, supported Cargo configuration and Git dependencies when present. It copies into host-owned directories without copying foreign owners, ACLs or extended attributes. It omits unpacked `registry/src`, Cargo coordination/cache databases and transient targets. It preserves MiriLLI's sysroot cache and creates an empty private `tmp`. For directory seeds it permits only relative links to retained in-tree inputs and rejects unsafe links or special files. Tar consumers keep their existing regular-file and directory contract.
- Recovery derives new caches from the sealed preparation and records the original preparation, packages, preflight, plan and pinned image identities. It checks all retained file bytes and compares each crate archive inventory with the original lock receipt. The pinned-client probe compares `cargo metadata --locked --offline` results and root features for all planned subjects. Probe inputs are mounted read-only and the cache is a disposable copy. The probe performs no builds or analyzer runs.
- FFIChecker and MiriLLI receive private writable clones. A separate offline invocation of the same pinned image uses `find /cache -mindepth 1 -delete` with exactly one bind mount, limited capabilities, and no symlink traversal. The researcher uses normal Docker access. Cleanup runs after the analyzer timing interval. A cleanup failure preserves scratch and a diagnostic receipt. It leaves complete normalized analyzer records available to seal. RUSTY and Pincer keep their original isolation and invocation.
- Recovery keeps the original session directories and records new checkpoints under `recovery/<name>`. Each tool is independently sealed and tied to the exact plan and cache/probe receipts, with stable raw paths. A retry preserves interrupted work and reuses only complete matching checkpoints. The combined baseline phase is sealed only once all required checkpoints validate. Aggregation fails with the phase to resume if the baseline seal is absent. Any later authorized measurement can verify and use the cache receipt linked by the aggregate.

## G. Interrupted baseline evidence and reuse

The interrupted `baselines` directory has a matching plan, all four process-status and normalized files, and all 86 planned case rows. Its per-tool raw outputs lack an independently anchored seal, and the final `attempts.json` was never written. The seals found in scratch are for the embedded historical RUSTY and Pincer reference packages. They do not authenticate the outputs of this attempt. All 86 rows below remain interrupted evidence and are excluded from formal reuse. Both the interrupted evidence directory and `baselines-8emh731j` stay in place.

| Tool | Outcomes read from interrupted normalized files |
|---|---|
| FFIChecker | 18 `COMPLETED` |
| RUSTY | 8 `COMPLETED`, 8 `RUNNER_FAILURE`, 1 `PREPROCESSING_FAILURE`, 1 `ANALYSIS_FAILURE` |
| Pincer | 10 `COMPLETED`, 15 `INPUT_CHANGED` |
| MiriLLI | 16 `DIAGNOSTIC_REVIEW`, 6 `EXIT_ZERO`, 3 `SEMANTIC_REVIEW_REQUIRED` |

The RUSTY runner errors on the eight systematic FFI cases include its lockfile-change guard. The retained before/after record for `safeffi_raw_ptr-rust_heap-heap_dealloc_c` shows formatting changes with version 3 retained. The other RUSTY failures are the mix-mem-allocator build and rc-test analyzer. Pincer's 15 before/after digests differ only at `Cargo.lock`. The inspected lock comparison shows the generated v3 lock rewritten as v4. These input-integrity and execution outcomes are separate from the cleanup failure and remain visible if reproduced. No result or detection mapping was changed.

| Stream | Reused v1 records | v2 scope | Attempts to run in recovery |
|---|---:|---:|---:|
| Native | 19 | 16 | 0, retain existing sealed records |
| FFIChecker | 10 | 18 | 18 |
| RUSTY | 10 | 18 | 18 |
| Pincer | 10 | 25 | 25 |
| MiriLLI | 10 | 25 | 25 |

## H. Verification and regression tests

- `python3 -B -m unittest discover -s evaluation -q` passed 63 tests, including the original 51. The new tests cover cache materialization, safe link handling, metadata and generated output isolation, tar and MiriLLI input preservation, the CPython EPERM chain, checkpoint interruption and reuse, cleanup failure after normalized output, preparation identity mismatch, locked offline probe equivalence and mismatch, and early rejection of incomplete aggregation.
- All four actual portable caches were materialized and verified in a disposable directory. The derived copies matched the sealed input archive bytes and the 86 lock inventories.
- Installed host Cargo from `nightly-2024-11-21` resolved the prepared Pincer minimal-working-example offline from a cache initially lacking `registry/src`. It reconstructed that directory, used the same `cc 1.0.72` registry identity as the original metadata, and left the lock SHA-256 unchanged. The four pinned image clients' probes and the in-image cleanup are pending researcher execution.
- `git diff --check` passed. The path-limited comparison to HEAD found no changes in analyzers, original benchmark sources, original oracles, RQ3, or historical reference results. The historical oracle still hashes to `6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a`. The extension-v1 and v2 input seal digests remain `53d68e259d147c3bc717e065d3c3880313e7ef33a3902cdc89d0d9a98c6dbe47` and `21fb7d2dca1fddc70c215537b8f680952af32147cfd6463d34780a943c8de654`.

## I. Exact resume commands

Run as the workstation user with access to the already pinned Docker images. The recovery steps use the existing sealed preparation and do not acquire dependencies. Use the same identifier when retrying after an interruption.

```bash
set -euo pipefail
cd /mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration
work=/mnt/dara/cqpl-dataset-extension-validation
session="$work/extension-v2"
recovery=portable-cargo-v1
python3 -B -m evaluation.safeffi_workflow recover-caches --work-root "$work" --session "$session" --recovery "$recovery"
python3 -B -m evaluation.safeffi_workflow probe-caches --work-root "$work" --session "$session" --recovery "$recovery"
python3 -B -m evaluation.safeffi_workflow baselines --work-root "$work" --session "$session" --recovery "$recovery"
python3 -B -m evaluation.safeffi_workflow aggregate --work-root "$work" --session "$session" --recovery "$recovery"
aggregate="$session/recovery/$recovery/aggregate"
(cd "$aggregate" && sha256sum --quiet -c SHA256SUMS)
cat "$aggregate/technical-coverage.md"
```

For a retry from a new shell, use the same path assignments and repeat the stage that failed. In particular, repeat `baselines` with `--recovery portable-cargo-v1` after an interrupted baseline runner. Its existing sealed tool checkpoints will be verified and reused.

## J. Remaining aggregation and freeze blockers

Aggregation awaits the pinned-client offline cache probe and the sealed baseline checkpoints. A successful aggregation can include documented failed analyzer attempts. It will retain the sealed native limitations listed above. Addressing the systematic CREMA model construction failures and the simple sanitizer input-integrity failure needs a separate technical decision and evidence. The conditional minimal working example annotation still needs scientific confirmation. The researcher must authorize the final annotations, technical eligibility and membership through the freeze procedure. The candidate inventory is still 210 projects, with no membership change from this recovery.

## K. Modified files and Git status

The branch remains `artifact/cqpl-dataset-extension` at `bd7cadfe064b2c7e4f7e2adce8d27d194f1ac573`, with the incoming uncommitted changes retained.

| File | Recovery change |
|---|---|
| `evaluation/portable_cargo.py` | Portable input projection and safe byte copying |
| `evaluation/extension_dependencies.py` | Portable cache packaging and read-only input option for Cargo probes |
| `evaluation/baselines_run.py` | Private directory caches and separately recorded pinned-image cleanup |
| `evaluation/safeffi_workflow.py` | Cache derivation, offline equivalence probe, tool checkpoints and recovery-aware aggregation |
| `evaluation/safeffi_inputs.py` | Recovery receipt and checkpoint lineage verification |
| `artifact.py` | Retain a baseline scratch tree when cache cleanup has a recorded issue |
| `evaluation/test_extension_recovery.py` | Recovery and isolated filesystem regression tests |
| `evaluation/README.md` | Recovery phase documentation |
| `EXTENSION_V2_RECOVERY_REPORT.md` | Audit, verification and resume instructions |

The tracked modified paths are `artifact.py`, `evaluation/README.md`, `evaluation/baselines_run.py`, `evaluation/cqpl_run.py`, `evaluation/prepare_inputs.py`, `evaluation/reporting.py`, `evaluation/table-schema.json` and `evaluation/workspace.py`. The extension modules, dataset directory, extension tests and implementation reports remain untracked as before, with the three new recovery files also untracked. No sealed session file was changed. No compatibility or measurement analyzer was launched during this recovery work, and no dataset was frozen, committed or pushed.
