#!/usr/bin/env python3

import os
import csv
import sys
import json
import hashlib
import shutil
import subprocess

from pathlib import Path
from collections import Counter


ROOT = Path(os.environ["ROOT"])
RQ3 = Path(os.environ["RQ3"])

RQ1 = Path(os.environ["RQ1_CLASSIFICATION"])
ORACLE = Path(os.environ["ORACLE"])

RUNNER = RQ3 / "scripts/run_rq3_v5.py"

EXPECTED_COMMIT = (
    "35f791f21658e1648070abeae67083cd0e23f922"
)

EXPECTED_ORACLE_SHA = (
    "6a191f753d74fa49ed48418e5af81f70bf"
    "af89408782473f1a25f7147af2854a"
)

FAMILIES = {
    "a-code_c_ffi": 15,
    "a-code_c_to_rust_alloc": 16,
    "a-code_c_ffi_bodyless_gate": 83,
}

ORIGINAL = {
    "ML": "ml_count",
    "DF": "df_count",
    "UAF": "uaf_count",
    "ALLOC_MISMATCH": "allocator_mismatch_count",
}

PROPERTIES = ("ML", "DF", "UAF/AM")

TOOLS = ("CQPL", "FFIChecker")


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read_table(path, delimiter):
    with path.open(newline="") as f:
        return list(csv.DictReader(f, delimiter=delimiter))


def write_table(path, rows, fields, delimiter):
    with path.open("w", newline="") as f:
        writer = csv.DictWriter(
            f,
            fieldnames=fields,
            delimiter=delimiter,
            lineterminator="\n",
        )
        writer.writeheader()
        writer.writerows(rows)


def binary(value):
    require(
        value in {"true", "false", "0", "1"},
        f"Invalid binary value: {value!r}"
    )
    return int(value in {"true", "1"})


def classify(oracle, prediction):
    if oracle:
        return "TP" if prediction else "FN"
    return "FP" if prediction else "TN"


# ----------------------------------------------------------
# 1. Validate experimental inputs
# ----------------------------------------------------------

require(RQ1.is_file(), f"Missing RQ1 reference: {RQ1}")
require(ORACLE.is_file(), f"Missing oracle: {ORACLE}")
require(RUNNER.is_file(), f"Missing runner: {RUNNER}")

head = subprocess.check_output(
    ["git", "-C", str(ROOT), "rev-parse", "HEAD"],
    text=True,
).strip()


require(
    subprocess.run(
        [
            "git", "-C", str(ROOT),
            "merge-base", "--is-ancestor",
            EXPECTED_COMMIT, head,
        ]
    ).returncode == 0,
    "The validated benchmark commit is not an ancestor"
)

require(
    subprocess.run(
        [
            "git", "-C", str(ROOT),
            "diff", "--quiet", EXPECTED_COMMIT, head, "--",
            "tests_and_target_repos",
            "cqpl/artifact/RQ1_ORACLE_175.csv",
            "cqpl/fixtures/ene1_external_library",
        ]
    ).returncode == 0,
    "Experimental inputs differ from the validated commit"
)


require(
    sha256(ORACLE) == EXPECTED_ORACLE_SHA,
    "Oracle SHA-256 mismatch"
)

dirty = subprocess.check_output(
    [
        "git", "-C", str(ROOT), "status", "--porcelain", "--",
        "tests_and_target_repos",
        "cqpl/artifact/RQ1_ORACLE_175.csv",
        "cqpl/fixtures/ene1_external_library",
    ],
    text=True,
).strip()

require(not dirty, f"Modified experimental inputs:\n{dirty}")

oracle_rows = read_table(ORACLE, ",")
require(len(oracle_rows) == 175, "Expected 175 RQ1 projects")

oracle = {
    r["test_name"]: {
        prop: int(int(r[column]) > 0)
        for prop, column in ORIGINAL.items()
    }
    for r in oracle_rows
}

require(len(oracle) == 175, "Duplicate oracle projects")

targets = sorted(
    name for name in oracle
    if name.split("/")[0] in FAMILIES
)

require(len(targets) == 114, "Expected 114 FFI projects")

require(
    Counter(name.split("/")[0] for name in targets)
    == Counter(FAMILIES),
    "Unexpected benchmark family distribution"
)

rq1_rows = read_table(RQ1, "\t")

require(len(rq1_rows) == 700, "Expected 700 RQ1 observations")

cqpl = {}
reference_counts = Counter()

