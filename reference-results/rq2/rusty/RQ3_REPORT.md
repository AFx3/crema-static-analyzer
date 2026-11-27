# RQ3: CQPL versus RUSTY and FFIChecker

- Campaign: `20261126_104841_660505_all114_v2`
- Repository commit: `b1662e565507aab296ccb3aab2c80b28a802a4ee`
- Reference commit: `35f791f21658e1648070abeae67083cd0e23f922`
- CQPL double-free query: `DF_NORMAL`. FFIChecker precision filter: `low` (reference campaign).
- Scope: 114 Rust/C FFI projects out of 175; 61 pure-Rust projects are outside the baselines' intended scope.
- Archived per-case evidence: yes.

## 1. Analysis coverage

| Family | Planned | CQPL completed | FFIChecker completed | RUSTY completed | RUSTY coverage | Fine paired | Harmonized paired |
| --- | --- | --- | --- | --- | --- | --- | --- |
| a-code_c_ffi | 15 | 15 | 15 | 8 | 53.33% | 8 | 8 |
| a-code_c_to_rust_alloc | 16 | 16 | 16 | 16 | 100.00% | 16 | 16 |
| a-code_c_ffi_bodyless_gate | 83 | 83 | 83 | 83 | 100.00% | 83 | 83 |
| ALL | 114 | 114 | 114 | 107 | 93.86% | 107 | 107 |

| RUSTY status | Projects |
| --- | --- |
| ANALYSIS_FAILURE | 7 |
| COMPLETED | 107 |

Failures and unknown predictions are not counted as TN or FN. Paired metrics use a common complete-project subset for each comparison.

| Excluded project | Mode | Status | Exit code | Reason |
| --- | --- | --- | --- | --- |
| a-code_c_ffi/branch_df_mem_leak_ffi | fine | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/cstr_cargo_df_ffi | fine | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/cstr_expect_uaf_and_ub_ffi | fine | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/cstringcargo_df_ffi | fine | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/for_df_ffi | fine | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/for_memory_leak_ffi | fine | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/vuln_only_mem_leak_but_df_branch_overapprox_FFI | fine | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/branch_df_mem_leak_ffi | harmonized | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/cstr_cargo_df_ffi | harmonized | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/cstr_expect_uaf_and_ub_ffi | harmonized | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/cstringcargo_df_ffi | harmonized | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/for_df_ffi | harmonized | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/for_memory_leak_ffi | harmonized | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |
| a-code_c_ffi/vuln_only_mem_leak_but_df_branch_overapprox_FFI | harmonized | ANALYSIS_FAILURE | 139 | ANALYSIS_FAILURE |

## 2. Diagnostic normalization

| Property | CQPL / oracle | RUSTY | FFIChecker (harmonized) |
| --- | --- | --- | --- |
| ML | ML | Memory Leak | Memory Leakage |
| DF | DF | Double Free | Double Free |
| UAF | UAF | Use-After-Free | — |
| AM | Allocator Mismatch | Allocator-related Undefined Behavior | — |
| UAF/AM | UAF OR AM | UAF OR AM | Use After Free |

A positive project-property prediction denotes at least one emitted violation of that property. The combined category counts each project at most once. CQPL uses RQ1 operational detection. NPD and other UB are outside the four-property comparison.

AM normalization: explicit cross-language UB, empty-message UB with source location, or raw function whose body calls Rust deallocator but no FFI seed; unresolved UB kept unknown. This is an external parsing policy, not a modification of RUSTY. Raw diagnostic records are not individual concrete bugs.

## 3. Ground truth and property coverage

| Mode | Property | Planned | Paired | Oracle positives | Paired positives | Paired negatives | Detected positives (known) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| fine | AM | 114 | 107 | 23 | 17 | 90 | 12 |
| fine | DF | 114 | 107 | 11 | 7 | 100 | 4 |
| fine | ML | 114 | 107 | 18 | 15 | 92 | 7 |
| fine | UAF | 114 | 107 | 29 | 24 | 83 | 6 |
| harmonized | DF | 114 | 107 | 11 | 7 | 100 | 4 |
| harmonized | ML | 114 | 107 | 18 | 15 | 92 | 7 |
| harmonized | UAF/AM | 114 | 107 | 45 | 39 | 68 | 17 |

## 4. Overall project-property comparison

