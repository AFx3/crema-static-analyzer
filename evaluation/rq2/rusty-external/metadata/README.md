# RUSTY external evaluation — pre-execution records

Author annotations verified against the 24 numbered source listings and inventory from STEP1A.
Table II rows 4 and 8 remain interchangeable pending original case mapping evidence.
No analyzer results were used. No source was modified.

Primary proposed endpoint: author-annotated project-property detection coverage (18 positive pairs in 11 cases; 21 annotations in scope).
Secondary sensitivity endpoint: 16 positive pairs / 18 annotations, excluding the three disputed LEAK annotations in ub-01 and ub-03.
Keep all 12 cases in inventory and all four queries as planned; NPD is out of scope, unannotated cells UNKNOWN, not negative.
The two C-root cases contribute three positive pairs, not executable under the verified Rust-root application profile by static inspection; no execution result yet.
Report coverage and end-to-end detection separately from conditional detection. Bug-level detection requires one-to-one diagnostic-to-annotation matching; project-property positives cannot be multiplied by counts.
No claims of precision/F1/accuracy on this positive-only reference.
The sensitivity reference is a proposed harmonization, not a replacement of author labels or a complete semantic oracle.
Overlap audit is byte-level plus heuristic textual equality only; shared bug patterns remain.
