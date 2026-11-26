# RQ3 — CQPL vs MiriLLI

**Status: AUTOMATIC MAPPING COMPLETE (rule-based; not independently validated).**

Run: `MIRILLI_FULL175_V2_RAW.tar.gz`. Results SHA-256: `5b2a55d50c147894f79b28745ebbf81a7684229ad05bfeae7f35b5cfe5e744dd`.

Pending diagnostic projects: 0. Verified archived bitcode files: 55.

No manual review file is read. Classifier uses primary UB headers, highlighted operations and foreign trace (one C source location resolved against the archived input). Rules were developed after inspecting this run; independent semantic validation is not certified. Pointer-validity failures before actual access/deallocation, layout mismatches, zero-size realloc and uninitialized reads are classified OTHER_UB. Unit: project-property, independent ML/DF/UAF/AM labels. Paired tables use the same evaluable, semantically resolved projects for both tools. A missing diagnostic is an operational non-detection, not proof of safety; first-error termination and single execution restrict dynamic coverage. Unsupported/build failures are excluded from paired matrices, never imputed as TN. End-to-end recall uses the full oracle denominator; unresolved labels can make MiriLLI recall a lower bound. All percentages use micro aggregation for Total; undefined ratios are N/A. Four external-fixture cases in V2 may have different body visibility; the sensitivity scope excludes them. Bitcode hashes verify preservation, not actual interpreter engagement.

## Execution coverage

| scope | N | Diagnostic | Exit_zero | Unavailable | Pending | Paired | Coverage_pct |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ALL | 175 | 113 | 49 | 13 | 0 | 162 | 92.57 |
| FFI | 114 | 56 | 45 | 13 | 0 | 101 | 88.60 |
| PURE_RUST | 61 | 57 | 4 | 0 | 0 | 61 | 100.00 |
| a-code_full_rust | 61 | 57 | 4 | 0 | 0 | 61 | 100.00 |
| a-code_c_ffi | 15 | 14 | 1 | 0 | 0 | 15 | 100.00 |
| a-code_c_to_rust_alloc | 16 | 12 | 4 | 0 | 0 | 16 | 100.00 |
| a-code_c_ffi_bodyless_gate | 83 | 30 | 40 | 13 | 0 | 70 | 84.34 |
| FFI_WITHOUT_EXTERNAL_FIXTURES | 110 | 56 | 41 | 13 | 0 | 97 | 88.18 |


## ALL — fine paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 162 | 34 | 9 | 119 | 0 | 79.07 | 100.00 | 94.44 | 88.31 | 92.97 |
| DF | CQPL | 162 | 32 | 5 | 125 | 0 | 86.49 | 100.00 | 96.91 | 92.75 | 96.15 |
| UAF | CQPL | 162 | 43 | 1 | 118 | 0 | 97.73 | 100.00 | 99.38 | 98.85 | 99.16 |
| AM | CQPL | 162 | 23 | 2 | 137 | 0 | 92.00 | 100.00 | 98.77 | 95.83 | 98.56 |
| Total | CQPL | 648 | 132 | 17 | 499 | 0 | 88.59 | 100.00 | 97.38 | 93.95 | 96.71 |
| ML | MiriLLI | 162 | 28 | 0 | 128 | 6 | 100.00 | 82.35 | 96.30 | 90.32 | 100.00 |
| DF | MiriLLI | 162 | 21 | 0 | 130 | 11 | 100.00 | 65.62 | 93.21 | 79.25 | 100.00 |
| UAF | MiriLLI | 162 | 35 | 0 | 119 | 8 | 100.00 | 81.40 | 95.06 | 89.74 | 100.00 |
| AM | MiriLLI | 162 | 23 | 0 | 139 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 648 | 107 | 0 | 516 | 25 | 100.00 | 81.06 | 96.14 | 89.54 | 100.00 |