### Fine comparison

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 107 | 15 | 4 | 88 | 0 | 78.95% | 100.00% | 96.26% | 88.24% | 95.65% |
| ML | RUSTY | 107 | 7 | 50 | 42 | 8 | 12.28% | 46.67% | 45.79% | 19.44% | 45.65% |
| DF | CQPL | 107 | 7 | 4 | 96 | 0 | 63.64% | 100.00% | 96.26% | 77.78% | 96.00% |
| DF | RUSTY | 107 | 4 | 21 | 79 | 3 | 16.00% | 57.14% | 77.57% | 25.00% | 79.00% |
| UAF | CQPL | 107 | 24 | 0 | 83 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF | RUSTY | 107 | 6 | 0 | 83 | 18 | 100.00% | 25.00% | 83.18% | 40.00% | 100.00% |
| AM | CQPL | 107 | 17 | 0 | 90 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| AM | RUSTY | 107 | 12 | 0 | 90 | 5 | 100.00% | 70.59% | 95.33% | 82.76% | 100.00% |
| Total | CQPL | 428 | 63 | 8 | 357 | 0 | 88.73% | 100.00% | 98.13% | 94.03% | 97.81% |
| Total | RUSTY | 428 | 29 | 71 | 294 | 34 | 29.00% | 46.03% | 75.47% | 35.58% | 80.55% |

### Harmonized comparison

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 107 | 15 | 4 | 88 | 0 | 78.95% | 100.00% | 96.26% | 88.24% | 95.65% |
| ML | FFIChecker | 107 | 3 | 45 | 47 | 12 | 6.25% | 20.00% | 46.73% | 9.52% | 51.09% |
| ML | RUSTY | 107 | 7 | 50 | 42 | 8 | 12.28% | 46.67% | 45.79% | 19.44% | 45.65% |
| DF | CQPL | 107 | 7 | 4 | 96 | 0 | 63.64% | 100.00% | 96.26% | 77.78% | 96.00% |
| DF | FFIChecker | 107 | 2 | 5 | 95 | 5 | 28.57% | 28.57% | 90.65% | 28.57% | 95.00% |
| DF | RUSTY | 107 | 4 | 21 | 79 | 3 | 16.00% | 57.14% | 77.57% | 25.00% | 79.00% |
| UAF/AM | CQPL | 107 | 39 | 0 | 68 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | FFIChecker | 107 | 7 | 0 | 68 | 32 | 100.00% | 17.95% | 70.09% | 30.43% | 100.00% |
| UAF/AM | RUSTY | 107 | 17 | 0 | 68 | 22 | 100.00% | 43.59% | 79.44% | 60.71% | 100.00% |
| Total | CQPL | 321 | 61 | 8 | 252 | 0 | 88.41% | 100.00% | 97.51% | 93.85% | 96.92% |
| Total | FFIChecker | 321 | 12 | 50 | 210 | 49 | 19.35% | 19.67% | 69.16% | 19.51% | 80.77% |
| Total | RUSTY | 321 | 28 | 71 | 189 | 33 | 28.28% | 45.90% | 67.60% | 35.00% | 72.69% |

Total metrics are micro-aggregated (sum confusion matrices before computing rates).

## 5. Comparison by benchmark family

### Fine totals by family

| scope | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| a-code_c_ffi | CQPL | 32 | 14 | 4 | 14 | 0 | 77.78% | 100.00% | 87.50% | 87.50% | 77.78% |
| a-code_c_ffi | RUSTY | 32 | 12 | 1 | 17 | 2 | 92.31% | 85.71% | 90.62% | 88.89% | 94.44% |
| a-code_c_to_rust_alloc | CQPL | 64 | 12 | 2 | 50 | 0 | 85.71% | 100.00% | 96.88% | 92.31% | 96.15% |
| a-code_c_to_rust_alloc | RUSTY | 64 | 8 | 12 | 40 | 4 | 40.00% | 66.67% | 75.00% | 50.00% | 76.92% |
| a-code_c_ffi_bodyless_gate | CQPL | 332 | 37 | 2 | 293 | 0 | 94.87% | 100.00% | 99.40% | 97.37% | 99.32% |
| a-code_c_ffi_bodyless_gate | RUSTY | 332 | 9 | 58 | 237 | 28 | 13.43% | 24.32% | 74.10% | 17.31% | 80.34% |

