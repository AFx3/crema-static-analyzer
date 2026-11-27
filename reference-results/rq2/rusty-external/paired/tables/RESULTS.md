# External RUSTY benchmark — actual replay comparison

| tool | attempted | complete | coverage_pct |
| --- | --- | --- | --- |
| CQPL | 12 | 10 | 83.33 |
| RUSTY | 12 | 12 | 100.00 |

Paired complete projects: 10/12.

## Original author reference

| property | tool | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | paired_unknown_labels | end_to_end_detection |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 2 | N/A | N/A | 2 | N/A | 50.00 | N/A | N/A | 6 | 50.00 |
| ML | RUSTY | 3 | N/A | N/A | 1 | N/A | 75.00 | N/A | N/A | 6 | 75.00 |
| DF | CQPL | 4 | N/A | N/A | 0 | N/A | 100.00 | N/A | N/A | 6 | 80.00 |
| DF | RUSTY | 4 | N/A | N/A | 0 | N/A | 100.00 | N/A | N/A | 6 | 80.00 |
| UAF | CQPL | 2 | N/A | N/A | 0 | N/A | 100.00 | N/A | N/A | 8 | 50.00 |
| UAF | RUSTY | 2 | N/A | N/A | 0 | N/A | 100.00 | N/A | N/A | 8 | 50.00 |
| AM | CQPL | 5 | N/A | N/A | 0 | N/A | 100.00 | N/A | N/A | 5 | 100.00 |
| AM | RUSTY | 4 | N/A | N/A | 1 | N/A | 80.00 | N/A | N/A | 5 | 80.00 |
| Overall | CQPL | 13 | N/A | N/A | 2 | N/A | 86.67 | N/A | N/A | 25 | 72.22 |
| Overall | RUSTY | 13 | N/A | N/A | 2 | N/A | 86.67 | N/A | N/A | 25 | 72.22 |

## All endpoints and end-to-end detection

| endpoint | property | tool | paired_observations | paired_known_positives | paired_known_negatives | paired_unknown_labels | TP | FN | FP | TN | Precision | Recall | Accuracy | F1 | all_annotated_positives | evaluated_positive_complete_cases | detected_positive_complete_cases | conditional_recall_all_complete | end_to_end_detection |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| author_reference | ML | CQPL | 10 | 4 | 0 | 6 | 2 | 2 | N/A | N/A | N/A | 50.00 | N/A | N/A | 4 | 4 | 2 | 50.00 | 50.00 |
| author_reference | ML | RUSTY | 10 | 4 | 0 | 6 | 3 | 1 | N/A | N/A | N/A | 75.00 | N/A | N/A | 4 | 4 | 3 | 75.00 | 75.00 |
| author_reference | DF | CQPL | 10 | 4 | 0 | 6 | 4 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 5 | 4 | 4 | 100.00 | 80.00 |
| author_reference | DF | RUSTY | 10 | 4 | 0 | 6 | 4 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 5 | 5 | 4 | 80.00 | 80.00 |
| author_reference | UAF | CQPL | 10 | 2 | 0 | 8 | 2 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 4 | 2 | 2 | 100.00 | 50.00 |
| author_reference | UAF | RUSTY | 10 | 2 | 0 | 8 | 2 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 4 | 4 | 2 | 50.00 | 50.00 |
| author_reference | AM | CQPL | 10 | 5 | 0 | 5 | 5 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 5 | 5 | 5 | 100.00 | 100.00 |
| author_reference | AM | RUSTY | 10 | 5 | 0 | 5 | 4 | 1 | N/A | N/A | N/A | 80.00 | N/A | N/A | 5 | 5 | 4 | 80.00 | 80.00 |
| author_reference | Overall | CQPL | 40 | 15 | 0 | 25 | 13 | 2 | N/A | N/A | N/A | 86.67 | N/A | N/A | 18 | 15 | 13 | 86.67 | 72.22 |
| author_reference | Overall | RUSTY | 40 | 15 | 0 | 25 | 13 | 2 | N/A | N/A | N/A | 86.67 | N/A | N/A | 18 | 18 | 13 | 72.22 | 72.22 |
| sensitivity_reference | ML | CQPL | 10 | 2 | 0 | 8 | 2 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 2 | 2 | 2 | 100.00 | 100.00 |
| sensitivity_reference | ML | RUSTY | 10 | 2 | 0 | 8 | 2 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 2 | 2 | 2 | 100.00 | 100.00 |
| sensitivity_reference | DF | CQPL | 10 | 4 | 0 | 6 | 4 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 5 | 4 | 4 | 100.00 | 80.00 |
| sensitivity_reference | DF | RUSTY | 10 | 4 | 0 | 6 | 4 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 5 | 5 | 4 | 80.00 | 80.00 |
| sensitivity_reference | UAF | CQPL | 10 | 2 | 0 | 8 | 2 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 4 | 2 | 2 | 100.00 | 50.00 |
| sensitivity_reference | UAF | RUSTY | 10 | 2 | 0 | 8 | 2 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 4 | 4 | 2 | 50.00 | 50.00 |
| sensitivity_reference | AM | CQPL | 10 | 5 | 0 | 5 | 5 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 5 | 5 | 5 | 100.00 | 100.00 |
| sensitivity_reference | AM | RUSTY | 10 | 5 | 0 | 5 | 4 | 1 | N/A | N/A | N/A | 80.00 | N/A | N/A | 5 | 5 | 4 | 80.00 | 80.00 |
| sensitivity_reference | Overall | CQPL | 40 | 13 | 0 | 27 | 13 | 0 | N/A | N/A | N/A | 100.00 | N/A | N/A | 16 | 13 | 13 | 100.00 | 81.25 |
| sensitivity_reference | Overall | RUSTY | 40 | 13 | 0 | 27 | 12 | 1 | N/A | N/A | N/A | 92.31 | N/A | N/A | 16 | 16 | 12 | 75.00 | 75.00 |

## Per-case coverage

| case_id | CQPL_status | RUSTY_status | CQPL_complete | RUSTY_complete | paired |
| --- | --- | --- | --- | --- | --- |
| df-01 | PASS | COMPLETED | yes | yes | yes |
| df-02 | PASS | COMPLETED | yes | yes | yes |
| df-03 | PASS | COMPLETED | yes | yes | yes |
| df-04 | C_ROOT_PATH_NOT_ESTABLISHED | COMPLETED | no | yes | no |
| leak-01 | PASS | COMPLETED | yes | yes | yes |
| leak-02 | PASS | COMPLETED | yes | yes | yes |
| np-01 | PASS | COMPLETED | yes | yes | yes |
| uaf-01 | PASS | COMPLETED | yes | yes | yes |
| uaf-02 | C_ROOT_PATH_NOT_ESTABLISHED | COMPLETED | no | yes | no |
| ub-01 | PASS | COMPLETED | yes | yes | yes |
| ub-02 | PASS | COMPLETED | yes | yes | yes |
| ub-03 | PASS | COMPLETED | yes | yes | yes |

## Interpretation

TP and FN refer to known positive project–property labels, not individual bugs. Only the common complete-project cohort enters the paired confusion matrix. An unresolved RUSTY AM prediction excludes its project from the four-property paired comparison. The end-to-end numerator counts detections from complete projects only, including complete projects not shared by both tools. N/E is unavailable, not a negative prediction. FP, TN, precision, accuracy and F1 are N/A whenever any paired ground-truth label is UNKNOWN. A reviewed oracle is a separate endpoint, not a replacement for the author annotations. RUSTY predictions are from this replay, not transcribed from the paper. DF_FULL is excluded from primary metrics. All ratios are percentages.