for r in rq1_rows:
    name = r["target_id"]
    prop = r["property"]
    key = (name, prop)

    require(name in oracle, f"Unknown RQ1 project: {name}")
    require(prop in ORIGINAL, f"Unknown property: {prop}")
    require(key not in cqpl, f"Duplicate RQ1 observation: {key}")
    require(r["primary"] == "true", f"Non-primary query: {key}")
    require(r["execution_status"] == "OK", f"Failed RQ1 query: {key}")

    expected_query = "DF_NORMAL" if prop == "DF" else prop

    require(
        r["query_id"] == expected_query,
        f"Unexpected RQ1 query: {key}"
    )

    expected = oracle[name][prop]

    require(
        binary(r["oracle_positive"]) == expected,
        f"RQ1 oracle mismatch: {key}"
    )

    detection = binary(r["operational_detection"])

    require(
        r["classification"] == classify(expected, detection),
        f"Inconsistent RQ1 classification: {key}"
    )

    cqpl[key] = detection
    reference_counts[r["classification"]] += 1

require(
    set(cqpl) == {
        (name, prop)
        for name in oracle
        for prop in ORIGINAL
    },
    "Incomplete RQ1 reference"
)

# Validate the known RQ1 reference, not the new RQ3 outcome.

require(
    reference_counts == Counter(
        {"TP": 140, "FP": 17, "TN": 543, "FN": 0}
    ),
    "Unexpected RQ1 reference confusion matrix"
)

rq1_hash = sha256(RQ1)

print("RQ1 REFERENCE: VALIDATED")
print("ORACLE: VALIDATED")
print("DATASET: 114 FFI PROJECTS", flush=True)


# ----------------------------------------------------------
# 2. Run FFIChecker or reuse an explicitly selected campaign
# ----------------------------------------------------------

if len(sys.argv) == 2:

    run = Path(sys.argv[1]).resolve()

elif len(sys.argv) == 1:

    process = subprocess.Popen(
        [sys.executable, str(RUNNER), "all"],
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        bufsize=1,
    )

    directories = []

    for line in process.stdout:
        print(line, end="", flush=True)

        if line.startswith("RUN DIRECTORY:"):
            directories.append(
                Path(line.split(":", 1)[1].strip())
            )

    require(process.wait() == 0, "Runner failed")

    require(
        len(directories) == 1,
        "Cannot identify a unique campaign directory"
    )

    run = directories[0].resolve()

else:
    raise SystemExit(
        "Usage: evaluate_rq3.py [existing_campaign_directory]"
    )


require((run / "results.tsv").is_file(), "Missing results.tsv")
require((run / "oracle.csv").is_file(), "Missing campaign oracle")
require((run / "runner.py").is_file(), "Missing campaign runner")
require((run / "image.txt").is_file(), "Missing image reference")

require(
    sha256(run / "oracle.csv") == EXPECTED_ORACLE_SHA,
    "Campaign oracle mismatch"
)

require(
    sha256(RQ1) == rq1_hash,
    "RQ1 reference changed during execution"
)

require(
    (run / "mode.txt").read_text().strip() == "all",
    "Expected an integral campaign"
)

shutil.copy2(RQ1, run / "RQ1_REFERENCE.tsv")
shutil.copy2(__file__, run / "evaluate_rq3.py")

ffi_rows = read_table(run / "results.tsv", "\t")

ffi = {r["test_name"]: r for r in ffi_rows}

require(
    len(ffi_rows) == len(ffi) == 114,
    "Incomplete or duplicate FFIChecker results"
)

require(
    set(ffi) == set(targets),
    "FFIChecker benchmark set differs from oracle"
)


# ----------------------------------------------------------
# 3. Normalize predictions and construct paired observations
# ----------------------------------------------------------

observations = []
projects = []
coverage = Counter()
excluded = []