#### a-code_c_ffi

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 8 | 3 | 3 | 2 | 0 | 50.00% | 100.00% | 62.50% | 66.67% | 40.00% |
| ML | RUSTY | 8 | 3 | 1 | 4 | 0 | 75.00% | 100.00% | 87.50% | 85.71% | 80.00% |
| DF | CQPL | 8 | 2 | 1 | 5 | 0 | 66.67% | 100.00% | 87.50% | 80.00% | 83.33% |
| DF | RUSTY | 8 | 1 | 0 | 6 | 1 | 100.00% | 50.00% | 87.50% | 66.67% | 100.00% |
| UAF | CQPL | 8 | 2 | 0 | 6 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF | RUSTY | 8 | 1 | 0 | 6 | 1 | 100.00% | 50.00% | 87.50% | 66.67% | 100.00% |
| AM | CQPL | 8 | 7 | 0 | 1 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| AM | RUSTY | 8 | 7 | 0 | 1 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| Total | CQPL | 32 | 14 | 4 | 14 | 0 | 77.78% | 100.00% | 87.50% | 87.50% | 77.78% |
| Total | RUSTY | 32 | 12 | 1 | 17 | 2 | 92.31% | 85.71% | 90.62% | 88.89% | 94.44% |

#### a-code_c_to_rust_alloc

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 16 | 2 | 0 | 14 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| ML | RUSTY | 16 | 1 | 12 | 2 | 1 | 7.69% | 50.00% | 18.75% | 13.33% | 14.29% |
| DF | CQPL | 16 | 2 | 2 | 12 | 0 | 50.00% | 100.00% | 87.50% | 66.67% | 85.71% |
| DF | RUSTY | 16 | 2 | 0 | 14 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF | CQPL | 16 | 2 | 0 | 14 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF | RUSTY | 16 | 2 | 0 | 14 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| AM | CQPL | 16 | 6 | 0 | 10 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| AM | RUSTY | 16 | 3 | 0 | 10 | 3 | 100.00% | 50.00% | 81.25% | 66.67% | 100.00% |
| Total | CQPL | 64 | 12 | 2 | 50 | 0 | 85.71% | 100.00% | 96.88% | 92.31% | 96.15% |
| Total | RUSTY | 64 | 8 | 12 | 40 | 4 | 40.00% | 66.67% | 75.00% | 50.00% | 76.92% |

#### a-code_c_ffi_bodyless_gate

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 83 | 10 | 1 | 72 | 0 | 90.91% | 100.00% | 98.80% | 95.24% | 98.63% |
| ML | RUSTY | 83 | 3 | 37 | 36 | 7 | 7.50% | 30.00% | 46.99% | 12.00% | 49.32% |
| DF | CQPL | 83 | 3 | 1 | 79 | 0 | 75.00% | 100.00% | 98.80% | 85.71% | 98.75% |
| DF | RUSTY | 83 | 1 | 21 | 59 | 2 | 4.55% | 33.33% | 72.29% | 8.00% | 73.75% |
| UAF | CQPL | 83 | 20 | 0 | 63 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF | RUSTY | 83 | 3 | 0 | 63 | 17 | 100.00% | 15.00% | 79.52% | 26.09% | 100.00% |
| AM | CQPL | 83 | 4 | 0 | 79 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| AM | RUSTY | 83 | 2 | 0 | 79 | 2 | 100.00% | 50.00% | 97.59% | 66.67% | 100.00% |
| Total | CQPL | 332 | 37 | 2 | 293 | 0 | 94.87% | 100.00% | 99.40% | 97.37% | 99.32% |
| Total | RUSTY | 332 | 9 | 58 | 237 | 28 | 13.43% | 24.32% | 74.10% | 17.31% | 80.34% |

### Harmonized totals by family

