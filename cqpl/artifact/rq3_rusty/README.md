# RQ3: Comparison with RUSTY

This artifact accompanies the comparative evaluation of CQPL
against RUSTY (IEEE TrustCom 2025).

## Experimental scope

The experiment targets the 114 Rust/C FFI projects of the
175-project CQPL benchmark dataset.

CQPL successfully analyzes all 114 projects.
RUSTY successfully analyzes 107 projects and terminates
with a segmentation fault on the remaining seven.

Detection metrics are computed on the common subset of
107 successfully analyzed projects. Analysis failures
are reported separately and are not treated as negative
predictions.

The fine-grained comparison considers four memory properties:

- Memory Leak (ML)
- Double Free (DF)
- Use-After-Free (UAF)
- Allocator Mismatch (AM)

## Results

| Metric | CQPL | RUSTY |
|---|---:|---:|
| Applicable projects | 114 | 114 |
| Successfully analyzed projects | 114 | 107 |
| Analysis coverage (%) | 100.00 | 93.86 |
| True positives | 63 | 29 |
| False positives | 8 | 71 |
| True negatives | 357 | 294 |
| False negatives | 0 | 34 |
| Precision (%) | 88.73 | 29.00 |
| Recall (%) | 100.00 | 46.03 |
| Accuracy (%) | 98.13 | 75.47 |
| F1-score (%) | 94.03 | 35.58 |
| End-to-end detection (%) | 100.00 | 35.80 |

Classification metrics refer to 428 project-property
observations per approach on the common subset.

Analysis coverage and end-to-end detection refer to the
entire applicable benchmark of 114 projects.

### Results by benchmark family

| Benchmark family | Common projects | CQPL F1 (%) | RUSTY F1 (%) |
|---|---:|---:|---:|
| General FFI | 8/15 | 87.50 | 88.89 |
| C-to-Rust allocation | 16/16 | 92.31 | 50.00 |
| External-call benchmarks | 83/83 | 97.37 | 17.31 |

All F1-scores are micro-aggregated across the evaluated
properties.

Complete results are available in:

- [Evaluation report](published_run/RQ3_REPORT.md)
- [Metrics](published_run/RQ3_METRICS.csv)
- [Classification](published_run/RQ3_CLASSIFICATION.tsv)
- [Coverage](published_run/RQ3_COVERAGE.tsv)
- [Property coverage](published_run/RQ3_PROPERTY_COVERAGE.tsv)
- [Analysis failures](published_run/RQ3_EXCLUSIONS.tsv)
- [Disagreements](published_run/RQ3_DISAGREEMENTS.tsv)
- [End-to-end detection](published_run/RQ3_END_TO_END.csv)
- [Provenance](published_run/RQ3_PROVENANCE.json)

## RUSTY reference artifact

Mingliang Liu and Baojian Hua.
RUSTY: Effectively Detecting Multilingual Rust Memory Bugs
with Interprocedural Static Analysis.
IEEE TrustCom 2025.

Paper:
https://csslab-ustc.github.io/publications/2025/rust-multi.pdf

Original artifact:
https://doi.org/10.5281/zenodo.16677331

The original analyzer is used with a documented compilation
compatibility patch in Domain.cpp. Its detection rules and
transfer functions have not been extended or modified.

The Dockerfile, original artifact archive, and compatibility
patch are preserved under published_run/docker/.

## Docker environment

Docker Hub:
https://hub.docker.com/r/andreafranceschi/rusty

Tag:
andreafranceschi/rusty:trustcom2025

The immutable registry reference is stored in
DOCKERHUB_IMAGE.txt.

The published image has been checked against the exact
image ID used in the experimental campaigns.

## Requirements

- Linux/amd64
- Docker
- Python 3.9 or later
- A non-root user with Docker access
- Access to the pinned Docker Hub images
- Sufficient disk space for intermediate LLVM IR and logs

## Verify archived results without Docker

From this directory:

```sh
python3 published_run/publish_rusty_rq3.py \
    --verify published_run

(cd published_run && sha256sum -c SHA256SUMS)
```

The verifier checks archived files and reference hashes,
regenerates the classification tables, and independently
recomputes the evaluation metrics.

## Verify the repeated experiment

```sh
python3 replay_rusty_rq3.py \
    --artifact published_run \
    --compare replication
```

The original and repeated campaigns produce identical
non-timing results, classification records, and metrics.

## Reproduce the RUSTY experiment

```sh
docker pull "$(cat DOCKERHUB_IMAGE.txt)"

python3 -u replay_rusty_rq3.py \
    --artifact published_run \
    --image "$(cat DOCKERHUB_IMAGE.txt)" \
    --output /tmp/cqpl-rq3-rusty-replay
```

The output directory must not already exist.

The launcher:

1. Verifies the archived experimental inputs.
2. Verifies the exact Docker image ID.
3. Reconstructs and verifies the Cargo dependency cache.
4. Executes the frozen RUSTY runner on all 114 projects.
5. Regenerates the evaluation tables.
6. Compares the results against the published campaign.

Containers execute with networking disabled.
The analysis timeout is 300 seconds per project.

CQPL and FFIChecker predictions are reused from the
archived reference campaigns. This procedure reruns RUSTY.

If reconstruction of the dependency cache does not
produce the expected SHA-256, the original registry
archive must be supplied using --cache.

## Reproducibility limitations

The experiment evaluates binary project-property
predictions rather than individual concrete defects.

Analysis failures are preserved as unavailable
predictions.

Verification of classification arithmetic and diagnostic
normalization does not constitute independent semantic
validation of every emitted diagnostic.

The Dockerfile is provided for transparency.
Rebuilding with different upstream dependencies may
produce a different image. Exact replication uses the
published registry digest.

## Portable replay validation

The experiment was executed three times: the original
campaign, a repeated campaign, and a portable replay using
the archived inputs and the published Docker image.

All three executions on the experimental host produced
identical project-property predictions, diagnostic counts,
analysis failures, confusion matrices, and detection metrics.

All 114 projects were attempted in each execution.
The same seven projects consistently triggered analysis
failures, while the remaining 107 completed successfully.

The six derived evaluation files are byte-identical
across the three executions.

To verify the archived portable replay:

```sh
python3 replay_rusty_rq3.py \
    --artifact published_run \
    --compare replication/portable
```

Execution times are excluded from the equality check.
