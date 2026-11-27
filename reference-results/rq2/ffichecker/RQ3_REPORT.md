# RQ3: CREMA/CQPL versus FFIChecker

- Repository commit: `35f791f21658e1648070abeae67083cd0e23f922`
- Campaign: `20261126_080757_300622_all`
- FFIChecker precision filter: `low`
- CQPL double-free query: `DF_NORMAL`
- Paired projects: 114/114
- Paired project-property observations: 342

## 1. Analysis coverage

| Family | Planned | CQPL | FFIChecker | Coverage |
| --- | --- | --- | --- | --- |
| a-code_c_ffi | 15 | 15 | 15 | 100.00% |
| a-code_c_to_rust_alloc | 16 | 16 | 16 | 100.00% |
| a-code_c_ffi_bodyless_gate | 83 | 83 | 83 | 100.00% |
| Total | 114 | 114 | 114 | 100.00% |

| FFIChecker status | Projects |
| --- | --- |
| COMPLETED | 114 |

All 114 projects were successfully analyzed by both tools.

## 2. Diagnostic normalization

| Comparable property | CQPL and oracle | FFIChecker |
| --- | --- | --- |
| ML | ML | Memory Leakage |
| DF | DF | Double Free |
| UAF/AM | UAF OR Allocator Mismatch | Use After Free |

The combined UAF/AM category is positive if either original property is positive. Projects satisfying both properties are counted only once in the combined category.

CQPL predictions follow the original RQ1 operational detection policy. FFIChecker predictions follow its emitted diagnostic categories. The evaluation does not establish finding-level correspondence with individual concrete bugs.

## 3. Ground truth

| Property | Positive | Negative |
| --- | --- | --- |
| ML | 18 | 96 |
| DF | 11 | 103 |
| UAF/AM | 45 | 69 |
| Total | 74 | 268 |

## 4. Overall project-property comparison

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 114 | 18 | 6 | 90 | 0 | 75.00% | 100.00% | 94.74% | 85.71% | 93.75% |
| ML | FFIChecker | 114 | 6 | 47 | 49 | 12 | 11.32% | 33.33% | 48.25% | 16.90% | 51.04% |
| DF | CQPL | 114 | 11 | 5 | 98 | 0 | 68.75% | 100.00% | 95.61% | 81.48% | 95.15% |
| DF | FFIChecker | 114 | 6 | 7 | 96 | 5 | 46.15% | 54.55% | 89.47% | 50.00% | 93.20% |
| UAF/AM | CQPL | 114 | 45 | 0 | 69 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | FFIChecker | 114 | 13 | 0 | 69 | 32 | 100.00% | 28.89% | 71.93% | 44.83% | 100.00% |
| Total | CQPL | 342 | 74 | 11 | 257 | 0 | 87.06% | 100.00% | 96.78% | 93.08% | 95.90% |
| Total | FFIChecker | 342 | 25 | 54 | 214 | 49 | 31.65% | 33.78% | 69.88% | 32.68% | 79.85% |

Total metrics are micro-aggregated: confusion matrices are summed before computing percentages. They are not unweighted averages of per-property scores.

## 5. Comparison by benchmark family

| scope | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| a-code_c_ffi | CQPL | 45 | 25 | 7 | 13 | 0 | 78.12% | 100.00% | 84.44% | 87.72% | 65.00% |
| a-code_c_ffi | FFIChecker | 45 | 25 | 13 | 7 | 0 | 65.79% | 100.00% | 71.11% | 79.37% | 35.00% |
| a-code_c_to_rust_alloc | CQPL | 48 | 12 | 2 | 34 | 0 | 85.71% | 100.00% | 95.83% | 92.31% | 94.44% |
| a-code_c_to_rust_alloc | FFIChecker | 48 | 0 | 1 | 35 | 12 | 0.00% | 0.00% | 72.92% | 0.00% | 97.22% |
| a-code_c_ffi_bodyless_gate | CQPL | 249 | 37 | 2 | 210 | 0 | 94.87% | 100.00% | 99.20% | 97.37% | 99.06% |
| a-code_c_ffi_bodyless_gate | FFIChecker | 249 | 0 | 40 | 172 | 37 | 0.00% | 0.00% | 69.08% | 0.00% | 81.13% |

### a-code_c_ffi

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 15 | 6 | 5 | 4 | 0 | 54.55% | 100.00% | 66.67% | 70.59% | 44.44% |
| ML | FFIChecker | 15 | 6 | 6 | 3 | 0 | 50.00% | 100.00% | 60.00% | 66.67% | 33.33% |
| DF | CQPL | 15 | 6 | 2 | 7 | 0 | 75.00% | 100.00% | 86.67% | 85.71% | 77.78% |
| DF | FFIChecker | 15 | 6 | 7 | 2 | 0 | 46.15% | 100.00% | 53.33% | 63.16% | 22.22% |
| UAF/AM | CQPL | 15 | 13 | 0 | 2 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | FFIChecker | 15 | 13 | 0 | 2 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| Total | CQPL | 45 | 25 | 7 | 13 | 0 | 78.12% | 100.00% | 84.44% | 87.72% | 65.00% |
| Total | FFIChecker | 45 | 25 | 13 | 7 | 0 | 65.79% | 100.00% | 71.11% | 79.37% | 35.00% |

