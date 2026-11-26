# RQ3 - Comparison with FFIChecker

## Requirements

- Python 3
- Bash
- Git
- Docker with Linux AMD64 container support

## Reproduce the evaluation

From the repository root:

    bash cqpl/artifact/rq3/run.sh

The script executes FFIChecker on all 114 Rust/C FFI
benchmarks and compares its predictions against the
benchmark oracle and the validated RQ1 classification
artifact.

The Docker image is pinned by digest.

## Diagnostic normalization

The comparison uses three common property categories:

- Memory Leakage (ML)
- Double Free (DF)
- Use-After-Free or Allocator Mismatch (UAF/AM)

CQPL uses the operational detection policy from RQ1,
including DF_NORMAL for Double Free.

All metrics are computed over project-property observations.
Micro-aggregated metrics are computed from summed confusion
matrices.

## Output

Each execution creates a new directory under runs/.

The evaluation automatically prints and saves:

- RQ3_REPORT.md
- RQ3_CLASSIFICATION.tsv
- RQ3_METRICS.csv
- RQ3_DISAGREEMENTS.tsv
- RQ3_EXCLUSIONS.tsv
- RQ3_PROVENANCE.json

Per-benchmark execution logs and compatibility adaptations
are preserved.

## Published results

The published_run/ directory contains the validated
experimental campaign used for RQ3.

The original RQ1 classification reference is available
under reference/.

The RQ1 results may also be regenerated using the RQ1
artifact procedure and supplied through the
RQ1_CLASSIFICATION environment variable.

## Compatibility adaptations

The baseline uses an older Rust nightly and LLVM 13.
The runner adapts temporary benchmark copies to this
toolchain, without modifying the original dataset.

The adaptations include Rust API and syntax compatibility,
Cargo lockfile compatibility, build dependency pinning,
and C compilation and linking configuration.

External library bodies are kept opaque in the designated
bodyless cases.

## Reference results

Both tools completed all 114 projects.

Across 342 project-property observations:

| Tool | TP | FP | TN | FN | F1 |
| --- | ---: | ---: | ---: | ---: | ---: |
| CREMA/CQPL | 74 | 11 | 257 | 0 | 93.08% |
| FFIChecker | 25 | 54 | 214 | 49 | 32.68% |


