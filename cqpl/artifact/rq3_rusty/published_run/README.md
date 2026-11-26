# RQ3 RUSTY artifact

See [RQ3_REPORT.md](RQ3_REPORT.md) for Markdown tables.

## Verify archived results (no Docker)

```sh
python3 publish_rusty_rq3.py --verify .
sha256sum -c SHA256SUMS
```

The publisher verifies the reference hashes and regenerates the original evaluation in a temporary directory. It independently recomputes every metric and checks archived case evidence when present.

## Re-run on the original experimental host

The frozen `runner.py` is the exact campaign runner. It expects the original `scripts/paths.sh`, CQPL repository, RQ1 references and FFIChecker campaign paths. Source that environment and run `python3 -u runner.py`. The output is a new campaign under `$RUSTY_RQ3/runs`. Publish it with this script, passing its run directory and a new output path. The frozen image ID and Cargo registry archive hash are in `provenance.json`. The cache is not bundled; it can be recovered from the recorded FFIChecker image as in the runner.

For full exports, `docker/` contains the build recipe, patch and official RUSTY archive; `cases/` contains the adapted inputs, IR and logs. Building from the recipe may not reproduce the exact image ID if upstream packages change; use the recorded image for exact replay. A summary-only export omits these materials and is not a complete execution artifact.

No analysis results are changed by publication.