## ALL — harmonized paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 162 | 34 | 9 | 119 | 0 | 79.07 | 100.00 | 94.44 | 88.31 | 92.97 |
| DF | CQPL | 162 | 32 | 5 | 125 | 0 | 86.49 | 100.00 | 96.91 | 92.75 | 96.15 |
| UAF/AM | CQPL | 162 | 59 | 2 | 101 | 0 | 96.72 | 100.00 | 98.77 | 98.33 | 98.06 |
| Total | CQPL | 486 | 125 | 16 | 345 | 0 | 88.65 | 100.00 | 96.71 | 93.98 | 95.57 |
| ML | MiriLLI | 162 | 28 | 0 | 128 | 6 | 100.00 | 82.35 | 96.30 | 90.32 | 100.00 |
| DF | MiriLLI | 162 | 21 | 0 | 130 | 11 | 100.00 | 65.62 | 93.21 | 79.25 | 100.00 |
| UAF/AM | MiriLLI | 162 | 58 | 0 | 103 | 1 | 100.00 | 98.31 | 99.38 | 99.15 | 100.00 |
| Total | MiriLLI | 486 | 107 | 0 | 361 | 18 | 100.00 | 85.60 | 96.30 | 92.24 | 100.00 |


## ALL — end-to-end recall (fine)

| property | tool | Oracle_positives | Detected | Not_detected | Recall |
| --- | --- | --- | --- | --- | --- |
| ML | CQPL | 37 | 37 | 0 | 100.00 |
| DF | CQPL | 32 | 32 | 0 | 100.00 |
| UAF | CQPL | 48 | 48 | 0 | 100.00 |
| AM | CQPL | 23 | 23 | 0 | 100.00 |
| Total | CQPL | 140 | 140 | 0 | 100.00 |
| ML | MiriLLI | 37 | 28 | 9 | 75.68 |
| DF | MiriLLI | 32 | 21 | 11 | 65.62 |
| UAF | MiriLLI | 48 | 35 | 13 | 72.92 |
| AM | MiriLLI | 23 | 23 | 0 | 100.00 |
| Total | MiriLLI | 140 | 107 | 33 | 76.43 |


## FFI — fine paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 101 | 15 | 6 | 80 | 0 | 71.43 | 100.00 | 94.06 | 83.33 | 93.02 |
| DF | CQPL | 101 | 11 | 5 | 85 | 0 | 68.75 | 100.00 | 95.05 | 81.48 | 94.44 |
| UAF | CQPL | 101 | 24 | 0 | 77 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| AM | CQPL | 101 | 23 | 0 | 78 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 404 | 73 | 11 | 320 | 0 | 86.90 | 100.00 | 97.28 | 92.99 | 96.68 |
| ML | MiriLLI | 101 | 9 | 0 | 86 | 6 | 100.00 | 60.00 | 94.06 | 75.00 | 100.00 |
| DF | MiriLLI | 101 | 5 | 0 | 90 | 6 | 100.00 | 45.45 | 94.06 | 62.50 | 100.00 |
| UAF | MiriLLI | 101 | 17 | 0 | 77 | 7 | 100.00 | 70.83 | 93.07 | 82.93 | 100.00 |
| AM | MiriLLI | 101 | 23 | 0 | 78 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 404 | 54 | 0 | 331 | 19 | 100.00 | 73.97 | 95.30 | 85.04 | 100.00 |


## FFI — harmonized paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 101 | 15 | 6 | 80 | 0 | 71.43 | 100.00 | 94.06 | 83.33 | 93.02 |
| DF | CQPL | 101 | 11 | 5 | 85 | 0 | 68.75 | 100.00 | 95.05 | 81.48 | 94.44 |
| UAF/AM | CQPL | 101 | 40 | 0 | 61 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 303 | 66 | 11 | 226 | 0 | 85.71 | 100.00 | 96.37 | 92.31 | 95.36 |
| ML | MiriLLI | 101 | 9 | 0 | 86 | 6 | 100.00 | 60.00 | 94.06 | 75.00 | 100.00 |
| DF | MiriLLI | 101 | 5 | 0 | 90 | 6 | 100.00 | 45.45 | 94.06 | 62.50 | 100.00 |
| UAF/AM | MiriLLI | 101 | 40 | 0 | 61 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 303 | 54 | 0 | 237 | 12 | 100.00 | 81.82 | 96.04 | 90.00 | 100.00 |


## FFI — end-to-end recall (fine)

