# RQ3: CQPL vs MiriLLI

This artifact contains the frozen results of run `20261126_144517_408008_all175_v2`, the exact V2 runner and automatic operation-based evaluator, original raw logs and per-project input snapshots, and paper tables. It contains no manual diagnostic-review TSV and does not change the original oracle or either analysis algorithm. The reference run attempted all 175 projects; 162 yielded a normal or diagnostic outcome and 13 were unsupported. The automated diagnostic mapping is complete but was developed after inspecting the run and has not been independently semantically validated. See `published_run/evaluation/RQ3_TABLES.md` and `paper/RQ3_MIRILLI.tex`.

## Reference and image

- CQPL source/data commit: `35f791f21658e1648070abeae67083cd0e23f922` (repository AFx3/crema-static-analyzer, branch integration/cqpl8-rq1-final).
- Original MiriLLI artifact: Ian McCormack, Joshua Sunshine, Jonathan Aldrich, *A Study of Undefined Behavior Across Foreign Function Boundaries in Rust Libraries*, ICSE 2025, version 1.2.0, https://doi.org/10.5281/zenodo.14867373 . Upstream: https://github.com/icmccorm/mirilli .
- Official x86 Docker archive `x86-docker-image.tar.gz`: SHA-256 `8053fe6b518f2d25208516176a7811d3d1e158b5007f5b3cd3c7181ce043adbf`; image ID `sha256:1c3d7a024af9ee5cc8daef4a70e297f6e336377087b577bbb1d94eebe2e83ed4`.
- If `metadata/DOCKERHUB_IMAGE.txt` exists, it identifies an optional mirror of this original image. The official archive is the canonical fallback; do not use an unpinned tag or rebuild the analyzer for the reference replication. The image is not stored in Git. For redistribution, verify upstream and third-party license obligations first.
- Runner SHA-256 `4cdc65cd3eec198711fe9ec712e6482fae6bd9b66b02e4c596d2ff8aced49899`; operation evaluator `ca6e594ae12b98fff1d665550e12e3448231ec8678a8627866e7fd884c211b4a`.
- Reference results SHA-256 `5b2a55d50c147894f79b28745ebbf81a7684229ad05bfeae7f35b5cfe5e744dd`; reference automatic diagnostic TSV SHA-256 `ff6a591eb2f7e251f1afb627250e951261aa6f56d1b95eb95f8f99e66a19d1cc`.

## Regenerate tables without Docker

From this directory, use Python 3.9+ (standard library only):

```bash
sha256sum -c SHA256SUMS
export PYTHONDONTWRITEBYTECODE=1
OUT=$(mktemp -d)
python3 scripts/generate_mirilli_rq3_operations.py \
  --run published_run/MIRILLI_FULL175_V2_RAW.tar.gz --out "$OUT"
for f in RQ3_METRICS.csv RQ3_END_TO_END.csv RQ3_CLASSIFICATION.tsv RQ3_AUTOMATIC_DIAGNOSTICS.tsv RQ3_COVERAGE.tsv RQ3_EXCLUSIONS.tsv; do
  cmp "published_run/evaluation/$f" "$OUT/$f"
done
cat "$OUT/RQ3_TABLES.md"
```

This regenerates the analysis of archived outputs, not the execution of the interpreter. The evaluator checks the pinned runner, oracle and CQPL-reference hashes, input snapshots and compatibility edits, bitcode archives and per-project result records. It uses no manual review labels. The raw-output-only evaluator is supplied as a supplementary sensitivity analysis and does not give separate definitive DF/UAF results.

## Fresh-machine execution replication

Requirements: Linux x86-64, Docker, Python 3.9+, Git, sufficient disk for the original image (approximately 13 GiB installed), the Cargo cache, and temporary build work. The runner requires an actual mounted workspace filesystem and enforces 3 GiB free on root, 5 GiB free on the workspace and 2 GiB free on the results filesystem. Use a normal Docker-enabled user. Keep the frozen benchmark paths unchanged. Do not mount Docker socket, host credentials or unrelated home directories in the analysis containers.

