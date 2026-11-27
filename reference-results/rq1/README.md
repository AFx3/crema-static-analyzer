# RQ1 post-fix evaluation

Implementation commit:
3de28fe204837dabdfbf16e2f3b768b213a977b5

Historical experimental reference:
35f791f21658e1648070abeae67083cd0e23f922

Toolchain: nightly-2024-11-21.

The complete RQ1 evaluation was repeated after correcting
the MIR dereference-write exporter.

- 175 original benchmark projects.
- 875 successful query executions.
- 700 primary project-property observations.
- No excluded observations.
- TP=140, FP=17, TN=543, FN=0.
- Precision: 89.17%.
- Recall: 100%.
- Accuracy: 97.57%.
- F1-score: 94.28%.

All 700 historical operational classifications and logical
results were reproduced.

The original oracle, queries, analysis profile and
evidence-qualified detection policy were preserved.

DF_NORMAL is the primary double-free query.
DF_FULL is diagnostic only.

CHECKPOINTS.tar.gz contains the raw campaign checkpoints.
The original runtime paths are retained in provenance files.

The normalized CString fixture is documented in the
original and post-fix campaign provenance.

No false negatives were observed on this benchmark.
This empirical result is not a general soundness proof.