for name in targets:

    r = ffi[name]
    family = name.split("/")[0]
    status = r["status"]

    coverage[(family, status)] += 1

    for prop, column in ORIGINAL.items():

        ffi_column = {
            "ML": "oracle_ml",
            "DF": "oracle_df",
            "UAF": "oracle_uaf",
            "ALLOC_MISMATCH": "oracle_am",
        }[prop]

        require(
            binary(r[ffi_column]) == oracle[name][prop],
            f"FFIChecker oracle mismatch: {name}/{prop}"
        )

    if status != "COMPLETED":

        excluded.append({
            "project": name,
            "status": status,
            "exit_code": r["exit_code"],
        })

        continue

    require(
        r["exit_code"] == "0",
        f"Invalid completed status: {name}"
    )

    ground_truth = {
        "ML": oracle[name]["ML"],
        "DF": oracle[name]["DF"],
        "UAF/AM": int(
            oracle[name]["UAF"]
            or oracle[name]["ALLOC_MISMATCH"]
        ),
    }

    cqpl_pred = {
        "ML": cqpl[(name, "ML")],
        "DF": cqpl[(name, "DF")],
        "UAF/AM": int(
            cqpl[(name, "UAF")]
            or cqpl[(name, "ALLOC_MISMATCH")]
        ),
    }

    ffi_pred = {
        "ML": binary(r["pred_ml"]),
        "DF": binary(r["pred_df"]),
        "UAF/AM": binary(r["pred_uaf"]),
    }

    require(
        int(r["warning_count"]) >= 0,
        f"Invalid warning count: {name}"
    )

    for prop in PROPERTIES:

        observations.append({
            "project": name,
            "family": family,
            "property": prop,
            "oracle_ml": oracle[name]["ML"],
            "oracle_df": oracle[name]["DF"],
            "oracle_uaf": oracle[name]["UAF"],
            "oracle_am": oracle[name]["ALLOC_MISMATCH"],
            "oracle_positive": ground_truth[prop],
            "cqpl_positive": cqpl_pred[prop],
            "ffichecker_positive": ffi_pred[prop],
            "cqpl_classification": classify(
                ground_truth[prop], cqpl_pred[prop]
            ),
            "ffichecker_classification": classify(
                ground_truth[prop], ffi_pred[prop]
            ),
        })

    projects.append({
        "project": name,
        "family": family,
        "property": "ANY",
        "oracle_positive": int(any(ground_truth.values())),
        "cqpl_positive": int(any(cqpl_pred.values())),
        "ffichecker_positive": int(any(ffi_pred.values())),
    })

completed = len(projects)

require(
    len(observations) == 3 * completed,
    "Incorrect paired observation count"
)

require(
    completed > 0,
    "No completed paired observations"
)


# ----------------------------------------------------------
# 4. Compute confusion matrices and metrics
# ----------------------------------------------------------

def divide(n, d):
    return 100 * n / d if d else None


def metrics(rows, tool):

    column = (
        "cqpl_positive" if tool == "CQPL"
        else "ffichecker_positive"
    )

    c = Counter(
        classify(r["oracle_positive"], r[column])
        for r in rows
    )

    tp, fp, tn, fn = (
        c[k] for k in ("TP", "FP", "TN", "FN")
    )

    return {
        "N": len(rows),
        "TP": tp,
        "FP": fp,
        "TN": tn,
        "FN": fn,
        "Precision": divide(tp, tp + fp),
        "Recall": divide(tp, tp + fn),
        "Accuracy": divide(tp + tn, tp + fp + tn + fn),
        "F1": divide(2 * tp, 2 * tp + fp + fn),
        "Specificity": divide(tn, tn + fp),
    }


metric_rows = []

for scope in ("ALL", *FAMILIES):

    subset = [
        r for r in observations
        if scope == "ALL" or r["family"] == scope
    ]

    for prop in (*PROPERTIES, "Total"):

        selected = [
            r for r in subset
            if prop == "Total" or r["property"] == prop
        ]

        for tool in TOOLS:

            metric_rows.append({
                "scope": scope,
                "unit": "project-property",
                "property": prop,
                "tool": tool,
                **metrics(selected, tool),
            })

    selected_projects = [
        r for r in projects
        if scope == "ALL" or r["family"] == scope
    ]

    for tool in TOOLS:

        metric_rows.append({
            "scope": scope,
            "unit": "project",
            "property": "ANY",
            "tool": tool,
            **metrics(selected_projects, tool),
        })


# ----------------------------------------------------------
# 5. Save machine-readable artifacts
# ----------------------------------------------------------

fields = list(observations[0])

write_table(
    run / "RQ3_CLASSIFICATION.tsv",
    observations, fields, "\t"
)

disagreements = [
    r for r in observations
    if r["cqpl_positive"] != r["ffichecker_positive"]
]

write_table(
    run / "RQ3_DISAGREEMENTS.tsv",
    disagreements, fields, "\t"
)

write_table(
    run / "RQ3_METRICS.csv",
    metric_rows, list(metric_rows[0]), ","
)

write_table(
    run / "RQ3_EXCLUSIONS.tsv",
    excluded,
    ["project", "status", "exit_code"],
    "\t"
)