| property | tool | Oracle_positives | Detected | Not_detected | Recall |
| --- | --- | --- | --- | --- | --- |
| ML | CQPL | 18 | 18 | 0 | 100.00 |
| DF | CQPL | 11 | 11 | 0 | 100.00 |
| UAF | CQPL | 29 | 29 | 0 | 100.00 |
| AM | CQPL | 23 | 23 | 0 | 100.00 |
| Total | CQPL | 81 | 81 | 0 | 100.00 |
| ML | MiriLLI | 18 | 9 | 9 | 50.00 |
| DF | MiriLLI | 11 | 5 | 6 | 45.45 |
| UAF | MiriLLI | 29 | 17 | 12 | 58.62 |
| AM | MiriLLI | 23 | 23 | 0 | 100.00 |
| Total | MiriLLI | 81 | 54 | 27 | 66.67 |


## PURE_RUST — fine paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 61 | 19 | 3 | 39 | 0 | 86.36 | 100.00 | 95.08 | 92.68 | 92.86 |
| DF | CQPL | 61 | 21 | 0 | 40 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| UAF | CQPL | 61 | 19 | 1 | 41 | 0 | 95.00 | 100.00 | 98.36 | 97.44 | 97.62 |
| AM | CQPL | 61 | 0 | 2 | 59 | 0 | 0.00 | N/A | 96.72 | 0.00 | 96.72 |
| Total | CQPL | 244 | 59 | 6 | 179 | 0 | 90.77 | 100.00 | 97.54 | 95.16 | 96.76 |
| ML | MiriLLI | 61 | 19 | 0 | 42 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| DF | MiriLLI | 61 | 16 | 0 | 40 | 5 | 100.00 | 76.19 | 91.80 | 86.49 | 100.00 |
| UAF | MiriLLI | 61 | 18 | 0 | 42 | 1 | 100.00 | 94.74 | 98.36 | 97.30 | 100.00 |
| AM | MiriLLI | 61 | 0 | 0 | 61 | 0 | N/A | N/A | 100.00 | N/A | 100.00 |
| Total | MiriLLI | 244 | 53 | 0 | 185 | 6 | 100.00 | 89.83 | 97.54 | 94.64 | 100.00 |


## PURE_RUST — harmonized paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 61 | 19 | 3 | 39 | 0 | 86.36 | 100.00 | 95.08 | 92.68 | 92.86 |
| DF | CQPL | 61 | 21 | 0 | 40 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| UAF/AM | CQPL | 61 | 19 | 2 | 40 | 0 | 90.48 | 100.00 | 96.72 | 95.00 | 95.24 |
| Total | CQPL | 183 | 59 | 5 | 119 | 0 | 92.19 | 100.00 | 97.27 | 95.93 | 95.97 |
| ML | MiriLLI | 61 | 19 | 0 | 42 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| DF | MiriLLI | 61 | 16 | 0 | 40 | 5 | 100.00 | 76.19 | 91.80 | 86.49 | 100.00 |
| UAF/AM | MiriLLI | 61 | 18 | 0 | 42 | 1 | 100.00 | 94.74 | 98.36 | 97.30 | 100.00 |
| Total | MiriLLI | 183 | 53 | 0 | 124 | 6 | 100.00 | 89.83 | 96.72 | 94.64 | 100.00 |


## PURE_RUST — end-to-end recall (fine)

| property | tool | Oracle_positives | Detected | Not_detected | Recall |
| --- | --- | --- | --- | --- | --- |
| ML | CQPL | 19 | 19 | 0 | 100.00 |
| DF | CQPL | 21 | 21 | 0 | 100.00 |
| UAF | CQPL | 19 | 19 | 0 | 100.00 |
| AM | CQPL | 0 | 0 | 0 | N/A |
| Total | CQPL | 59 | 59 | 0 | 100.00 |
| ML | MiriLLI | 19 | 19 | 0 | 100.00 |
| DF | MiriLLI | 21 | 16 | 5 | 76.19 |
| UAF | MiriLLI | 19 | 18 | 1 | 94.74 |
| AM | MiriLLI | 0 | 0 | 0 | N/A |
| Total | MiriLLI | 59 | 53 | 6 | 89.83 |


