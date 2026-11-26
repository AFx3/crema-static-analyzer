# RQ3: Pincer (OOPSLA 2026)

175 projects, DF/UAF separately. All 175 completed. See published_run/RQ3_REPORT.md and RQ3_TABLES.tex.

Original Pincer commit: 1d8e9f28606442cbb8a06f3d936fa1ce32af205b

Paper: https://doi.org/10.1145/3798266

Original source and configuration are unchanged. The experimental image is pinned by its local ID; after registry publication use DOCKERHUB_IMAGE.txt.

Verify: `python3 publish_pincer_rq3.py verify --artifact .`

Replay: `python3 publish_pincer_rq3.py replay --artifact . --output /tmp/pincer-replay --image "$(cat DOCKER_IMAGE_ID.txt)"`

For an external replay, pull the immutable registry reference and supply it with --image. Supply the original dependency cache via --cache if stored separately. The cache checksum is mandatory. Both metadata and analysis run offline on archived locked inputs. CQPL reference predictions are reused.

The comparison is project-property based; diagnostic lines are not distinct defects. DF and UAF are not merged. DP, ML and AM are excluded. FFI results are not evidence of direct C-body analysis.

No independent-host replay or redistribution authorization is implied. Check source and dependency licenses and review logs before publication. Do not add the dependency cache archive to Git without checking size and redistribution rights.

## Experimental results

| Metric | CQPL | Pincer |
|---|---:|---:|
| Projects analyzed | 175 | 175 |
| Analysis coverage (%) | 100.00 | 100.00 |
| True positives | 80 | 51 |
| False positives | 6 | 19 |
| True negatives | 264 | 251 |
| False negatives | 0 | 29 |
| Precision (%) | 93.02 | 72.86 |
| Recall (%) | 100.00 | 63.75 |
| Accuracy (%) | 98.29 | 86.29 |
| F1-score (%) | 96.39 | 68.00 |

Metrics are micro-aggregated over 350 project-property
observations per approach.

DF and UAF are evaluated independently.
All 19 UAF false positives produced by Pincer occur
in projects labeled as DF-positive and UAF-negative.

## Results by benchmark family

| Benchmark family | Projects | CQPL F1 (%) | Pincer F1 (%) |
|---|---:|---:|---:|
| Pure Rust | 61 | 98.77 | 75.79 |
| General FFI | 15 | 92.86 | 26.67 |
| C-to-Rust allocation | 16 | 80.00 | 0.00 |
| External-call benchmarks | 83 | 97.87 | 72.22 |

## Published Docker image

Docker Hub: https://hub.docker.com/r/andreafranceschi/pincer

The immutable image reference is stored in
DOCKERHUB_IMAGE.txt.

The published image ID, analyzer binaries, configuration
checksums, and anonymous manifest accessibility have been
verified.

## External replay

Requirements: Linux/amd64, Docker, Python 3.9 or later,
and a non-root user with Docker access.

From the artifact directory:

```sh
python3 publish_pincer_rq3.py verify --artifact .

docker pull "$(cat DOCKERHUB_IMAGE.txt)"

python3 -u publish_pincer_rq3.py replay \
    --artifact . \
    --image "$(cat DOCKERHUB_IMAGE.txt)" \
    --output /tmp/cqpl-rq3-pincer-replay
```

The output directory must not already exist.

The replay uses the archived benchmark inputs and the
original Cargo dependency cache.

All analysis containers run without network access.
The analysis timeout is 300 seconds per project.

## Replication validation

The original campaign and the offline portable replay
both successfully analyzed all 175 benchmark projects.

All non-timing result fields are identical.
All eight derived evaluation files are byte-identical.

The repeated campaign results are archived under
replication/.

This validation was performed on the same experimental
host. Independent-host reproduction has not been tested.

The procedure reruns Pincer and reuses the frozen CQPL
reference predictions.
