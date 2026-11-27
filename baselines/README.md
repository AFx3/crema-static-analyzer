# Baseline integration

The four comparisons use the original pinned environments and frozen input adaptations. The current paper calls them RQ2. The full replay packages are indexed in [reference-results/SOURCES.json](../reference-results/SOURCES.json) at Git commit `efae4b9`, where their original script paths and manifests resolve together. Use that reference for historical replay. This directory exposes the image identities and retained build metadata used by the RQ2 integration.

| Comparison | Original integration | Dependencies and limits |
|---|---|---|
| FFIChecker | `cqpl/artifact/rq3` | [Pinned image](ffichecker/image.txt), LLVM 13 and the image's Rust/dependency environment. The source revision and build recipe were not established. |
| RUSTY | `cqpl/artifact/rq3_rusty` | [Image and build metadata](rusty), LLVM/Clang 16 and nightly 2023-07-27. The offline cache is extracted from the pinned FFIChecker image or furnished as the hash-identical `registry.tar` recorded in the evidence index. |
| Pincer | `cqpl/artifact/rq3_pincer` | [Image and build metadata](pincer), source commit `1d8e9f28606442cbb8a06f3d936fa1ce32af205b`, nightly 2024-10-11 and the exact Cargo cache from the historical package. |
| MiriLLI | `cqpl/artifact/rq3_mirilli` | [Image metadata](mirilli), upstream MiriLLI 1.2.0 x86 Docker archive, SHA-256 `8053fe6b518f2d25208516176a7811d3d1e158b5007f5b3cd3c7181ce043adbf`. The fresh Cargo cache setup remains unvalidated. |

The Dockerfiles record the original build contexts. Resolve the RUSTY upstream archive and Pincer source tarball from their pinned original packages or an authorized, hash-verified acquisition. Neither a baseline Docker build nor an image pull is required to use the frozen outcomes. See the [evidence and rights notes](../reference-results/README.md).