## a-code_full_rust — fine paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 61 | 19 | 3 | 39 | 0 | 86.36 | 100.00 | 95.08 | 92.68 | 92.86 |
| DF | CQPL | 61 | 21 | 0 | 40 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| UAF | CQPL | 61 | 19 | 1 | 41 | 0 | 95.00 | 100.00 | 98.36 | 97.44 | 97.62 |
| AM | CQPL | 61 | 0 | 2 | 59 | 0 | 0.00 | N/A | 96.72 | 0.00 | 96.72 |
| Total | CQPL | 244 | 59 | 6 | 179 | 0 | 90.77 | 100.00 | 97.54 | 95.16 | 96.76 |
| ML | MiriLLI | 61 | 19 | 0 | 42 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| DF | MiriLLI | 61 | 16 | 0 | 40 | 5 | 100.00 | 76.19 | 91.80 | 86.49 | 100.00 |
| UAF | MiriLLI | 61 | 18 | 0 | 42 | 1 | 100.00 | 94.74 | 98.36 | 97.30 | 100.00 |
| AM | MiriLLI | 61 | 0 | 0 | 61 | 0 | N/A | N/A | 100.00 | N/A | 100.00 |
| Total | MiriLLI | 244 | 53 | 0 | 185 | 6 | 100.00 | 89.83 | 97.54 | 94.64 | 100.00 |


## a-code_full_rust — harmonized paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 61 | 19 | 3 | 39 | 0 | 86.36 | 100.00 | 95.08 | 92.68 | 92.86 |
| DF | CQPL | 61 | 21 | 0 | 40 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| UAF/AM | CQPL | 61 | 19 | 2 | 40 | 0 | 90.48 | 100.00 | 96.72 | 95.00 | 95.24 |
| Total | CQPL | 183 | 59 | 5 | 119 | 0 | 92.19 | 100.00 | 97.27 | 95.93 | 95.97 |
| ML | MiriLLI | 61 | 19 | 0 | 42 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| DF | MiriLLI | 61 | 16 | 0 | 40 | 5 | 100.00 | 76.19 | 91.80 | 86.49 | 100.00 |
| UAF/AM | MiriLLI | 61 | 18 | 0 | 42 | 1 | 100.00 | 94.74 | 98.36 | 97.30 | 100.00 |
| Total | MiriLLI | 183 | 53 | 0 | 124 | 6 | 100.00 | 89.83 | 96.72 | 94.64 | 100.00 |


## a-code_full_rust — end-to-end recall (fine)

| property | tool | Oracle_positives | Detected | Not_detected | Recall |
| --- | --- | --- | --- | --- | --- |
| ML | CQPL | 19 | 19 | 0 | 100.00 |
| DF | CQPL | 21 | 21 | 0 | 100.00 |
| UAF | CQPL | 19 | 19 | 0 | 100.00 |
| AM | CQPL | 0 | 0 | 0 | N/A |
| Total | CQPL | 59 | 59 | 0 | 100.00 |
| ML | MiriLLI | 19 | 19 | 0 | 100.00 |
| DF | MiriLLI | 21 | 16 | 5 | 76.19 |
| UAF | MiriLLI | 19 | 18 | 1 | 94.74 |
| AM | MiriLLI | 0 | 0 | 0 | N/A |
| Total | MiriLLI | 59 | 53 | 6 | 89.83 |


## a-code_c_ffi — fine paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 15 | 6 | 5 | 4 | 0 | 54.55 | 100.00 | 66.67 | 70.59 | 44.44 |
| DF | CQPL | 15 | 6 | 2 | 7 | 0 | 75.00 | 100.00 | 86.67 | 85.71 | 77.78 |
| UAF | CQPL | 15 | 7 | 0 | 8 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| AM | CQPL | 15 | 13 | 0 | 2 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 60 | 32 | 7 | 21 | 0 | 82.05 | 100.00 | 88.33 | 90.14 | 75.00 |
| ML | MiriLLI | 15 | 1 | 0 | 9 | 5 | 100.00 | 16.67 | 66.67 | 28.57 | 100.00 |
| DF | MiriLLI | 15 | 0 | 0 | 9 | 6 | N/A | 0.00 | 60.00 | 0.00 | 100.00 |
| UAF | MiriLLI | 15 | 0 | 0 | 8 | 7 | N/A | 0.00 | 53.33 | 0.00 | 100.00 |
| AM | MiriLLI | 15 | 13 | 0 | 2 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 60 | 14 | 0 | 28 | 18 | 100.00 | 43.75 | 70.00 | 60.87 | 100.00 |


