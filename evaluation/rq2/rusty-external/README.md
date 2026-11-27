# External RUSTY

The 12-case manifest, original annotations, oracle proposal and exact generated Cargo inputs are in this directory. Original benchmark source acquisition uses the archive at DOI `10.5281/zenodo.16677331`, SHA-256 `4a897837d6e0ec61704c715af95568ef4d8f9ef56a25132cebcbe0ed2fa2283b`. The manifest pins all 24 source files. The two lockfile representations and their audit are part of the freeze.

- [Author-reference records](../../../reference-results/rq2/rusty-external/author-reference) contain the CQPL replay and historical tables using the author's reference and the proposed sensitivity endpoint.
- [Actual paired records](../../../reference-results/rq2/rusty-external/paired) contain the separate CQPL and RUSTY executions, completion data and original report. The full [local archive](../../../reference-results/SOURCES.json) includes warnings, raw execution logs and query/model evidence.

The original exact-binary replay is under `cqpl/artifact/rusty_external` at the evidence index's reference commit. For the historical paired command, use the byte-preserved [comparison add-on](comparison) alongside the original replay package in a separate location. The comparison add-on verifies the replay package, cache, original inputs, baseline image and runner. The original supplemental scripts and reports retain their original endpoints and classification policy. The publication table rules are in the [evaluation contract](../../README.md).

The existing author-reference reporter in `scripts/` reads a complete historic campaign directory, including prepared subjects and query/graph records. The compact snapshot by itself provides the derived tables and the input/provenance records.