| scope | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| a-code_c_ffi | CQPL | 24 | 12 | 4 | 8 | 0 | 75.00% | 100.00% | 83.33% | 85.71% | 66.67% |
| a-code_c_ffi | FFIChecker | 24 | 12 | 9 | 3 | 0 | 57.14% | 100.00% | 62.50% | 72.73% | 25.00% |
| a-code_c_ffi | RUSTY | 24 | 11 | 1 | 11 | 1 | 91.67% | 91.67% | 91.67% | 91.67% | 91.67% |
| a-code_c_to_rust_alloc | CQPL | 48 | 12 | 2 | 34 | 0 | 85.71% | 100.00% | 95.83% | 92.31% | 94.44% |
| a-code_c_to_rust_alloc | FFIChecker | 48 | 0 | 1 | 35 | 12 | 0.00% | 0.00% | 72.92% | 0.00% | 97.22% |
| a-code_c_to_rust_alloc | RUSTY | 48 | 8 | 12 | 24 | 4 | 40.00% | 66.67% | 66.67% | 50.00% | 66.67% |
| a-code_c_ffi_bodyless_gate | CQPL | 249 | 37 | 2 | 210 | 0 | 94.87% | 100.00% | 99.20% | 97.37% | 99.06% |
| a-code_c_ffi_bodyless_gate | FFIChecker | 249 | 0 | 40 | 172 | 37 | 0.00% | 0.00% | 69.08% | 0.00% | 81.13% |
| a-code_c_ffi_bodyless_gate | RUSTY | 249 | 9 | 58 | 154 | 28 | 13.43% | 24.32% | 65.46% | 17.31% | 72.64% |

#### a-code_c_ffi

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 8 | 3 | 3 | 2 | 0 | 50.00% | 100.00% | 62.50% | 66.67% | 40.00% |
| ML | FFIChecker | 8 | 3 | 4 | 1 | 0 | 42.86% | 100.00% | 50.00% | 60.00% | 20.00% |
| ML | RUSTY | 8 | 3 | 1 | 4 | 0 | 75.00% | 100.00% | 87.50% | 85.71% | 80.00% |
| DF | CQPL | 8 | 2 | 1 | 5 | 0 | 66.67% | 100.00% | 87.50% | 80.00% | 83.33% |
| DF | FFIChecker | 8 | 2 | 5 | 1 | 0 | 28.57% | 100.00% | 37.50% | 44.44% | 16.67% |
| DF | RUSTY | 8 | 1 | 0 | 6 | 1 | 100.00% | 50.00% | 87.50% | 66.67% | 100.00% |
| UAF/AM | CQPL | 8 | 7 | 0 | 1 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | FFIChecker | 8 | 7 | 0 | 1 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | RUSTY | 8 | 7 | 0 | 1 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| Total | CQPL | 24 | 12 | 4 | 8 | 0 | 75.00% | 100.00% | 83.33% | 85.71% | 66.67% |
| Total | FFIChecker | 24 | 12 | 9 | 3 | 0 | 57.14% | 100.00% | 62.50% | 72.73% | 25.00% |
| Total | RUSTY | 24 | 11 | 1 | 11 | 1 | 91.67% | 91.67% | 91.67% | 91.67% | 91.67% |

#### a-code_c_to_rust_alloc

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 16 | 2 | 0 | 14 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| ML | FFIChecker | 16 | 0 | 1 | 13 | 2 | 0.00% | 0.00% | 81.25% | 0.00% | 92.86% |
| ML | RUSTY | 16 | 1 | 12 | 2 | 1 | 7.69% | 50.00% | 18.75% | 13.33% | 14.29% |
| DF | CQPL | 16 | 2 | 2 | 12 | 0 | 50.00% | 100.00% | 87.50% | 66.67% | 85.71% |
| DF | FFIChecker | 16 | 0 | 0 | 14 | 2 | N/A | 0.00% | 87.50% | 0.00% | 100.00% |
| DF | RUSTY | 16 | 2 | 0 | 14 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | CQPL | 16 | 8 | 0 | 8 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | FFIChecker | 16 | 0 | 0 | 8 | 8 | N/A | 0.00% | 50.00% | 0.00% | 100.00% |
| UAF/AM | RUSTY | 16 | 5 | 0 | 8 | 3 | 100.00% | 62.50% | 81.25% | 76.92% | 100.00% |
| Total | CQPL | 48 | 12 | 2 | 34 | 0 | 85.71% | 100.00% | 95.83% | 92.31% | 94.44% |
| Total | FFIChecker | 48 | 0 | 1 | 35 | 12 | 0.00% | 0.00% | 72.92% | 0.00% | 97.22% |
| Total | RUSTY | 48 | 8 | 12 | 24 | 4 | 40.00% | 66.67% | 66.67% | 50.00% | 66.67% |