## a-code_c_ffi — harmonized paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 15 | 6 | 5 | 4 | 0 | 54.55 | 100.00 | 66.67 | 70.59 | 44.44 |
| DF | CQPL | 15 | 6 | 2 | 7 | 0 | 75.00 | 100.00 | 86.67 | 85.71 | 77.78 |
| UAF/AM | CQPL | 15 | 13 | 0 | 2 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 45 | 25 | 7 | 13 | 0 | 78.12 | 100.00 | 84.44 | 87.72 | 65.00 |
| ML | MiriLLI | 15 | 1 | 0 | 9 | 5 | 100.00 | 16.67 | 66.67 | 28.57 | 100.00 |
| DF | MiriLLI | 15 | 0 | 0 | 9 | 6 | N/A | 0.00 | 60.00 | 0.00 | 100.00 |
| UAF/AM | MiriLLI | 15 | 13 | 0 | 2 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 45 | 14 | 0 | 20 | 11 | 100.00 | 56.00 | 75.56 | 71.79 | 100.00 |


## a-code_c_ffi — end-to-end recall (fine)

| property | tool | Oracle_positives | Detected | Not_detected | Recall |
| --- | --- | --- | --- | --- | --- |
| ML | CQPL | 6 | 6 | 0 | 100.00 |
| DF | CQPL | 6 | 6 | 0 | 100.00 |
| UAF | CQPL | 7 | 7 | 0 | 100.00 |
| AM | CQPL | 13 | 13 | 0 | 100.00 |
| Total | CQPL | 32 | 32 | 0 | 100.00 |
| ML | MiriLLI | 6 | 1 | 5 | 16.67 |
| DF | MiriLLI | 6 | 0 | 6 | 0.00 |
| UAF | MiriLLI | 7 | 0 | 7 | 0.00 |
| AM | MiriLLI | 13 | 13 | 0 | 100.00 |
| Total | MiriLLI | 32 | 14 | 18 | 43.75 |


## a-code_c_to_rust_alloc — fine paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 16 | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| DF | CQPL | 16 | 2 | 2 | 12 | 0 | 50.00 | 100.00 | 87.50 | 66.67 | 85.71 |
| UAF | CQPL | 16 | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| AM | CQPL | 16 | 6 | 0 | 10 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 64 | 12 | 2 | 50 | 0 | 85.71 | 100.00 | 96.88 | 92.31 | 96.15 |
| ML | MiriLLI | 16 | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| DF | MiriLLI | 16 | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| UAF | MiriLLI | 16 | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| AM | MiriLLI | 16 | 6 | 0 | 10 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 64 | 12 | 0 | 52 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |


## a-code_c_to_rust_alloc — harmonized paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 16 | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| DF | CQPL | 16 | 2 | 2 | 12 | 0 | 50.00 | 100.00 | 87.50 | 66.67 | 85.71 |
| UAF/AM | CQPL | 16 | 8 | 0 | 8 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 48 | 12 | 2 | 34 | 0 | 85.71 | 100.00 | 95.83 | 92.31 | 94.44 |
| ML | MiriLLI | 16 | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| DF | MiriLLI | 16 | 2 | 0 | 14 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| UAF/AM | MiriLLI | 16 | 8 | 0 | 8 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 48 | 12 | 0 | 36 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |


## a-code_c_to_rust_alloc — end-to-end recall (fine)

| property | tool | Oracle_positives | Detected | Not_detected | Recall |
| --- | --- | --- | --- | --- | --- |
| ML | CQPL | 2 | 2 | 0 | 100.00 |
| DF | CQPL | 2 | 2 | 0 | 100.00 |
| UAF | CQPL | 2 | 2 | 0 | 100.00 |
| AM | CQPL | 6 | 6 | 0 | 100.00 |
| Total | CQPL | 12 | 12 | 0 | 100.00 |
| ML | MiriLLI | 2 | 2 | 0 | 100.00 |
| DF | MiriLLI | 2 | 2 | 0 | 100.00 |
| UAF | MiriLLI | 2 | 2 | 0 | 100.00 |
| AM | MiriLLI | 6 | 6 | 0 | 100.00 |
| Total | MiriLLI | 12 | 12 | 0 | 100.00 |


