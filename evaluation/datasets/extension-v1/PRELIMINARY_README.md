# CQPL dataset extension — preliminary source audit

**Not frozen. Not an execution-ready oracle.** No analyzer or benchmark was executed; original repository and evidence are untouched.

## Files
- `CANDIDATE_MANIFEST.tsv`: 31 candidate records (12 RUSTY, 15 FFIChecker, 4 MiriLLI variants). Blank property fields mean unresolved or not adjudicated, never zero. Proposed labels are not VERIFIED.
- `SOURCE_FILES_SHA256.tsv`: exact per-member hashes. `source_sha256` in the candidate manifest is SHA-256 of UTF-8 lines `file_sha256 + two spaces + relative_path + LF`, sorted by relative path, including every non-directory member of the case directory. For MiriLLI the shared project digest is paired with an explicit variant selector. Archive hashes are also retained.
- `ORACLE_EXTENSION_DRAFT.csv`: only the 20 proposed complete candidate rows, using the original CSV schema. Target IDs and family assignments are proposals; directories have not been created.
- `ORACLE_195_PREVIEW_NOT_FROZEN.csv`: original 175 rows preserved byte-for-byte, followed by 20 proposed rows. Do not feed this preview to an evaluator or replace the frozen oracle with it.
- `AUDIT_SUMMARY.json`: computed counts, source paths, archive hashes and limitations.

## Review conventions
The four primary properties remain ML, DF_NORMAL, UAF, AM. DF_FULL remains diagnostic; the existing query evaluates the full transition relation while the primary assessment is normal-execution scoped. A positive property is counted once per project even if the oracle count exceeds one. A deallocation-family contract violation is AM under the existing oracle, not a claim about whether the concrete allocators happen to share an implementation. ML is not inferred solely from AM. Repeated deallocation and post-release access are separately annotated under the historical abstract event convention, not a claim of deterministic behavior after UB. No labels are inferred from tool predictions. The earlier RUSTY coverage receipt is used only for technical eligibility.

Family proposal for additions: Rust-only -> Pure Rust; calls to external functions without supplied relevant C bodies -> External-call; supplied C allocation transferred to Rust -> C-to-Rust allocation; remaining represented Rust/C interaction -> General FFI. This proposed precedence leaves the historical 175 categories unchanged. C-root cases retain their structural family but entry-point support is tracked independently.

## Outstanding decisions
1. Approve the proposed full oracle counts and family mapping. User has explicitly approved ML=0 for RUSTY ub-01 and ub-03, NPD/demo exclusions, preservation of 175, exact-duplicate policy, technical exclusions without changing behavior, and suspension of unresolved ground truth. The remaining labels and family precedence are proposed, not frozen.
2. `mix-box-free`: outer AM identified, remaining counts unresolved due to uninitialized nested Box. Suspend, do not impute zeros.
3. `rust-uaf-df`: UAF is explicit; repeated release on normal return requires assertion success after stale read. DF_FULL candidate positive; DF_NORMAL unresolved. Suspend until primary scope convention adjudicated.
4. `rust-in-c-uaf`: provisional DF/AM, not UAF; C entry support untested. Keep outside preview; no semantic rewrite.
5. Actual FFIChecker duplicate verified: application/build sources identical; package-name-normalized Cargo.toml and Cargo.lock identical. Keep c-in-rust-doublefree. Distinct implementations with equivalent oracle are retained. The source-content multiset comparison against the 175 old targets found no exact match for the 20 candidates; it does not prove semantic independence.
6. RUSTY Table II source-to-row metadata is inherited from the earlier draft (rows 4 and 8 remain ambiguous), cross-checked against the supplied draft manifest, not independently re-adjudicated against the paper. Retain both source IDs, not an invented row mapping.
7. Verify source revision/licensing and technical eligibility before integration. No selected result can be used to change oracle labels; failed analyses remain coverage failures, not negatives. Preserve historical evaluation and distinguish old frozen protocol from extended protocol. RUSTY external cases have informed earlier development, so do not claim independent held-out validation.

## Preview counts
195 projects, 780 primary observations, 175 positives and 605 negatives. Pure Rust 61, General FFI 30, C-to-Rust allocation 19, External calls 85. These are planning counts only. FFIChecker/RUSTY have a prospective FFI cohort of 134 before baseline-specific eligibility; Pincer and MiriLLI prospective 195, with different shared-property mappings. Pairwise denominators must be recomputed after the technical gate, not inferred from these counts.

## Verification and limitations
The original uploaded ZIPs, case file inventories, SHA256 hashes, duplicate build metadata, original CSV byte prefix, and historical RUSTY coverage receipt were rechecked. The exact application comparison uses multisets of raw Rust/C/C++/header file hashes excluding build.rs; it is not semantic equivalence. RUSTY PASS means historical coverage only, not a new experiment. FFIChecker compatibility remains unknown. The FFIChecker root LICENSE is MIT; RUSTY root license was not found in the supplied archive (SVF license is not evidence of permission for RUSTY tests). Establish provenance/licensing before redistribution. No source code is republished in this bundle.

For figure 3/4, the labels refer to the intended bug/fix CLI variants; these excluded demo pairs do not certify every possible program execution. For AM, the existing oracle uses provenance/contract mismatch, not a verified concrete allocator implementation mismatch. For DF, counting repeated releases after earlier UB is an abstract event convention. For rust-uaf-df, asserting on stale memory makes normal-return DF uncertain; do not resolve using CQPL output.
