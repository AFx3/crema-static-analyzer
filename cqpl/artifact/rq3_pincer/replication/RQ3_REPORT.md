# RQ3: CQPL vs Pincer

175/175 completed for both tools; DF and UAF evaluated independently.
Raw labels are binary per project/property; DP is excluded. Zero-denominator precision is reported as 0.00.
No failure imputation; all 350 observations per tool are available.
Metrics are micro-aggregated. FFI results measure behavior on mixed-language inputs, not direct analysis of C bodies.

| Scope | Property | Tool | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ALL | DF | CQPL | 32 | 5 | 138 | 0 | 86.49 | 100.00 | 97.14 | 92.75 |
| ALL | DF | Pincer | 20 | 0 | 143 | 12 | 100.00 | 62.50 | 93.14 | 76.92 |
| ALL | UAF | CQPL | 48 | 1 | 126 | 0 | 97.96 | 100.00 | 99.43 | 98.97 |
| ALL | UAF | Pincer | 31 | 19 | 108 | 17 | 62.00 | 64.58 | 79.43 | 63.27 |
| ALL | Overall | CQPL | 80 | 6 | 264 | 0 | 93.02 | 100.00 | 98.29 | 96.39 |
| ALL | Overall | Pincer | 51 | 19 | 251 | 29 | 72.86 | 63.75 | 86.29 | 68.00 |
| FFI | DF | CQPL | 11 | 5 | 98 | 0 | 68.75 | 100.00 | 95.61 | 81.48 |
| FFI | DF | Pincer | 1 | 0 | 103 | 10 | 100.00 | 9.09 | 91.23 | 16.67 |
| FFI | UAF | CQPL | 29 | 0 | 85 | 0 | 100.00 | 100.00 | 100.00 | 100.00 |
| FFI | UAF | Pincer | 14 | 0 | 85 | 15 | 100.00 | 48.28 | 86.84 | 65.12 |
| FFI | Overall | CQPL | 40 | 5 | 183 | 0 | 88.89 | 100.00 | 97.81 | 94.12 |
| FFI | Overall | Pincer | 15 | 0 | 188 | 25 | 100.00 | 37.50 | 89.04 | 54.55 |
| a-code_full_rust | DF | CQPL | 21 | 0 | 40 | 0 | 100.00 | 100.00 | 100.00 | 100.00 |
| a-code_full_rust | DF | Pincer | 19 | 0 | 40 | 2 | 100.00 | 90.48 | 96.72 | 95.00 |
| a-code_full_rust | UAF | CQPL | 19 | 1 | 41 | 0 | 95.00 | 100.00 | 98.36 | 97.44 |
| a-code_full_rust | UAF | Pincer | 17 | 19 | 23 | 2 | 47.22 | 89.47 | 65.57 | 61.82 |
| a-code_full_rust | Overall | CQPL | 40 | 1 | 81 | 0 | 97.56 | 100.00 | 99.18 | 98.77 |
| a-code_full_rust | Overall | Pincer | 36 | 19 | 63 | 4 | 65.45 | 90.00 | 81.15 | 75.79 |
| a-code_c_ffi | DF | CQPL | 6 | 2 | 7 | 0 | 75.00 | 100.00 | 86.67 | 85.71 |
| a-code_c_ffi | DF | Pincer | 1 | 0 | 9 | 5 | 100.00 | 16.67 | 66.67 | 28.57 |
| a-code_c_ffi | UAF | CQPL | 7 | 0 | 8 | 0 | 100.00 | 100.00 | 100.00 | 100.00 |
| a-code_c_ffi | UAF | Pincer | 1 | 0 | 8 | 6 | 100.00 | 14.29 | 60.00 | 25.00 |
| a-code_c_ffi | Overall | CQPL | 13 | 2 | 15 | 0 | 86.67 | 100.00 | 93.33 | 92.86 |
| a-code_c_ffi | Overall | Pincer | 2 | 0 | 17 | 11 | 100.00 | 15.38 | 63.33 | 26.67 |
| a-code_c_to_rust_alloc | DF | CQPL | 2 | 2 | 12 | 0 | 50.00 | 100.00 | 87.50 | 66.67 |
| a-code_c_to_rust_alloc | DF | Pincer | 0 | 0 | 14 | 2 | 0.00 | 0.00 | 87.50 | 0.00 |
| a-code_c_to_rust_alloc | UAF | CQPL | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 |
| a-code_c_to_rust_alloc | UAF | Pincer | 0 | 0 | 14 | 2 | 0.00 | 0.00 | 87.50 | 0.00 |
| a-code_c_to_rust_alloc | Overall | CQPL | 4 | 2 | 26 | 0 | 66.67 | 100.00 | 93.75 | 80.00 |
| a-code_c_to_rust_alloc | Overall | Pincer | 0 | 0 | 28 | 4 | 0.00 | 0.00 | 87.50 | 0.00 |
| a-code_c_ffi_bodyless_gate | DF | CQPL | 3 | 1 | 79 | 0 | 75.00 | 100.00 | 98.80 | 85.71 |
| a-code_c_ffi_bodyless_gate | DF | Pincer | 0 | 0 | 80 | 3 | 0.00 | 0.00 | 96.39 | 0.00 |
| a-code_c_ffi_bodyless_gate | UAF | CQPL | 20 | 0 | 63 | 0 | 100.00 | 100.00 | 100.00 | 100.00 |
| a-code_c_ffi_bodyless_gate | UAF | Pincer | 13 | 0 | 63 | 7 | 100.00 | 65.00 | 91.57 | 78.79 |
| a-code_c_ffi_bodyless_gate | Overall | CQPL | 23 | 1 | 142 | 0 | 95.83 | 100.00 | 99.40 | 97.87 |
| a-code_c_ffi_bodyless_gate | Overall | Pincer | 13 | 0 | 143 | 10 | 100.00 | 56.52 | 93.98 | 72.22 |
