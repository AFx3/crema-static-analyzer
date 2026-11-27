# RUSTY external microbenchmark: CQPL evaluation

Complete analysis coverage: 10/12 (83.33%). Successful queries: 50; primary: 40.

Input audit: PASS (62 files; 0 known lockfile-order-only changes). Raw query records not independently verified: 0.

## Per-case comparison

| case_id | coverage | author_annotated_instances | author_categories | CQPL_positive_categories | missed_annotated_categories | unevaluated_annotated_categories | additional_unreviewed_categories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| df-01 | PASS | 3 | DF, UAF, AM | DF, UAF, AM | None | None | None |
| df-02 | PASS | 1 | DF | DF | None | None | None |
| df-03 | PASS | 2 | DF, AM | DF, AM | None | None | None |
| df-04 | C_ROOT_PATH_NOT_ESTABLISHED | 2 | DF, UAF | None | None | DF, UAF | None |
| leak-01 | PASS | 2 | ML | ML | None | None | None |
| leak-02 | PASS | 1 | ML | ML | None | None | None |
| np-01 | PASS | 1 | NPD (out of scope) | None | None | None | None |
| uaf-01 | PASS | 2 | DF, UAF | DF, UAF, AM | None | None | AM |
| uaf-02 | C_ROOT_PATH_NOT_ESTABLISHED | 1 | UAF | None | None | UAF | None |
| ub-01 | PASS | 4 | ML, AM | AM | ML | None | None |
| ub-02 | PASS | 1 | AM | AM | None | None | None |
| ub-03 | PASS | 2 | ML, AM | AM | ML | None | None |

## Recall and end-to-end coverage

| endpoint | property | annotated_positive_pairs | evaluated_positive_pairs | detected_positive_pairs | missed_evaluated_pairs | not_evaluated_pairs | conditional_recall | end_to_end_detection |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| author | ML | 4 | 4 | 2 | 2 | 0 | 50.00% | 50.00% |
| author | DF | 5 | 4 | 4 | 0 | 1 | 100.00% | 80.00% |
| author | UAF | 4 | 2 | 2 | 0 | 2 | 100.00% | 50.00% |
| author | AM | 5 | 5 | 5 | 0 | 0 | 100.00% | 100.00% |
| author | TOTAL | 18 | 15 | 13 | 2 | 3 | 86.67% | 72.22% |
| sensitivity | ML | 2 | 2 | 2 | 0 | 0 | 100.00% | 100.00% |
| sensitivity | DF | 5 | 4 | 4 | 0 | 1 | 100.00% | 80.00% |
| sensitivity | UAF | 4 | 2 | 2 | 0 | 2 | 100.00% | 50.00% |
| sensitivity | AM | 5 | 5 | 5 | 0 | 0 | 100.00% | 100.00% |
| sensitivity | TOTAL | 16 | 13 | 13 | 0 | 3 | 100.00% | 81.25% |

## Full-path DF (diagnostic only)

| case_id | coverage | execution_status | subresult | operational_detection | findings |
| --- | --- | --- | --- | --- | --- |
| df-01 | PASS | OK | unk_true | true | 1 |
| df-02 | PASS | OK | unk_true | true | 1 |
| df-03 | PASS | OK | unk_true | true | 1 |
| df-04 | C_ROOT_PATH_NOT_ESTABLISHED | NOT_EVALUATED |  | NOT_EVALUATED |  |
| leak-01 | PASS | OK | ff | false | 0 |
| leak-02 | PASS | OK | ff | false | 0 |
| np-01 | PASS | OK | ff | false | 0 |
| uaf-01 | PASS | OK | unk_true | true | 1 |
| uaf-02 | C_ROOT_PATH_NOT_ESTABLISHED | NOT_EVALUATED |  | NOT_EVALUATED |  |
| ub-01 | PASS | OK | unk_true | true | 1 |
| ub-02 | PASS | OK | ff | false | 0 |
| ub-03 | PASS | OK | ff | false | 0 |

## Author-reported annotation inventory (not bug-level recall)

| endpoint | property | annotated_instances | instances_in_complete_cases | matched_instances |
| --- | --- | --- | --- | --- |
| author | ML | 6 | 6 | NOT_VERIFIED |
| author | DF | 5 | 4 | NOT_VERIFIED |
| author | UAF | 4 | 2 | NOT_VERIFIED |
| author | AM | 6 | 6 | NOT_VERIFIED |
| author | TOTAL | 21 | 18 | NOT_VERIFIED |
| sensitivity | ML | 3 | 3 | NOT_VERIFIED |
| sensitivity | DF | 5 | 4 | NOT_VERIFIED |
| sensitivity | UAF | 4 | 2 | NOT_VERIFIED |
| sensitivity | AM | 6 | 6 | NOT_VERIFIED |
| sensitivity | TOTAL | 18 | 15 | NOT_VERIFIED |

## Interpretation constraints

- Project-property units only; no bug-instance matching inferred from finding counts.
- RUSTY results are author annotations/reported detections, not an independently replayed RUSTY run.
- Unannotated properties are unknown, not negatives.
- This reporter does not independently verify runtime binary bytes or graph semantics; retain execution provenance and graph audits.
- Sensitivity endpoint is not a replacement for the original annotations.