#### a-code_c_ffi_bodyless_gate

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 83 | 10 | 1 | 72 | 0 | 90.91% | 100.00% | 98.80% | 95.24% | 98.63% |
| ML | FFIChecker | 83 | 0 | 40 | 33 | 10 | 0.00% | 0.00% | 39.76% | 0.00% | 45.21% |
| ML | RUSTY | 83 | 3 | 37 | 36 | 7 | 7.50% | 30.00% | 46.99% | 12.00% | 49.32% |
| DF | CQPL | 83 | 3 | 1 | 79 | 0 | 75.00% | 100.00% | 98.80% | 85.71% | 98.75% |
| DF | FFIChecker | 83 | 0 | 0 | 80 | 3 | N/A | 0.00% | 96.39% | 0.00% | 100.00% |
| DF | RUSTY | 83 | 1 | 21 | 59 | 2 | 4.55% | 33.33% | 72.29% | 8.00% | 73.75% |
| UAF/AM | CQPL | 83 | 24 | 0 | 59 | 0 | 100.00% | 100.00% | 100.00% | 100.00% | 100.00% |
| UAF/AM | FFIChecker | 83 | 0 | 0 | 59 | 24 | N/A | 0.00% | 71.08% | 0.00% | 100.00% |
| UAF/AM | RUSTY | 83 | 5 | 0 | 59 | 19 | 100.00% | 20.83% | 77.11% | 34.48% | 100.00% |
| Total | CQPL | 249 | 37 | 2 | 210 | 0 | 94.87% | 100.00% | 99.20% | 97.37% | 99.06% |
| Total | FFIChecker | 249 | 0 | 40 | 172 | 37 | 0.00% | 0.00% | 69.08% | 0.00% | 81.13% |
| Total | RUSTY | 249 | 9 | 58 | 154 | 28 | 13.43% | 24.32% | 65.46% | 17.31% | 72.64% |

## 6. Category-independent project-level comparison

### Fine

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ANY | CQPL | 107 | 55 | 2 | 50 | 0 | 96.49% | 100.00% | 98.13% | 98.21% | 96.15% |
| ANY | RUSTY | 107 | 37 | 38 | 14 | 18 | 49.33% | 67.27% | 47.66% | 56.92% | 26.92% |

### Harmonized

| property | Tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ANY | CQPL | 107 | 55 | 2 | 50 | 0 | 96.49% | 100.00% | 98.13% | 98.21% | 96.15% |
| ANY | FFIChecker | 107 | 28 | 20 | 32 | 27 | 58.33% | 50.91% | 56.07% | 54.37% | 61.54% |
| ANY | RUSTY | 107 | 37 | 38 | 14 | 18 | 49.33% | 67.27% | 47.66% | 56.92% | 26.92% |

ANY is a secondary project-level measure: any evaluated positive property in a project yields a positive prediction; it does not require category correspondence.

## 7. Interpretation and end-to-end detection

**Fine:** CQPL F1 94.03%; RUSTY F1 35.58% (CQPL minus RUSTY: +58.45 percentage points).

**Harmonized:** CQPL F1 93.85%; FFIChecker F1 19.51% (CQPL minus FFIChecker: +74.33 percentage points); RUSTY F1 35.00% (CQPL minus RUSTY: +58.85 percentage points).

End-to-end detection rate = observed TP / all oracle-positive observations in the planned cohort. Failed analyses contribute no observed detection, but are not assigned a negative prediction. This is not conditional recall.

