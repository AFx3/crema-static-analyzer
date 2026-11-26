# RQ3 — CQPL vs MiriLLI
Two paper tables derived from the automatic operation-mapping evaluation. See `RQ3_MIRILLI.tex` for the paper text. The interpretation is conditional on the adopted rule-based classification.
## Table 1 — all paired projects (162/175)
| Property | Tool | TP | FP | TN | FN | P (%) | R (%) | A (%) | F1 (%) |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ML | CQPL | 34 | 9 | 119 | 0 | 79.07 | 100.00 | 94.44 | 88.31 |
| ML | MiriLLI | 28 | 0 | 128 | 6 | 100.00 | 82.35 | 96.30 | 90.32 |
| DF | CQPL | 32 | 5 | 125 | 0 | 86.49 | 100.00 | 96.91 | 92.75 |
| DF | MiriLLI | 21 | 0 | 130 | 11 | 100.00 | 65.62 | 93.21 | 79.25 |
| UAF | CQPL | 43 | 1 | 118 | 0 | 97.73 | 100.00 | 99.38 | 98.85 |
| UAF | MiriLLI | 35 | 0 | 119 | 8 | 100.00 | 81.40 | 95.06 | 89.74 |
| AM | CQPL | 23 | 2 | 137 | 0 | 92.00 | 100.00 | 98.77 | 95.83 |
| AM | MiriLLI | 23 | 0 | 139 | 0 | 100.00 | 100.00 | 100.00 | 100.00 |
| Total | CQPL | 132 | 17 | 499 | 0 | 88.59 | 100.00 | 97.38 | 93.95 |
| Total | MiriLLI | 107 | 0 | 516 | 25 | 100.00 | 81.06 | 96.14 | 89.54 |

## Table 2 — paired family results
| Family | Paired/available | Tool | TP | FP | TN | FN | P (%) | R (%) | F1 (%) |
|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
| Pure Rust | 61/61 | CQPL | 59 | 6 | 179 | 0 | 90.77 | 100.00 | 95.16 |
| Pure Rust | 61/61 | MiriLLI | 53 | 0 | 185 | 6 | 100.00 | 89.83 | 94.64 |
| General FFI | 15/15 | CQPL | 32 | 7 | 21 | 0 | 82.05 | 100.00 | 90.14 |
| General FFI | 15/15 | MiriLLI | 14 | 0 | 28 | 18 | 100.00 | 43.75 | 60.87 |
| C-to-Rust allocation | 16/16 | CQPL | 12 | 2 | 50 | 0 | 85.71 | 100.00 | 92.31 |
| C-to-Rust allocation | 16/16 | MiriLLI | 12 | 0 | 52 | 0 | 100.00 | 100.00 | 100.00 |
| External-call benchmarks | 70/83 | CQPL | 29 | 2 | 249 | 0 | 93.55 | 100.00 | 96.67 |
| External-call benchmarks | 70/83 | MiriLLI | 28 | 0 | 251 | 1 | 100.00 | 96.55 | 98.25 |
| FFI subtotal | 101/114 | CQPL | 73 | 11 | 320 | 0 | 86.90 | 100.00 | 92.99 |
| FFI subtotal | 101/114 | MiriLLI | 54 | 0 | 331 | 19 | 100.00 | 73.97 | 85.04 |
| Overall | 162/175 | CQPL | 132 | 17 | 499 | 0 | 88.59 | 100.00 | 93.95 |
| Overall | 162/175 | MiriLLI | 107 | 0 | 516 | 25 | 100.00 | 81.06 | 89.54 |

The FFI-specific per-property table and end-to-end detection rates are in `published_run/evaluation/RQ3_TABLES.md`.