## a-code_c_ffi_bodyless_gate — fine paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 70 | 7 | 1 | 62 | 0 | 87.50 | 100.00 | 98.57 | 93.33 | 98.41 |
| DF | CQPL | 70 | 3 | 1 | 66 | 0 | 75.00 | 100.00 | 98.57 | 85.71 | 98.51 |
| UAF | CQPL | 70 | 15 | 0 | 55 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| AM | CQPL | 70 | 4 | 0 | 66 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 280 | 29 | 2 | 249 | 0 | 93.55 | 100.00 | 99.29 | 96.67 | 99.20 |
| ML | MiriLLI | 70 | 6 | 0 | 63 | 1 | 100.00 | 85.71 | 98.57 | 92.31 | 100.00 |
| DF | MiriLLI | 70 | 3 | 0 | 67 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| UAF | MiriLLI | 70 | 15 | 0 | 55 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| AM | MiriLLI | 70 | 4 | 0 | 66 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 280 | 28 | 0 | 251 | 1 | 100.00 | 96.55 | 99.64 | 98.25 | 100.00 |


## a-code_c_ffi_bodyless_gate — harmonized paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 70 | 7 | 1 | 62 | 0 | 87.50 | 100.00 | 98.57 | 93.33 | 98.41 |
| DF | CQPL | 70 | 3 | 1 | 66 | 0 | 75.00 | 100.00 | 98.57 | 85.71 | 98.51 |
| UAF/AM | CQPL | 70 | 19 | 0 | 51 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 210 | 29 | 2 | 179 | 0 | 93.55 | 100.00 | 99.05 | 96.67 | 98.90 |
| ML | MiriLLI | 70 | 6 | 0 | 63 | 1 | 100.00 | 85.71 | 98.57 | 92.31 | 100.00 |
| DF | MiriLLI | 70 | 3 | 0 | 67 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| UAF/AM | MiriLLI | 70 | 19 | 0 | 51 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 210 | 28 | 0 | 181 | 1 | 100.00 | 96.55 | 99.52 | 98.25 | 100.00 |


## a-code_c_ffi_bodyless_gate — end-to-end recall (fine)

| property | tool | Oracle_positives | Detected | Not_detected | Recall |
| --- | --- | --- | --- | --- | --- |
| ML | CQPL | 10 | 10 | 0 | 100.00 |
| DF | CQPL | 3 | 3 | 0 | 100.00 |
| UAF | CQPL | 20 | 20 | 0 | 100.00 |
| AM | CQPL | 4 | 4 | 0 | 100.00 |
| Total | CQPL | 37 | 37 | 0 | 100.00 |
| ML | MiriLLI | 10 | 6 | 4 | 60.00 |
| DF | MiriLLI | 3 | 3 | 0 | 100.00 |
| UAF | MiriLLI | 20 | 15 | 5 | 75.00 |
| AM | MiriLLI | 4 | 4 | 0 | 100.00 |
| Total | MiriLLI | 37 | 28 | 9 | 75.68 |


## FFI_WITHOUT_EXTERNAL_FIXTURES — fine paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 97 | 15 | 6 | 76 | 0 | 71.43 | 100.00 | 93.81 | 83.33 | 92.68 |
| DF | CQPL | 97 | 11 | 5 | 81 | 0 | 68.75 | 100.00 | 94.85 | 81.48 | 94.19 |
| UAF | CQPL | 97 | 24 | 0 | 73 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| AM | CQPL | 97 | 23 | 0 | 74 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 388 | 73 | 11 | 304 | 0 | 86.90 | 100.00 | 97.16 | 92.99 | 96.51 |
| ML | MiriLLI | 97 | 9 | 0 | 82 | 6 | 100.00 | 60.00 | 93.81 | 75.00 | 100.00 |
| DF | MiriLLI | 97 | 5 | 0 | 86 | 6 | 100.00 | 45.45 | 93.81 | 62.50 | 100.00 |
| UAF | MiriLLI | 97 | 17 | 0 | 73 | 7 | 100.00 | 70.83 | 92.78 | 82.93 | 100.00 |
| AM | MiriLLI | 97 | 23 | 0 | 74 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 388 | 54 | 0 | 315 | 19 | 100.00 | 73.97 | 95.10 | 85.04 | 100.00 |


## FFI_WITHOUT_EXTERNAL_FIXTURES — harmonized paired comparison