| Mode | Property | Tool | Oracle positives | Known positives | Detected positives | Detection rate |
| --- | --- | --- | --- | --- | --- | --- |
| fine | ML | CQPL | 18 | 18 | 18 | 100.00% |
| fine | ML | RUSTY | 18 | 15 | 7 | 38.89% |
| fine | DF | CQPL | 11 | 11 | 11 | 100.00% |
| fine | DF | RUSTY | 11 | 7 | 4 | 36.36% |
| fine | UAF | CQPL | 29 | 29 | 29 | 100.00% |
| fine | UAF | RUSTY | 29 | 24 | 6 | 20.69% |
| fine | AM | CQPL | 23 | 23 | 23 | 100.00% |
| fine | AM | RUSTY | 23 | 17 | 12 | 52.17% |
| fine | Total | CQPL | 81 | 81 | 81 | 100.00% |
| fine | Total | RUSTY | 81 | 63 | 29 | 35.80% |
| harmonized | ML | CQPL | 18 | 18 | 18 | 100.00% |
| harmonized | ML | FFIChecker | 18 | 18 | 6 | 33.33% |
| harmonized | ML | RUSTY | 18 | 15 | 7 | 38.89% |
| harmonized | DF | CQPL | 11 | 11 | 11 | 100.00% |
| harmonized | DF | FFIChecker | 11 | 11 | 6 | 54.55% |
| harmonized | DF | RUSTY | 11 | 7 | 4 | 36.36% |
| harmonized | UAF/AM | CQPL | 45 | 45 | 45 | 100.00% |
| harmonized | UAF/AM | FFIChecker | 45 | 45 | 13 | 28.89% |
| harmonized | UAF/AM | RUSTY | 45 | 39 | 17 | 37.78% |
| harmonized | Total | CQPL | 74 | 74 | 74 | 100.00% |
| harmonized | Total | FFIChecker | 74 | 74 | 25 | 33.78% |
| harmonized | Total | RUSTY | 74 | 61 | 28 | 37.84% |

These results describe empirical project-property classification, not formal soundness or causal explanations for errors. The bodyless-gate family also contains body-present controls.

## 8. Diagnostic records and disagreements

| Quantity | Count |
| --- | --- |
| RUSTY warning records (completed projects) | 380 |
| FFIChecker warning records (all 114) | 68 |
| fine: paired observations with any tool disagreement | 111 |
| harmonized: paired observations with any tool disagreement | 155 |

Warning records, project-property predictions, and distinct concrete defects are different quantities.

## 9. Original CQPL–FFIChecker comparison (114 projects)

This comparison retains all 114 projects independently of RUSTY failures. Its values are not directly comparable to scores on the smaller paired cohort.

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
| ANY | CQPL | 114 | 62 | 2 | 50 | 0 | 96.88% | 100.00% | 98.25% | 98.41% | 96.15% |
| ANY | FFIChecker | 114 | 35 | 20 | 32 | 27 | 63.64% | 56.45% | 58.77% | 59.83% | 61.54% |

## 10. Reproducibility

- `oracle_sha256`: `6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a`
- `rq1_sha256`: `8b9205d2371b3c7717f444f675491f60ea5e60847541c113df598ec0273cdc7c`
- `ffichecker_sha256`: `7b493efa0622d8cb615eacedcb62b378f2eb4251ee3fa706a330a1e5c0b63f84`
- `rusty_image`: `sha256:23f030de6f99c7e48726d28e037a43cfb7fc9ae422ad87a9badde45ef5c83df3`
- `cache_image`: `andreafranceschi/rust-ffi-checker@sha256:a62afa50d42741a69c22719e9b4d0b4abd582b68d6837a0809d6f4ae86991e96`
- `cache_sha256`: `d47c65ba444ac589dda48b0f9ba582a31c12a9d1ac366bdb41ec6045fa1f1e30`
- `runner_sha256`: `48d1e7b7e359207a0eb5487fe6b217d0da64319c4d2620516bbb9f30d1afc5ef`

Input policy: prior FFIChecker compatibility snapshots; LLVM16 path and represented-body adapter; direct cc routed through original wrapper; standard C declarations added to two build failures; native external fixtures preserved.

RUSTY uses the official Zenodo artifact (10.5281/zenodo.16677331) and the documented C++ compilation compatibility patch in `Domain.cpp`. The detection algorithm and transfer functions were not modified.

The original evaluator outputs were regenerated byte-for-byte and all metric rows were independently recomputed. This verifies the classification arithmetic, not the semantic validity of every diagnostic. See `RQ3_VALIDATION.json`, `RQ3_PROVENANCE.json`, and `SHA256SUMS`.

Machine-readable files: `RQ3_CLASSIFICATION.tsv`, `RQ3_METRICS.csv`, `RQ3_COVERAGE.tsv`, `RQ3_PROPERTY_COVERAGE.tsv`, `RQ3_EXCLUSIONS.tsv`, `RQ3_DISAGREEMENTS.tsv`, `RQ3_END_TO_END.csv`, and `RQ3_FFICHECKER_FULL114.csv`.