1. Clone the repository and check out the publication branch containing this directory, retaining the frozen commit in Git history. Set `ROOT` to the repository root, `ART="$ROOT/cqpl/artifact/rq3_mirilli"`, `BASE` to a new absolute results directory outside the repository, and `WORKSPACE` to an existing mounted filesystem with sufficient free space (e.g. `/mnt/dara` on the reference workstation). Do not use a shallow clone that omits the frozen commit.
2. Load the exact original image after verifying the official archive SHA-256, or pull the digest in `metadata/DOCKERHUB_IMAGE.txt` if published. Confirm that `docker image inspect sha256:1c3d7a024af9ee5cc8daef4a70e297f6e336377087b577bbb1d94eebe2e83ed4` succeeds. The archive is downloadable from the exact DOI above.
3. Prepare the cache from the original image and locked public dependencies. This step may use the network for missing Cargo dependencies only. No benchmark binary is run during this step. The fresh-cache helper has been syntax-checked, but its Docker execution must be verified by the replicator.

```bash
export PYTHONDONTWRITEBYTECODE=1
python3 "$ART/scripts/bootstrap_mirilli_cache.py" \
  --root "$ROOT" --base "$BASE" --workspace "$WORKSPACE"
```

Alternatively, on the reference workstation only, reuse the verified cache by placing the original `SMOKE_V2_WORKSPACE.txt` and `DOCKER_IMAGE_ID.txt` into the new base's `metadata` directory. The cache's parent must equal `WORKSPACE`.

4. Execute the full cohort with networking disabled, with the original runner and configuration:

```bash
python3 -u "$ART/scripts/run_mirilli_all175_v2.py" \
  --root "$ROOT" --base "$BASE" --workspace "$WORKSPACE" \
  --rq1 "$ART/published_run/RQ1_REFERENCE.tsv" --offline-only
RUN=$(cat "$BASE/metadata/LATEST_FULL_V2_RUN.txt")
python3 "$ART/scripts/verify_mirilli_operations_replay.py" \
  --reference "$ART/published_run/MIRILLI_FULL175_V2_RAW.tar.gz" \
  --replay "$RUN" --out "$BASE/replay_comparison"
```

The original and replay evaluations must agree on every stable result field (wall time excluded), original/adapted input inventories, primary diagnostic headers, operation evidence, unsupported-operation headers and the five derived classification/metric/coverage/exclusion CSV/TSV files. Bitcode hashes are verified within each run; cross-run bitcode hash differences and complete raw result byte equality are reported as informational. Full logs and timing are not claimed byte-identical. If a comparison fails, inspect the differences instead of editing the reference or adjusting the analysis rules. A passing verifier on a fresh execution demonstrates replay at the specified comparison granularity, not independent semantic validation. The verifier alone cannot prove that the supplied second artifact came from a real fresh execution.

The reference machine's reproduction status is evidenced only by `replication/REPLAY_VALIDATION.json` and the accompanying new run archive, if present. A separate-machine reproduction remains unverified unless separately documented. The cache itself is not included; fresh setup requires the original image and locked public crates. No DockerHub mirror is claimed unless its digest is recorded and verified.

## Methodological limits

The unit is binary project-property presence, not individual defect localization. One default-input binary invocation per project; first-error termination and path coverage limit what MiriLLI can observe. The four existing external fixtures are compiled for dynamic interpretation; a sensitivity analysis excludes those cases. Bitcode inventory checks verify preservation, not universal consumption of every function body. ML/DF/UAF/AM are separate properties; other UB is not silently mapped into them. Unsupported executions are excluded symmetrically from paired comparisons and retained in end-to-end oracle denominators. Precision of 100% is relative to the adopted oracle and operation mapping, not a proof of universal soundness.
