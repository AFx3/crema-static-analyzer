# Evaluation input acquisition

Use the historical Git objects reachable from `efae4b9`. Original packages,
cohorts, exclusions, checksums and off-Git archive identities are indexed in
[reference-results/SOURCES.json](../reference-results/SOURCES.json).
Run the following preparations from the publication checkout. Supply a
writable scratch filesystem with room for the caches. The full workflow and
reuse arguments are documented in the [evaluation guide](../evaluation/README.md).

| Baseline or dataset | Acquisition source and immutable identity | Preparation | Preserved adaptations and availability |
|---|---|---|---|
| FFIChecker, 114 FFI subjects | [Docker Hub digest](ffichecker/image.txt) `a62afa50…`. Integration tree `12614cd5…` | `--rq rq2 --baseline ffichecker --prepare` | Versioned `adapt_project`, per-case `compatibility.patch` files, fixture hashes and archived adapted bytes. Fresh originals and adapted bytes are hashed. Public image reference and historical Git package required. |
| RUSTY, 114 FFI subjects | [Docker Hub digest](rusty/DOCKERHUB_IMAGE.txt) `7f39aca2…`. Registry tar SHA-256 `d47c65ba…`. Integration tree `e71d12f3…` | `--rq rq2 --baseline rusty --prepare`, or pass `--rusty-cache` pointing to the original tar | Uses the archived FFIChecker-derived input copies, compatibility patches and RUSTY lockfile/frontend policy. The public pinned FFIChecker image is the original registry extraction source. If extraction fails checksum verification, request the exact tar and check redistribution permissions. |
| Pincer, 175 subjects | [Docker Hub digest](pincer/DOCKERHUB_IMAGE.txt) `c6427c25…`. Source `1d8e9f28606442cbb8a06f3d936fa1ce32af205b`. [Cargo tar SHA-256](../reference-results/rq2/pincer/CARGO_CACHE_SHA256.txt) `2ad11bd2…`. Integration tree `76f591a9…` | `--rq rq2 --baseline pincer --prepare` | Uses the frozen per-case inputs and resolved locks with historical digests and diagnostic checks. The cache is in the historical Git package. Distribution of dependency snapshots remains subject to their licenses. |
| MiriLLI, 175 subjects | [Docker Hub digest](mirilli/DOCKERHUB_IMAGE.txt) `dba98796…`. [Manifest/config ID](mirilli/DOCKERHUB_MANIFEST.json) `1c3d7a02…`. Original MiriLLI 1.2.0 x86 image archive SHA-256 `8053fe6b518f2d25208516176a7811d3d1e158b5007f5b3cd3c7181ce043adbf`. Integration tree `eb6327ba…` | `--rq rq2 --baseline mirilli --prepare`, or supply the known full cache via `--mirilli-cache` | Historical `run_mirilli_all175_v2.py` applies the audited extern syntax and build-integration changes. [Build plan](../reference-results/rq2/mirilli/BUILD_ADAPTATION_PLAN.json) preserves rationale and both hashes. The original archive holds per-case patches, original/adapted snapshots, exclusions and fixture sensitivity evidence. Public mirror reference. Fresh hydration uses locked registries and original `cargo +mirilli miri setup`. The cache tree has no frozen whole-cache checksum and clean-host bootstrap awaits validation. |
| rCanary, 68 extension-v2 pure Rust subjects (ML) | [Docker Hub digest](rcanary/DOCKERHUB_IMAGE.txt) `14436211…`. [Measured config ID](rcanary/DOCKER_IMAGE_ID.txt) `3f243282…`. [Publication receipts](rcanary/PUBLICATION.json) | Explicitly pull the digest for Linux amd64 and follow the [rCanary guide](../evaluation/README.md#paper-rcanary-comparison) | Published from the measured local image. Uses the sealed offline input bundle and matching CQPL ML observations through the dedicated `rcanary` subcommand. |
| RQ1 benchmark corpus and internal RQ2 cohorts | Publication checkout, 175 subject content hashes and oracle digest in the [RQ1 campaign provenance](../reference-results/rq1/campaign/PROVENANCE.json) | `--rq rq1 --prepare --fetch-cargo` | Original checked-in subjects retained. Use the recorded per-tool cohorts and adaptations above. Native Cargo fetch requires the pinned nightly and reachable locked packages. |
| External RUSTY, 12 cases | [Zenodo DOI 10.5281/zenodo.16677331](https://doi.org/10.5281/zenodo.16677331), `rusty-master.zip`, SHA-256 `4a897837…`. Same RUSTY image and registry as above | `--rq rq2 --baseline rusty-external --prepare --fetch-cargo`, or supply the original via `--rusty-upstream` | Verifies 24 original source files and both historical input manifests. Versioned legacy build templates for RUSTY and per-case CQPL templates preserve the originals. CQPL adds the original C-root harness only to `df-04` and `uaf-02`. Author ZIP public. Frozen paired raw evidence needs separate authorization. |
| External RUSTY paired evidence | Original AE-1 archive, SHA-256 `651750a3…` | Pass `--rusty-paired-archive /absolute/path/to/rusty-external-paired.tar.gz` to frozen reporting | Actual paired diagnostics and coverage. Restricted, required for frozen external reporting only. |
| RQ3 snapshots, nine projects | Exact archived source copies and original commands, SHA-256 `bfdb5315…`. [Per-file hashes and configuration](../evaluation/rq3/inputs.json) | `--rq rq3 --prepare --fetch-cargo --rq3-archive /absolute/path/to/rq3-postfix-and-review-inputs.tar.gz` | Existing snapshots and analysis configurations only. Request the authorized archive. Exact public upstream reconstruction and redistribution clearance remain unresolved. |

Each preparation command is prefixed by `python3 artifact.py`. The Docker
references are already published and do not require a baseline rebuild. The
full manifest digests above are linked from the immutable image files. RUSTY
and Pincer additionally verify the pinned local image IDs, as does MiriLLI
against the recorded image config. The general RQ launcher’s preparation pulls missing digest references and seals
a receipt with the input paths. rCanary uses an explicit pull. Ordinary runs use
local images and offline dependencies. See the [archive access policy](../reference-results/README.md).

MiriLLI preparation exports the container-created cache into a new host-owned
copy. The transfer preserves file data, symlinks and executable bits and adds
owner read access and directory traversal where needed. The original bootstrap
cache remains in scratch. Preflight reads every regular cache entry and checks
directory traversal and internal symlink targets. An inaccessible cache blocks
before measurements. To recover from an older inaccessible cache, prepare a
new one without `--mirilli-cache`, then use the new `prepared.json` arguments.
Inspect `logs/prepare/mirilli-cache-copy.stderr` if the transfer fails.
