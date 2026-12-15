# Frozen evidence

The reference is branch `fix/cqpl8-mir-deref-write-export` at commit `efae4b998f2c9e5afa8084d83b97a561fe30c50c`. Use the pinned commit for any historical checkout. [SOURCES.json](SOURCES.json) records Git tree identities, original experiment locations and SHA-256 values. Original filenames and paths embedded in records are provenance.

## Evidence map

| Experiment | Publication records | Original evidence |
|---|---|---|
| RQ1 post-fix | [`rq1/`](rq1) holds the 875 five-query outcomes, 700 primary cells, raw checkpoint archive, logs, tool hashes and the CStringCargo review. The canonical oracle and target configuration are in [`evaluation/`](../evaluation). | `cqpl/artifact/rq1_postfix` and `CQPL8_FPF_PORT_VALIDATION` at the reference commit. |
| RQ2 internal | [`rq2/`](rq2) holds the four comparison record sets, exclusions, metrics, historical CQPL references and provenance. [Baseline metadata](../baselines/README.md) identifies pinned images and dependencies. | Git packages `ffichecker`, `rusty`, `pincer` and `mirilli` in the index preserve original runs, adapted inputs, raw diagnostics, runners and replay records with their original manifests. |
| RQ2 external RUSTY | [`rq2/rusty-external/`](rq2/rusty-external) keeps the author-reference and actual paired results in separate directories. [Evaluation inputs](../evaluation/rq2/rusty-external/README.md) include the original annotation and input manifests, generated build inputs and paired replay add-on. | The author-reference ZIP and historical exact-binary replay remain in Git. The local paired archive retains actual tool diagnostics, prepared inputs, logs, raw queries and graph audits. The two CQPL prepared subject inventories agree on all 62 relative paths and SHA-256 values. The author-reference reporter can use the content-identical subjects with its own original query records. |
| RQ3 post-fix | [`rq3/`](rq3) holds the 45 outcomes, original source hash inventories, historical witness comparisons and manual-review records. [`inputs.json`](../evaluation/rq3/inputs.json) identifies the exact snapshot, target, source hash set, command and five query entries for each project. | The local archive holds all nine post-fix model/identity pairs, query/explanation records and campaign logs, the October source snapshots and commands, and the historical query records. The older October model/identity pairs remain at the original campaign root. |
| SVF | [`toolchain/`](toolchain) holds original release, build and operational-equivalence reports, flags and dependencies. | The local SVF archive holds both sides of the 12-case equivalence evidence and the reference extapi.bc. The original driver stays in `SVF-example/src/svf-example` and is also recoverable from Git. |

The reference commit also retains the older CREMA campaign trees and baseline snapshots, legacy replication and acquisition tools, the RustSec development benchmark, and generated outputs removed from the publication source tree. Some legacy development gates require their original tracked paths or off-Git inputs. Run those gates from the matching historical checkout.

## Verify

From this directory, `sha256sum -c SHA256SUMS` checks the curated records. From the repository root, `sha256sum -c reference-results/INPUTS_SHA256SUMS` checks the publication input paths. The RQ1 package manifest also works from `rq1/`. For the historical packages, inspect the paths in [SOURCES.json](SOURCES.json), then check the original manifests from their original package roots in a reference checkout. The FFIChecker provenance pins its oracle, CQPL reference, raw results, runner and evaluator. Partial snapshots here retain original manifest files and provenance where useful. Those original manifests describe the full historical package.

`local-archives/` holds one restricted local copy of each sealed raw archive. The archives are ignored by Git. Verify the archive SHA-256 against the index before reading or extracting it in a private directory. The accompanying [member manifests](archive-manifests) verify the uncompressed files. Original campaign directories remain available at the paths in the index. A clone supplies the curated records and retained Git objects. Source-bearing RQ3, actual paired RUSTY and SVF records require separately authorized access to the local archives.

## Gaps and redistribution

- RQ3 has post-fix outcome and finding counts for all nine projects. The older 21/21 Table 5 witness check applies to its historical run. Post-fix witness-level review remains open, as do authored LOC, project timing and any upstream revision or adaptation history absent from the recorded snapshots.
- Comparable paired internal runtime measurements are unavailable. Keep baseline timers and boundaries in provenance. FFIChecker's upstream revision and build recipe remain unresolved. MiriLLI's diagnostic mapping awaits independent review and its cache bootstrap awaits validation.
- The repository MIT license covers the repository's own licensed material. Review the rights for upstream archives and benchmark snapshots, adapted source or excerpts in diagnostics, images, binary/bitcode payloads and dependency caches before public distribution. This applies to the external RUSTY DOI archive and its source-bearing evidence, Pincer's source archive/cache and adapted inputs, FFIChecker and MiriLLI images and snapshots, the nine GitHub snapshots, and linked SVF/LLVM/Z3/jsoncpp components. Keep acquisition URLs, digests and original notices. The original Git history also carries third-party material and needs review before any public release.
- Exact historical replays depend on the pinned toolchain, images and caches. The external RUSTY baseline uses the historical image and registry cache with a separate generated Cargo library adaptation. Its two CQPL C-root probes still lack established root paths. Fresh external acquisition and independent replay remain open.

## Toolchain and installation

AE-2 must build and install the analyzers and SVF out of source into a movable prefix. CREMA still embeds its manifest directory, invokes the driver with an SVF working directory, and uses shared FFI scratch state. The bootstrap still uses debug builds, absolute aliases and unlocked tool build commands. The present driver has a host-specific ELF RUNPATH. The checkout's local build caches and aliases still serve the workstation.

The recorded SVF rebuild used SVF 3.1, LLVM 16.0.4, Z3 and jsoncpp, GNU C/C++ 11.4.0 and CMake 3.31. It used Debug GNU++17 driver flags with PIC and no RTTI, linked to Release SVF archives. Pin archive and `extapi.bc` acquisition, build flags, LLVM/SVF ABI compatibility and dynamic-library dependencies. The same-host check verified 37 operational artifacts across 12 cases and recorded 39 diagnostic differences. A clean-host relocated build, read-only-input or private-scratch checks, and Rust-only/FFI equivalence remain open.

## Final paper evidence

[The paper release index](paper-release.json) records the scientific revision,
source manifests and external archive checksums. The originally sealed RQ1/RQ3
directory is a separate release asset. Retrieve it with its existing manifest,
alongside the new RQ2 evidence and the supplementary raw RQ3 causal controls.
The external release directory is intended for checksum-verified transfer via
an access-controlled artifact deposit. Obtain permission for onward
distribution of each archive. The Git checkout carries the small checksum
index, while the deposit carries the raw evidence, binaries and dependencies.
See [the evaluation instructions](../evaluation/README.md#paper-rcanary-comparison)
for replay and preflight.

The [rCanary publication record](../baselines/rcanary/PUBLICATION.json)
records the registry identity and anonymous verification after the scientific
freeze. The paper release index retains the image identities recorded at freeze time.
