# Final RUSTY external evaluation

Implementation commit:
3de28fe204837dabdfbf16e2f3b768b213a977b5

Original protocol reference:
35f791f21658e1648070abeae67083cd0e23f922

Original RUSTY artifact:
https://doi.org/10.5281/zenodo.16677331

Archive SHA-256:
4a897837d6e0ec61704c715af95568ef4d8f9ef56a25132cebcbe0ed2fa2283b

## Results

- 12 benchmark projects.
- 10 complete property evaluations.
- 50 successful query executions.
- 40 primary query executions.
- 62 monitored inputs preserved byte-for-byte.
- Analysis coverage: 83.33%.
- Author-reference conditional recall: 86.67%.
- Author-reference end-to-end detection: 72.22%.
- Sensitivity conditional recall: 100%.
- Sensitivity end-to-end detection: 81.25%.

The sensitivity endpoint does not replace the original
author annotations.

Unannotated properties remain unknown. No bug-level
recall, precision, accuracy or F1-score is inferred.

The comparison uses author-reported RUSTY annotations
and detections, not an independent RUSTY execution.

The final replay completed successfully on 2026-11-27.
All 50 query results were compared against the earlier
post-fix execution.

## Reproduction

See README.md for the replay interface and pinned inputs.

The original upstream archive is supplied separately.
No benchmark executable needs to be run.

The published evidence retains historical runtime paths.
A new replay generates paths for the current environment.

Redistribution of upstream source material and evidence
containing source excerpts requires appropriate rights.