### a-code_c_to_rust_alloc

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 16 | 2 | 0 | 14 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| ML | FFIChecker | 16 | 0 | 1 | 13 | 2 | 0.00% | 0.00% | 81.25% | 0.00% | 92.86% |
| DF | CQPL | 16 | 2 | 2 | 12 | 0 | 50.00% | 100.00% | 87.50% | 66.67% | 85.71% |
| DF | FFIChecker | 16 | 0 | 0 | 14 | 2 | N/A | 0.00% | 87.50% | 0.00% | 100.00% |
| UAF/AM | CQPL | 16 | 8 | 0 | 8 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | FFIChecker | 16 | 0 | 0 | 8 | 8 | N/A | 0.00% | 50.00% | 0.00% | 100.00% |
| Total | CQPL | 48 | 12 | 2 | 34 | 0 | 85.71% | 100.00% | 95.83% | 92.31% | 94.44% |
| Total | FFIChecker | 48 | 0 | 1 | 35 | 12 | 0.00% | 0.00% | 72.92% | 0.00% | 97.22% |

### a-code_c_ffi_bodyless_gate

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 83 | 10 | 1 | 72 | 0 | 90.91% | 100.00% | 98.80% | 95.24% | 98.63% |
| ML | FFIChecker | 83 | 0 | 40 | 33 | 10 | 0.00% | 0.00% | 39.76% | 0.00% | 45.21% |
| DF | CQPL | 83 | 3 | 1 | 79 | 0 | 75.00% | 100.00% | 98.80% | 85.71% | 98.75% |
| DF | FFIChecker | 83 | 0 | 0 | 80 | 3 | N/A | 0.00% | 96.39% | 0.00% | 100.00% |
| UAF/AM | CQPL | 83 | 24 | 0 | 59 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | FFIChecker | 83 | 0 | 0 | 59 | 24 | N/A | 0.00% | 71.08% | 0.00% | 100.00% |
| Total | CQPL | 249 | 37 | 2 | 210 | 0 | 94.87% | 100.00% | 99.20% | 97.37% | 99.06% |
| Total | FFIChecker | 249 | 0 | 40 | 172 | 37 | 0.00% | 0.00% | 69.08% | 0.00% | 81.13% |

## 6. Category-independent project-level comparison

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ANY | CQPL | 114 | 62 | 2 | 50 | 0 | 96.88% | 100.00% | 98.25% | 98.41% | 96.15% |
| ANY | FFIChecker | 114 | 35 | 20 | 32 | 27 | 63.64% | 56.45% | 58.77% | 59.83% | 61.54% |

This secondary evaluation treats any positive diagnosis on a project containing at least one oracle-positive property as a positive project-level prediction, regardless of category.

## 7. Interpretation

CQPL obtained 74 true positives, 11 false positives, and 0 false negatives. FFIChecker obtained 25 true positives, 54 false positives, and 49 false negatives.

CQPL achieved precision 87.06%, recall 100.00%, and F1 93.08%. FFIChecker achieved precision 31.65%, recall 33.78%, and F1 32.68%.

The CQPL-minus-FFIChecker F1 difference is +60.40 percentage points.

- **a-code_c_ffi:** CQPL classified 25 of 25 positive observations correctly; FFIChecker classified 25 of 25 correctly. The corresponding F1 scores are 87.72% and 79.37%.
- **a-code_c_to_rust_alloc:** CQPL classified 12 of 12 positive observations correctly; FFIChecker classified 0 of 12 correctly. The corresponding F1 scores are 92.31% and 0.00%.
- **a-code_c_ffi_bodyless_gate:** CQPL classified 37 of 37 positive observations correctly; FFIChecker classified 0 of 37 correctly. The corresponding F1 scores are 97.37% and 0.00%.

These results characterize empirical classification performance on the evaluated benchmark families. They do not establish formal soundness, nor do they identify the internal cause of every disagreement.

## 8. Diagnostic records and disagreements

| Quantity | Count |
| --- | --- |
| FFIChecker emitted warning records (completed projects) | 68 |
| Disagreeing project-property predictions | 104 |
| CQPL positive / FFIChecker negative | 55 |
| CQPL negative / FFIChecker positive | 49 |

Warning records, positive project-property predictions, and distinct concrete defects are different quantities.

## 9. Reproducibility

- Oracle SHA-256: `6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a`
- RQ1 reference SHA-256: `8b9205d2371b3c7717f444f675491f60ea5e60847541c113df598ec0273cdc7c`
- Runner SHA-256: `f08b4cec056df0853c7857dd2941539ecdcd3d591c306b0fb5bf4887ad6321c2`
- Docker image: `andreafranceschi/rust-ffi-checker@sha256:a62afa50d42741a69c22719e9b4d0b4abd582b68d6837a0809d6f4ae86991e96`

Detailed classifications: `RQ3_CLASSIFICATION.tsv`.

Disagreements: `RQ3_DISAGREEMENTS.tsv`.

Machine-readable metrics: `RQ3_METRICS.csv`.

Experimental provenance: `RQ3_PROVENANCE.json`.