provenance = {
    "schema": "rq3_evaluation_v1",
    "git_head": head,
    "benchmark_base_commit": EXPECTED_COMMIT,
    "campaign": str(run),
    "rq1_reference_source": str(RQ1),
    "rq1_reference_sha256": rq1_hash,
    "oracle_sha256": sha256(run / "oracle.csv"),
    "ffichecker_image": (
        run / "image.txt"
    ).read_text().strip(),
    "runner_sha256": sha256(run / "runner.py"),
    "evaluator_sha256": sha256(Path(__file__)),
    "ffichecker_results_sha256": sha256(
        run / "results.tsv"
    ),
    "precision_filter": "low",
    "cqpl_double_free_query": "DF_NORMAL",
    "normalization": {
        "ML": "ML",
        "DF": "DF",
        "UAF/AM": "UAF OR ALLOC_MISMATCH",
    },
    "planned_projects": 114,
    "paired_projects": completed,
    "paired_observations": len(observations),
}

(run / "RQ3_PROVENANCE.json").write_text(
    json.dumps(provenance, indent=2) + "\n"
)


# ----------------------------------------------------------
# 6. Generate Markdown report
# ----------------------------------------------------------

report = []


def add(text=""):
    report.append(text)


def table(headers, rows):

    def cell(value):
        return str(value).replace("|", r"\|").replace("\n", " ")

    add("| " + " | ".join(map(cell, headers)) + " |")
    add("| " + " | ".join("---" for _ in headers) + " |")

    for row in rows:
        add("| " + " | ".join(map(cell, row)) + " |")

    add()


def pct(value):
    return "N/A" if value is None else f"{value:.2f}%"


def metric_table(rows, first_column="property"):

    table(
        [
            first_column, "Tool", "N",
            "TP", "FP", "TN", "FN",
            "Precision", "Recall",
            "Accuracy", "F1", "Specificity",
        ],
        [
            [
                r[first_column], r["tool"], r["N"],
                r["TP"], r["FP"], r["TN"], r["FN"],
                pct(r["Precision"]),
                pct(r["Recall"]),
                pct(r["Accuracy"]),
                pct(r["F1"]),
                pct(r["Specificity"]),
            ]
            for r in rows
        ]
    )


add("# RQ3: CREMA/CQPL versus FFIChecker")
add()
add(f"- Repository commit: `{head}`")
add(f"- Campaign: `{run.name}`")
add("- FFIChecker precision filter: `low`")
add("- CQPL double-free query: `DF_NORMAL`")
add(f"- Paired projects: {completed}/114")
add(f"- Paired project-property observations: {len(observations)}")
add()

add("## 1. Analysis coverage")
add()

table(
    ["Family", "Planned", "CQPL", "FFIChecker", "Coverage"],
    [
        [
            family, n, n,
            coverage[(family, "COMPLETED")],
            pct(divide(coverage[(family, "COMPLETED")], n)),
        ]
        for family, n in FAMILIES.items()
    ] + [
        ["Total", 114, 114, completed, pct(divide(completed, 114))]
    ]
)

table(
    ["FFIChecker status", "Projects"],
    sorted(Counter(r["status"] for r in ffi_rows).items())
)

if excluded:

    add("The comparison is restricted to the common completed subset.")
    add("Failed or unvalidated analyses are not counted as negative predictions.")
    add()

    table(
        ["Excluded project", "Status", "Exit code"],
        [
            [r["project"], r["status"], r["exit_code"]]
            for r in excluded
        ]
    )

else:
    add("All 114 projects were successfully analyzed by both tools.")
    add()

add("## 2. Diagnostic normalization")
add()

table(
    ["Comparable property", "CQPL and oracle", "FFIChecker"],
    [
        ["ML", "ML", "Memory Leakage"],
        ["DF", "DF", "Double Free"],
        ["UAF/AM", "UAF OR Allocator Mismatch", "Use After Free"],
    ]
)

add(
    "The combined UAF/AM category is positive if either original "
    "property is positive. Projects satisfying both properties are "
    "counted only once in the combined category."
)
add()

add(
    "CQPL predictions follow the original RQ1 operational detection "
    "policy. FFIChecker predictions follow its emitted diagnostic "
    "categories. The evaluation does not establish finding-level "
    "correspondence with individual concrete bugs."
)
add()

add("## 3. Ground truth")
add()

table(
    ["Property", "Positive", "Negative"],
    [
        [
            prop,
            sum(r["oracle_positive"] for r in observations
                if r["property"] == prop),
            sum(1 - r["oracle_positive"] for r in observations
                if r["property"] == prop),
        ]
        for prop in PROPERTIES
    ] + [
        [
            "Total",
            sum(r["oracle_positive"] for r in observations),
            sum(1 - r["oracle_positive"] for r in observations),
        ]
    ]
)

add("## 4. Overall project-property comparison")
add()

overall = [
    r for r in metric_rows
    if r["scope"] == "ALL"
    and r["unit"] == "project-property"
]

metric_table(overall)