| property | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ML | CQPL | 97 | 15 | 6 | 76 | 0 | 71.43 | 100.00 | 93.81 | 83.33 | 92.68 |
| DF | CQPL | 97 | 11 | 5 | 81 | 0 | 68.75 | 100.00 | 94.85 | 81.48 | 94.19 |
| UAF/AM | CQPL | 97 | 40 | 0 | 57 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 291 | 66 | 11 | 214 | 0 | 85.71 | 100.00 | 96.22 | 92.31 | 95.11 |
| ML | MiriLLI | 97 | 9 | 0 | 82 | 6 | 100.00 | 60.00 | 93.81 | 75.00 | 100.00 |
| DF | MiriLLI | 97 | 5 | 0 | 86 | 6 | 100.00 | 45.45 | 93.81 | 62.50 | 100.00 |
| UAF/AM | MiriLLI | 97 | 40 | 0 | 57 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | MiriLLI | 291 | 54 | 0 | 225 | 12 | 100.00 | 81.82 | 95.88 | 90.00 | 100.00 |


## FFI_WITHOUT_EXTERNAL_FIXTURES — end-to-end recall (fine)

| property | tool | Oracle_positives | Detected | Not_detected | Recall |
| --- | --- | --- | --- | --- | --- |
| ML | CQPL | 18 | 18 | 0 | 100.00 |
| DF | CQPL | 11 | 11 | 0 | 100.00 |
| UAF | CQPL | 29 | 29 | 0 | 100.00 |
| AM | CQPL | 23 | 23 | 0 | 100.00 |
| Total | CQPL | 81 | 81 | 0 | 100.00 |
| ML | MiriLLI | 18 | 9 | 9 | 50.00 |
| DF | MiriLLI | 11 | 5 | 6 | 45.45 |
| UAF | MiriLLI | 29 | 17 | 12 | 58.62 |
| AM | MiriLLI | 23 | 23 | 0 | 100.00 |
| Total | MiriLLI | 81 | 54 | 27 | 66.67 |


## Family-level paired micro totals (fine)

| scope | tool | N | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 | Specificity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| a-code_full_rust | CQPL | 244 | 59 | 6 | 179 | 0 | 90.77 | 100.00 | 97.54 | 95.16 | 96.76 |
| a-code_full_rust | MiriLLI | 244 | 53 | 0 | 185 | 6 | 100.00 | 89.83 | 97.54 | 94.64 | 100.00 |
| a-code_c_ffi | CQPL | 60 | 32 | 7 | 21 | 0 | 82.05 | 100.00 | 88.33 | 90.14 | 75.00 |
| a-code_c_ffi | MiriLLI | 60 | 14 | 0 | 28 | 18 | 100.00 | 43.75 | 70.00 | 60.87 | 100.00 |
| a-code_c_to_rust_alloc | CQPL | 64 | 12 | 2 | 50 | 0 | 85.71 | 100.00 | 96.88 | 92.31 | 96.15 |
| a-code_c_to_rust_alloc | MiriLLI | 64 | 12 | 0 | 52 | 0 | 100.00 | 100.00 | 100.00 | 100.00 | 100.00 |
| a-code_c_ffi_bodyless_gate | CQPL | 280 | 29 | 2 | 249 | 0 | 93.55 | 100.00 | 99.29 | 96.67 | 99.20 |
| a-code_c_ffi_bodyless_gate | MiriLLI | 280 | 28 | 0 | 251 | 1 | 100.00 | 96.55 | 99.64 | 98.25 | 100.00 |


## Exclusions

| test_name | status | stage | reason |
| --- | --- | --- | --- |
| a-code_c_ffi_bodyless_gate/b29_strchr_return_not_alloc | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b30_strdup_unmodeled_allocator_scope | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b34_memmove_returned_alias | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b39_realloc_may_null_or_malloc_not_rn1 | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b40_realloc_null_dynamic_size_leak | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b44_memmove_freed_src_uaf_read | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b45_memmove_freed_dst_uaf_write | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b47_strchr_freed_string_uaf_read | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b48_memmove_zero_extent_no_memory_event | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b51_memmove_dynamic_extent_may_effect | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b53_memmove_return_exact_alias_uaf | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b56_strchr_return_derived_alias_uaf | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |
| a-code_c_ffi_bodyless_gate/b58_memmove_zero_extent_return_alias | UNSUPPORTED_REVIEW | mirilli | Not an evaluable execution under this protocol |

