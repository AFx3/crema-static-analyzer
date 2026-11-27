# RUSTY external microbenchmark: frozen replay and reporting

This package contains the author-annotation reference, audited generated Cargo build inputs (including both original and canonical lockfiles), the adapted replay runner, its launcher, and the unchanged reporting script. It does not redistribute the upstream source files or the original archive. The runner is restricted to the twelve cases in the hash-pinned upstream RUSTY release. It extracts just the original `rs.rs` and `c.c` for each case into a fresh output directory and verifies their hashes before analysis.

## Replay prerequisites

- A clean Git worktree containing implementation commit `3de28fe204837dabdfbf16e2f3b768b213a977b5` and its historical ancestors. Later commits may contain artifact changes only, subject to the protected-input checks.
- A validated release directory containing `bootstrap/PROVENANCE.json`, `bootstrap/tmp`, and the two exact pinned binaries in `bootstrap/targets`. The bootstrap must refer to the current worktree. The repository's CREMA/CQPL executable aliases must resolve to these binaries. See the existing official bootstrap procedure.
- The original SVF driver and `/usr/bin/clang-14`, with the exact pinned hashes. The rebuilt SVF driver is not used.
- Installed Rust nightly `2024-11-21`, cached locked Cargo dependencies, Python 3 and GNU coreutils. No network downloads are performed by the runner.
- The original RUSTY ZIP from the DOI below; the archive must match the pinned SHA-256. A fresh output directory outside the repository is required.
- Exclusive use of the worktree: do not run concurrently with RQ1, real-world evaluation, or other CREMA/SVF runs.

From the artifact directory:

```sh
sha256sum -c SHA256SUMS
bash scripts/run_rusty_external.sh /path/to/repository /path/to/release /path/to/rusty-master.zip /path/to/new-preflight --preflight
bash scripts/run_rusty_external.sh /path/to/repository /path/to/release /path/to/rusty-master.zip /path/to/new-run
```

Preflight verifies the release and prepares the inputs, but does not invoke the analyzer or compiler on the subjects. The full command repeats preparation and invokes the frozen runner, then generates the CSV/Markdown report and `REPORT_SHA256SUMS` if the analysis gate succeeds. The existing runner's five-query protocol, graph audits, evidence-qualified detection policy and C-root diagnostic-only probe are unchanged. The run is sequential; neither vulnerable subject executable nor a baseline tool is executed. No RUSTY author detection is independently rerun. The launcher fails if an input changes or if the expected ten Rust-root completions, two C-root probes and fifty successful query rows are not established. It does not require any particular detection count.

The original launcher embedded the same Python source as the separately recovered runner. Both original SHA-256 values are retained in `metadata/HISTORICAL_RUNNER_SHA256SUMS`; `metadata/RUNNER_ADAPTATION.patch` records the Python adaptation. The previous pilot workspace is no longer required. The exact runtime binary hashes remain a prerequisite; this is a portable input/replay interface for the frozen release, not a standalone distribution of CREMA or its toolchain.

## Reference

- Original artifact: https://doi.org/10.5281/zenodo.16677331
- Archive SHA-256: `4a897837d6e0ec61704c715af95568ef4d8f9ef56a25132cebcbe0ed2fa2283b`
- Paper: https://doi.org/10.1109/Trustcom66490.2025.00091
- Implementation commit: `3de28fe204837dabdfbf16e2f3b768b213a977b5`
- Original experiment protocol commit: `35f791f21658e1648070abeae67083cd0e23f922`
- Toolchain: `nightly-2024-11-21`

The manifest documents the 12 author cases and the SHA-256 of their 24 original sources. Original annotations are preserved; unannotated property cells are UNKNOWN. The primary author-reference endpoint comprises 18 positive project-property pairs (21 in-scope annotations). The proposed sensitivity endpoint comprises 16 pairs (18 annotations), excluding disputed leak annotations without recoding them as negatives. Null-pointer dereference is outside the four-property scope. DF_FULL is diagnostic only.

## Lockfile audit

The 12 original lockfiles in `build_inputs/*/Cargo.lock.original` were extracted from the archived pre-fix workspace. The canonical `Cargo.lock` files contain exactly the same package blocks, sorted by name. Their SHA-256 hashes match the observed post-execution hashes for all 12 cases. The original hashes and the reconstructed canonical hashes are recorded in `metadata/LOCKFILE_ORDER_AUDIT.json`. The generated Cargo manifests and build scripts are from the previously audited infrastructure; no author source is included. For C-root cases the existing runner generates a separate harness and adjusts its copied manifest. The replay uses the canonical lockfiles from the outset and checks all 62 prepared inputs for byte equality at the end.

## Reporting a completed campaign

Run with Python 3 (standard library only):

```sh
python3 scripts/report_rusty_external.py --campaign /absolute/path/to/run --out /absolute/path/to/new/report
```

The campaign must retain `COVERAGE.tsv`, `ALL_FIVE_QUERY_RESULTS.tsv`, `PRIMARY_RESULTS.tsv`, `INPUT_SHA256SUMS.json`, `PROVENANCE.json`, and the copied `subjects/` directories. Retain raw query JSON and graph audits as well. The reporter verifies the input inventory against the independent source hashes and generated build references, including the two known lockfile byte representations. It recomputes the original operational detection policy and cross-checks raw result/explanation JSON where available. Missing raw records are flagged in provenance, not silently accepted as verified. The runner's actual binary integrity and graph semantics must be checked separately. Do not equate reporting success with execution success.

Outputs: `RESULTS.md`, `PER_CASE.csv`, `PROJECT_PROPERTY_RESULTS.csv`, `RECALL_BY_PROPERTY.csv`, `AUTHOR_ANNOTATION_COUNTS.csv`, `ADDITIONAL_DIAGNOSTICS.csv`, `DF_FULL_DIAGNOSTICS.csv`, `INPUT_INTEGRITY.csv`, `REPORT_PROVENANCE.json`.

No benchmark or analyzer is executed by the reporter. No bug-level recall is inferred from finding counts. No precision, F1, accuracy, FP, or TN is computed from unknown negative labels. Results from the author paper are not an independent rerun of RUSTY. The author-reference and sensitivity endpoints must remain separately reported. The report does not certify source-level equivalence or C-root reachability; rely on retained coverage audits.

## Validation

The original Bash and Python uploads matched their supplied checksums and contained identical Python source. The adapted Bash and Python were syntax-checked. AST comparison found eight execution, graph, query and persistence functions unchanged: `produce`, `query`, `reachable`, `verify_sources`, `execute`, `restore`, `persist`, and `write_tsv`. An isolated preparation test using archived source bytes confirmed all 24 source hashes, twelve subjects and 62 manifest entries; it did not run CREMA, CQPL, Cargo or the vulnerable subjects. All twelve original/canonical lockfile package-block multisets were verified equal. The unchanged reporter has already been exercised on the actual previous campaign on the experiment workstation, producing the expected project-property counts. The adapted launcher itself has not yet been executed against the real frozen release; run preflight and the full replay on the experiment workstation before publication.

Do not redistribute the upstream original source files (or evidence containing excerpts) until the redistribution terms are established. Preserve the DOI and archive checksum regardless of whether a copy is eventually published. The evidence ZIP excludes target trees and includes generated build inputs and analysis evidence; review redistribution terms before uploading that evidence publicly.