add(
    "Total metrics are micro-aggregated: confusion matrices "
    "are summed before computing percentages. They are not "
    "unweighted averages of per-property scores."
)
add()

add("## 5. Comparison by benchmark family")
add()

family_totals = [
    r for r in metric_rows
    if r["scope"] != "ALL"
    and r["unit"] == "project-property"
    and r["property"] == "Total"
]

metric_table(family_totals, "scope")

for family in FAMILIES:

    add(f"### {family}")
    add()

    metric_table([
        r for r in metric_rows
        if r["scope"] == family
        and r["unit"] == "project-property"
    ])

add("## 6. Category-independent project-level comparison")
add()

metric_table([
    r for r in metric_rows
    if r["scope"] == "ALL"
    and r["unit"] == "project"
])

add(
    "This secondary evaluation treats any positive diagnosis on "
    "a project containing at least one oracle-positive property "
    "as a positive project-level prediction, regardless of category."
)
add()

add("## 7. Interpretation")
add()

cq = next(
    r for r in overall
    if r["property"] == "Total" and r["tool"] == "CQPL"
)

ff = next(
    r for r in overall
    if r["property"] == "Total" and r["tool"] == "FFIChecker"
)

add(
    f"CQPL obtained {cq['TP']} true positives, "
    f"{cq['FP']} false positives, and {cq['FN']} false negatives. "
    f"FFIChecker obtained {ff['TP']} true positives, "
    f"{ff['FP']} false positives, and {ff['FN']} false negatives."
)
add()

add(
    f"CQPL achieved precision {pct(cq['Precision'])}, "
    f"recall {pct(cq['Recall'])}, and F1 {pct(cq['F1'])}. "
    f"FFIChecker achieved precision {pct(ff['Precision'])}, "
    f"recall {pct(ff['Recall'])}, and F1 {pct(ff['F1'])}."
)
add()

if cq["F1"] is not None and ff["F1"] is not None:

    delta = cq["F1"] - ff["F1"]

    add(
        f"The CQPL-minus-FFIChecker F1 difference is "
        f"{delta:+.2f} percentage points."
    )
    add()

for family in FAMILIES:

    a = next(
        r for r in family_totals
        if r["scope"] == family and r["tool"] == "CQPL"
    )

    b = next(
        r for r in family_totals
        if r["scope"] == family and r["tool"] == "FFIChecker"
    )

    add(
        f"- **{family}:** CQPL classified "
        f"{a['TP']} of {a['TP'] + a['FN']} positive observations "
        f"correctly; FFIChecker classified "
        f"{b['TP']} of {b['TP'] + b['FN']} correctly. "
        f"The corresponding F1 scores are "
        f"{pct(a['F1'])} and {pct(b['F1'])}."
    )

add()
add(
    "These results characterize empirical classification performance "
    "on the evaluated benchmark families. They do not establish "
    "formal soundness, nor do they identify the internal cause of "
    "every disagreement."
)
add()

add("## 8. Diagnostic records and disagreements")
add()

table(
    ["Quantity", "Count"],
    [
        [
            "FFIChecker emitted warning records (completed projects)",
            sum(
                int(ffi[r["project"]]["warning_count"])
                for r in projects
            )
        ],
        ["Disagreeing project-property predictions", len(disagreements)],
        ["CQPL positive / FFIChecker negative",
         sum(r["cqpl_positive"] == 1 for r in disagreements)],
        ["CQPL negative / FFIChecker positive",
         sum(r["ffichecker_positive"] == 1 for r in disagreements)],
    ]
)

add(
    "Warning records, positive project-property predictions, "
    "and distinct concrete defects are different quantities."
)
add()

add("## 9. Reproducibility")
add()
add(f"- Oracle SHA-256: `{provenance['oracle_sha256']}`")
add(f"- RQ1 reference SHA-256: `{rq1_hash}`")
add(f"- Runner SHA-256: `{provenance['runner_sha256']}`")
add(f"- Docker image: `{provenance['ffichecker_image']}`")
add()
add("Detailed classifications: `RQ3_CLASSIFICATION.tsv`.")
add()
add("Disagreements: `RQ3_DISAGREEMENTS.tsv`.")
add()
add("Machine-readable metrics: `RQ3_METRICS.csv`.")
add()
add("Experimental provenance: `RQ3_PROVENANCE.json`.")
add()

markdown = "\n".join(report) + "\n"

report_path = run / "RQ3_REPORT.md"

report_path.write_text(markdown)

print()
print(markdown)
print("REPORT:", report_path)

if completed == 114:
    print("RQ3 EVALUATION VALIDATED")
else:
    print("RQ3 EVALUATION: PARTIAL COVERAGE")
    sys.exit(2)

