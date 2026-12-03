"""Canonical normalization and paper-table rendering, with no analyzer dependency."""
import csv
import hashlib
import json
import re
import tarfile
from collections import Counter
from decimal import Decimal, ROUND_HALF_EVEN
from statistics import median

from evaluation.rq1_reports import paper_table, timing_reports
from evaluation.cqpl_run import ORACLE, RQ3_INPUTS
from evaluation.rq1.scripts.report_rq1_tables import load_oracle
from evaluation.rq1.scripts.protocol import detection
from evaluation.run_io import ROOT, FROZEN, Blocked, load, member, rows, save, sha, unique

SCHEMA = ROOT / "evaluation/table-schema.json"
TOOLS = {"ffichecker": "FFIChecker", "rusty": "RUSTY", "pincer": "Pincer", "mirilli": "MiriLLI"}
FAMILIES = dict(zip(("a-code_full_rust", "a-code_c_ffi", "a-code_c_to_rust_alloc", "a-code_c_ffi_bodyless_gate"),
                    ("Rust-only", "General FFI", "C-to-Rust allocation", "External calls")))
PROPERTIES = {"ML": "ML", "DF_NORMAL": "DF", "DF_FULL": "DF", "UAF": "UAF", "ALLOC_MISMATCH": "AM"}
COMPARISON_FIELDS = ("execution_status", "ground_truth", "operational_detection", "classification", "result",
                     "subresult", "direction", "strength", "finding_count", "query_sha256")


def binary(value):
    if value in ("1", "true", "True", True):
        return True
    if value in ("0", "false", "False", False):
        return False
    if value in ("", None):
        return None
    raise ValueError(f"invalid binary value: {value!r}")


def classify(truth, prediction):
    if truth is None or prediction is None:
        return None
    if truth:
        return "TP" if prediction else "FN"
    return "FP" if prediction else "TN"


def annotate_rq1(records, oracle=None):
    if oracle is None:
        oracle = load_oracle(ORACLE)
    for row in records:
        prop = PROPERTIES[row["query_id"]]
        row["property"] = prop
        truth = oracle[row["target_id"], "ALLOC_MISMATCH" if prop == "AM" else prop] if row["primary"] else None
        row["ground_truth"] = truth
        row["classification"] = classify(truth, row["operational_detection"]) if row["execution_status"] == "OK" else None
    return records


def optional(row, field):
    return row.get(field) or None


def frozen_rq1():
    records = []
    for row in rows(FROZEN / "rq1/campaign/ALL_FIVE_QUERY_RESULTS.tsv"):
        row["primary"] = binary(row["primary"])
        row["operational_detection"] = binary(row["operational_detection"])
        row["finding_count"] = int(row["finding_count"]) if row["finding_count"] else None
        for key in ("result", "subresult", "direction", "strength", "detection_reason"):
            row[key] = optional(row, key)
        row["repetition"] = 1
        row["elapsed_ns"] = None
        records.append(row)
    unique(records, lambda row: (row["target_id"], row["query_id"]))
    if len(records) != 875 or sum(row["primary"] for row in records) != 700:
        raise Blocked("frozen RQ1 cohort is incomplete")
    annotate_rq1(records)
    published = unique(rows(FROZEN / "rq1/tables/RQ1_CLASSIFICATION.tsv"),
                       lambda row: (row["target_id"], row["query_id"]))
    if len(published) != 700 or any(published[row["target_id"], row["query_id"]]["classification"] != row["classification"]
                                   for row in records if row["primary"]):
        raise Blocked("RQ1 classifications disagree with the reviewed reference")
    return records


def compare_queries(observed, reference):
    expected = unique(reference, lambda row: (row["target_id"], row["query_id"]))
    differences, models, keys = [], [], set()
    for row in observed:
        key = row["target_id"], row["query_id"]
        attempt = (*key, row["repetition"])
        if attempt in keys:
            raise ValueError(f"duplicate query attempt: {attempt}")
        keys.add(attempt)
        old = expected.get(key)
        if old is None:
            differences.append({"key": attempt, "unexpected": True})
            continue
        changes = {field: {"reference": old[field], "observed": row[field]}
                   for field in COMPARISON_FIELDS if row[field] != old[field]}
        if changes:
            differences.append({"key": attempt, "fields": changes})
        if row["artifact_sha256"] != old["artifact_sha256"]:
            models.append({"key": attempt, "reference": old["artifact_sha256"], "observed": row["artifact_sha256"]})
    return {"query_differences": differences, "model_digest_differences": models}


def frozen_baseline(name):
    path = FROZEN / "rq2" / name
    files = (path / "evaluation" if name == "mirilli" else path)
    source = rows(files / "RQ3_CLASSIFICATION.tsv")
    cells = []
    if name == "pincer":
        by_key = unique(source, lambda row: (row["test_name"], row["property"], row["tool"]))
        projects = sorted({key[0] for key in by_key})
        if len(by_key) != len(projects) * 4:
            raise Blocked("Pincer classified cohort is incomplete")
        for project in projects:
            for prop in ("DF", "UAF"):
                a, b = (by_key[project, prop, t] for t in ("CQPL", "Pincer"))
                cells.append(cell(project, prop, a["oracle_positive"], a["prediction"], b["prediction"], True, "COMPLETED"))
                if b["classification"] != cells[-1]["baseline_classification"]:
                    raise Blocked("Pincer reviewed classification differs")
    else:
        for row in source:
            if name == "rusty":
                if row["mode"] != "fine":
                    continue
                keys = ("project", "oracle", "CQPL", "RUSTY")
                paired, status = binary(row["paired"]), row["status"]
            elif name == "mirilli":
                keys = ("test_name", "oracle_positive", "cqpl_positive", "mirilli_confirmed_positive")
                paired, status = binary(row["paired_eligible"]), row["status"]
            else:
                keys = ("project", "oracle_positive", "cqpl_positive", "ffichecker_positive")
                paired, status = True, "COMPLETED"
            project, truth, cqpl, baseline = (row[key] for key in keys)
            cells.append(cell(project, row["property"], truth, cqpl, baseline, paired, status))
            published_key = {"rusty": "RUSTY_classification", "ffichecker": "ffichecker_classification"}.get(name)
            if paired and published_key and row[published_key] != cells[-1]["baseline_classification"]:
                raise Blocked(f"{name}: reviewed classification differs for {project}/{row['property']}")
    unique(cells, lambda row: (row["target_id"], row["property"]))
    return cells


def cell(target, prop, truth, cqpl, baseline, paired, status):
    truth, cqpl, baseline = map(binary, (truth, cqpl, baseline))
    if paired and None in (truth, cqpl, baseline):
        raise ValueError(f"paired cell lacks prediction or label: {target}/{prop}")
    return {"target_id": target, "family": target.split("/")[0], "property": prop, "ground_truth": truth,
            "cqpl_prediction": cqpl, "baseline_prediction": baseline, "paired": paired, "baseline_status": status,
            "cqpl_classification": classify(truth, cqpl) if paired else None,
            "baseline_classification": classify(truth, baseline) if paired else None}


def percentage(a, b):
    return Decimal(100 * a) / b if b else None


def metrics(classifications):
    counts = Counter(x for x in classifications if x is not None)
    tp, fp, tn, fn = (counts[key] for key in ("TP", "FP", "TN", "FN"))
    return (tp, fp, tn, fn, percentage(tp, tp + fp), percentage(tp, tp + fn),
            percentage(tp + tn, tp + fp + tn + fn), percentage(2 * tp, 2 * tp + fp + fn))


def rq1_tables(records, schema, evaluable_only=False):
    records = [r for r in records if r["primary"] and r["repetition"] == 1]
    columns = [[r for r in records if r["property"] == prop] for prop in ("ML", "DF", "UAF", "AM")] + [records]
    values = [metrics(r["classification"] for r in column)
              if column and (evaluable_only or all(r["classification"] is not None for r in column)) else (None,) * 8
              for column in columns]
    yield "rq1_metrics", [[label, *values_at] for label, values_at in zip(schema["metrics_order"], zip(*values))]
    labels = ["ML", "DF", "UAF", "AM", "Total"]
    coverage = [[label, len(column), sum(r["classification"] is not None for r in column)]
                for label, column in zip(labels, columns)]
    yield "rq1_coverage", coverage
    yield "rq1_per_property", [[name, *metric] for name, metric in zip(labels[:-1], values[:-1])]
    yield "rq1_global_micro", [["Total", *values[-1]]]


def rq2_tables(bundle, schema):
    runtime = []
    for name in schema["baseline_order"]:
        if name not in bundle["baselines"]:
            continue
        cells = bundle["baselines"][name]
        # Reports use one complete scientific observation. Additional repetitions
        # remain canonical records and contribute only to compatible timing medians.
        cells = [r for r in cells if r.get("repetition", 1) == 1]
        by_property, by_family = [], []
        labels = ("CQPL", TOOLS[name])
        for prop in schema["property_order_by_baseline"][name]:
            cohort = [r for r in cells if prop == "Overall" or r["property"] == prop]
            for role, label in zip(("cqpl", "baseline"), labels):
                by_property.append([prop, label, *metrics(r[f"{role}_classification"] for r in cohort)])
        for key, family in FAMILIES.items():
            cohort = [r for r in cells if r["family"] == key]
            if cohort:
                paired = len({r["target_id"] for r in cohort if r["paired"]})
                available = len({r["target_id"] for r in cohort})
                for role, label in zip(("cqpl", "baseline"), labels):
                    by_family.append([family, paired, available, label, *metrics(r[f"{role}_classification"] for r in cohort)])
        if name == "mirilli":
            cohort = [r for r in cells if r["family"] != "a-code_full_rust"]
            if cohort:
                paired = len({r["target_id"] for r in cohort if r["paired"]})
                available = len({r["target_id"] for r in cohort})
                for role, label in zip(("cqpl", "baseline"), labels):
                    by_family.append(["All FFI", paired, available, label,
                                      *metrics(r[f"{role}_classification"] for r in cohort)])
        yield f"rq2_{name}_by_property", by_property
        yield f"rq2_{name}_by_family", by_family
        paired_projects = {r["target_id"] for r in cells if r["paired"]}
        candidates = bundle.get("paired_times", {}).get(name)
        timed = ([row for row in candidates if row.get("directly_comparable") is True]
                 if candidates is not None else None)
        per_tool = [None, None] if not timed else [sum(Decimal(row[key]) / 10**9 for row in timed)
                                                    for key in ("cqpl_ns", "baseline_ns")]
        for label, elapsed in zip(labels, per_tool):
            runtime.append([TOOLS[name], label, len(paired_projects),
                            len(timed) if timed is not None else None,
                            len(paired_projects) - len(timed) if timed is not None else None, elapsed])
    if runtime:
        yield "rq2_runtime", runtime
    for name, table in bundle.get("external", {}).items():
        yield f"rq2_rusty_external_{name}", table
    if "external" in bundle:
        yield "rq2_rusty_external_ds", external_paper_table(bundle["external"], bundle["external_queries"])



def dataset_coverage(rq, bundle):
    """Report expected and evaluated cells with explicit denominators by source."""
    def aggregate(origins, records, target, is_evaluable):
        buckets = {}
        for record in records:
            name = record[target]
            key = origins[name], FAMILIES[name.split("/")[0]], record["property"]
            counts = buckets.setdefault(key, [0, 0])
            counts[0] += 1
            counts[1] += is_evaluable(record)
        return [[*key, *counts] for key, counts in sorted(buckets.items())]

    if rq == "rq1":
        scope = [r for r in bundle["queries"] if r["primary"] and r["repetition"] == 1]
        yield "rq1_dataset_coverage", aggregate(bundle["origins"], scope, "target_id",
                                               lambda r: r["classification"] is not None)
        groups = {}
        for row in scope:
            groups.setdefault(FAMILIES[row["target_id"].split("/")[0]], []).append(row)
        yield "rq1_dataset_by_family", [
            [family, len(records), sum(r["classification"] is not None for r in records),
             *metrics(r["classification"] for r in records)] for family, records in groups.items()]
    if rq == "rq2":
        result = []
        for tool, records in bundle["baselines"].items():
            scope = [r for r in records if r["repetition"] == 1]
            result.extend([[TOOLS[tool], *row] for row in aggregate(
                bundle["origins"], scope, "target_id", lambda r: r["paired"])])
        yield "rq2_dataset_coverage", result

def external_paper_table(external, queries):
    """Summarize author labels and reported warnings, using primary CQPL verdicts."""
    annotations, warnings = {}, {}
    for case, _, _, prop, _ in external["annotations"]:
        annotations.setdefault(case, Counter())["ML" if prop == "LEAK" else prop] += 1
    kinds = {"Memory Leak": "ML", "Double Free": "DF", "Use-After-Free": "UAF",
             "Undefined Behavior": "UB", "Null Pointer": "NPD"}
    for case, tool, _, _, _, text, _ in external["diagnostics"]:
        if tool == "RUSTY":
            match = re.match(r"^(Memory Leak|Double Free|Use-After-Free|Undefined Behavior|Null Pointer) at ", text.strip())
            if match:
                warnings.setdefault(case, set()).add(kinds[match.group(1)])
    primary = {"ML": "ML", "LEAK": "ML", "DF_NORMAL": "DF", "UAF": "UAF", "ALLOC_MISMATCH": "AM"}
    results = unique((r for r in queries if r["query_id"] in primary),
                     lambda r: (r.get("target_id", r.get("case_id")), r["query_id"]))
    table = []
    coverage = sorted(external["coverage"], key=lambda row: row[0])
    for case, _, cqpl_complete, _, rusty_complete, _ in coverage:
        counts = annotations.get(case, Counter())
        order = [p for p in ("UB", "DF", "UAF", "ML", "NPD") if counts[p]]
        original = ", ".join(p + (f" (x{counts[p]})" if counts[p] > 1 else "") for p in order) or "None"
        def ordered(found, preferred):
            return ", ".join(p for p in dict.fromkeys([*preferred, "UB", "ML", "DF", "UAF", "AM", "NPD"]) if p in found) or "None"
        rusty = ordered(warnings.get(case, set()), order) if rusty_complete else "N/E"
        found, valid = set(), True
        case_queries = [r for (c, _), r in results.items() if c == case]
        if {primary[r["query_id"]] for r in case_queries} != {"ML", "DF", "UAF", "AM"}:
            valid = False
        for row in case_queries:
            if row["execution_status"] != "OK" or row["finding_count"] is None:
                valid = False
                continue
            positive, _ = detection(row["result"], row["subresult"], int(row["finding_count"]))
            if positive is None:
                valid = False
            elif positive:
                found.add(primary[row["query_id"]])
        cqpl = ordered(found, ["AM" if p == "UB" else p for p in order]) if cqpl_complete and valid else "N/E"
        table.append([case, original, rusty, cqpl])
    total = len(coverage)
    table.append(["Completed", f"{total} benchmarks", f"{sum(bool(r[4]) for r in coverage)}/{total}",
                  f"{sum(bool(r[2]) for r in coverage)}/{total}"])
    return table


def external_annotations(selected=None):
    source = ROOT / "evaluation/rq2/rusty-external/metadata/RUSTY_ANNOTATED_BUGS.tsv"
    result = [[row["case_id"], row["annotation_id"], row["original_annotation_line"],
               row["author_property"], f"{source.relative_to(ROOT)}:{line} ({row['annotation_location']})"]
              for line, row in enumerate(rows(source), 2)
              if selected is None or row["case_id"] in selected]
    return sorted(result, key=lambda row: row[0])


def frozen_external(archive):
    paired = FROZEN / "rq2/rusty-external/paired"
    annotations = external_annotations()
    coverage = [[row["case_id"], row["CQPL_status"], row["CQPL_complete"] == "yes",
                 row["RUSTY_status"], row["RUSTY_complete"] == "yes", row["paired"] == "yes"]
                for row in sorted(rows(paired / "tables/COVERAGE.csv", ","), key=lambda r: r["case_id"])]
    diagnostics = []
    with tarfile.open(archive, "r:gz") as stream:
        for row in rows(paired / "cqpl/ALL_FIVE_QUERY_RESULTS.tsv"):
            if row["execution_status"] != "OK":
                continue
            case, query_id = row["case_id"], row["query_id"]
            name = f"cqpl/runs/{case}/queries/{query_id}.explain.json"
            for i, finding in enumerate(json.loads(member(stream, name)).get("supporting_findings", []), 1):
                diagnostics.append([case, "CQPL", f"{query_id}/{i}", query_id, row["property"],
                                    finding["summary"], f"{name}#supporting_findings/{i-1}"])
        for case, *_ in coverage:
            name = f"rusty/cases/{case}/output/warnings.txt"
            for i, warning in enumerate(member(stream, name).decode().splitlines(), 1):
                if warning.strip():
                    diagnostics.append([case, "RUSTY", str(i), None, None, warning, f"{name}:{i}"])
    diagnostics.sort(key=lambda row: (row[0], row[1]))
    return {"annotations": annotations, "diagnostics": diagnostics, "coverage": coverage}


def frozen_external_queries():
    return rows(FROZEN / "rq2/rusty-external/paired/cqpl/ALL_FIVE_QUERY_RESULTS.tsv")


def frozen_rq3(archive):
    projects = load(RQ3_INPUTS)["projects"]
    records = [{"target_id": r["project"], "query_id": r["query"], "repetition": 1,
                "execution_status": "OK", "result": r["result"], "subresult": r["subresult"],
                "direction": None, "strength": r["strength"], "finding_count": int(r["findings"])}
               for r in rows(FROZEN / "rq3/RQ3_RESULTS.tsv")]
    unique(records, lambda row: (row["target_id"], row["query_id"]))
    if len(records) != 45:
        raise Blocked("frozen RQ3 has an incomplete result inventory")
    reviews = []
    if archive:
        with tarfile.open(archive, "r:gz") as stream:
            reviews = match_rq3_reviews(records, lambda row: member(stream,
                f"postfix/campaign/projects/{row['target_id']}/queries/{row['query_id']}.explain.json"))
    return {"queries": records, "timings": [], "reviews": reviews,
            "review_lineage": {"path": str(REVIEW), "sha256": sha(REVIEW)}}


REVIEW = FROZEN / "rq3/historical/november/TABLE5_COMPARISON_21.tsv"


def match_rq3_reviews(records, read_explanation):
    """Reuse the archived Table 5 comparator's unique-witness criterion."""
    reviewed = unique(rows(REVIEW), lambda row: row["source_error_id"])
    by_project = {}
    for row in reviewed.values():
        if row["status"] == "PASS":
            by_project.setdefault(row["crate_id"], []).append(row)
    matches = []
    for row in records:
        project = row["target_id"]
        if row["query_id"] != "LEAK" or row["execution_status"] != "OK" or project not in by_project:
            continue
        data = read_explanation(row)
        digest = hashlib.sha256(data).hexdigest()
        explanation = json.loads(data)
        findings = explanation.get("supporting_findings", [])
        claimed = set()
        for label in by_project[project]:
            if (row["result"], row["subresult"]) != (label["baseline_query_verdict"], label["baseline_query_subresult"]):
                continue
            candidates = [(i, f) for i, f in enumerate(findings)
                          if f.get("allocation") == label["source_allocation_identity"]
                          and f.get("kind") == label["baseline_supporting_finding"]]
            if len(candidates) != 1:
                continue
            index, finding = candidates[0]
            witness = json.dumps(finding.get("witness_path", []), sort_keys=True, separators=(",", ":"))
            if witness != label["baseline_witness_json"] or index in claimed:
                continue
            matches.append({"target_id": project, "query_id": "LEAK", "repetition": row["repetition"],
                            "finding_index": index, "review_id": label["source_error_id"],
                            "disposition": "confirmed_issue", "explanation_sha256": digest,
                            "reviewed_explanation_sha256": label["raw_explanation_sha256"]})
            claimed.add(index)
    index = load(FROZEN / "SOURCES.json")
    for row in records:
        for review in load(ROOT / "evaluation/rq3/manual-reviews.json"):
            if (review["source_sha256"] != index["paper_tables"]["sha256"]
                    or review["historical_archive_sha256"] != index["off_git_archives"]["rq3"]["sha256"]):
                raise Blocked("RQ3 manual review provenance differs from the frozen evidence index")
            if (row["target_id"], row["query_id"], row["execution_status"], row["result"],
                    row["subresult"], row.get("finding_count")) != (
                    review["target_id"], review["query_id"], "OK", review["result"],
                    review["subresult"], review["finding_count"]):
                continue
            digest = hashlib.sha256(read_explanation(row)).hexdigest()
            if digest == review["explanation_sha256"]:
                matches.append({**review, "repetition": row["repetition"], "finding_index": 0})
    return matches


def rq3_tables(bundle, schema):
    records = unique((r for r in bundle["queries"] if r["repetition"] == 1),
                     lambda row: (row["target_id"], row["query_id"]))
    outcomes, sizes = [], []
    for name in schema["rq3_project_order"]:
        if not any(key[0] == name for key in records):
            continue
        for query in schema["rq3_query_order"]:
            row = records.get((name, query))
            if row is None:
                continue
            count = row["finding_count"]
            labels = [r for r in bundle["reviews"] if (r["target_id"], r["query_id"], r["repetition"]) == (name, query, 1)]
            confirmed = sum(r["disposition"] == "confirmed_issue" for r in labels)
            false_alarms = sum(r["disposition"] == "false_alarm" for r in labels)
            if row["execution_status"] != "OK":
                review = "unavailable"
            elif not count:
                review = "none"
            elif len(labels) == count:
                review = "reviewed"
            else:
                review = "partial" if labels else "unreviewed"
            outcomes.append([name, query, row["subresult"], count,
                             confirmed if confirmed or review == "reviewed" else None,
                             false_alarms if false_alarms or review == "reviewed" else None, review])
        attempts = [t for t in bundle["timings"] if t["target_id"] == name and t.get("complete")
                    and t["complete_elapsed_ns"] is not None]
        time = Decimal(median(t["complete_elapsed_ns"] for t in attempts)) / 10**9 if attempts else None
        sizes.append([name, time])
    yield "rq3_query_outcomes", outcomes
    yield "rq3_project_runtime", sizes
    yield "rq3_realworld", rq3_realworld_rows(outcomes, sizes, schema)


def rq3_realworld_rows(outcomes, sizes, schema):
    """Project the detailed, evidence-qualified RQ3 tables into paper order."""
    by_query = {(r[0], r[1]): r for r in outcomes}
    by_size = {r[0]: r for r in sizes}
    result = []
    for project in schema["rq3_paper_projects"]:
        name = project["project"]
        if name not in by_size:
            continue
        size = by_size[name]
        elapsed = size[1].quantize(Decimal('0.01'), rounding=ROUND_HALF_EVEN) if size[1] is not None else None
        for query in schema["rq3_query_order"]:
            row = by_query.get((name, query))
            if row is not None:
                result.append([name, elapsed, schema["rq3_paper_queries"][query], *row[2:6]])
    return result


def display(value, missing=""):
    if value is None:
        return missing
    if isinstance(value, bool):
        return str(value).lower()
    if isinstance(value, Decimal):
        return f"{value.quantize(Decimal('0.01'), rounding=ROUND_HALF_EVEN):.2f}"
    return str(value)


def render_table(output, name, headers, table, timing=False):
    if any(len(row) != len(headers) for row in table):
        raise ValueError(f"invalid row width for {name}")
    def format_value(value, missing=""):
        return f"{value:.6f}" if timing and isinstance(value, Decimal) else display(value, missing)

    values = [[float(v) if isinstance(v, Decimal) else v for v in row] for row in table]
    save(output / f"{name}.json", {"columns": headers, "rows": values})
    with (output / f"{name}.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(headers)
        writer.writerows([format_value(value) for value in row] for row in table)
    markdown = lambda s: s.replace("\\", "\\\\").replace("|", "\\|").replace("\n", "<br>")
    md_row = lambda row: "| " + " | ".join(markdown(format_value(value, "—")) for value in row) + " |"
    (output / f"{name}.md").write_text("\n".join([md_row(headers), md_row(["---"] * len(headers)),
                                                    *map(md_row, table)]) + "\n", encoding="utf-8")
    escape = {"\\": r"\textbackslash{}", "&": r"\&", "%": r"\%", "$": r"\$", "_": r"\_", "#": r"\#",
              "{": r"\{", "}": r"\}", "~": r"\textasciitilde{}", "^": r"\textasciicircum{}", "\n": " "}
    tex_row = lambda row: " & ".join("".join(escape.get(c, c) for c in format_value(value, "--")) for value in row) + r" \\"
    if name == "rq3_realworld":
        config = {p["project"]: p for p in load(SCHEMA)["rq3_paper_projects"]}
        escaped = lambda value: "".join(escape.get(c, c) for c in format_value(value, "--"))
        tex = [r"\begin{table*}[t]", r"\centering", r"\scriptsize", r"\setlength{\tabcolsep}{5pt}",
               r"\renewcommand{\arraystretch}{0.95}", r"\begin{tabular}{@{}llcrrr@{}}", r"\toprule",
               r"\textbf{Project Name} & \textbf{Query executed} & \textbf{CQPL Assessment} & \textbf{Findings} & \textbf{Actual Issues} & \textbf{False Alarms} \\",
               r"\midrule"]
        previous = None
        counts = Counter(row[0] for row in table)
        for row in table:
            project, elapsed, query, assessment, findings, actual, false = row
            if project != previous:
                if previous is not None:
                    tex.append(r"\midrule")
                info = config[project]
                cell = (r"\multirow{" + str(counts[project]) + r"}{*}{%" + "\n"
                        + r"    \shortstack[l]{%" + "\n"
                        + "        " + escaped(info.get("display", project)) + r"~\cite{" + info["citation"] + r"}\\" + "\n"
                        + "        Time: " + escaped(elapsed) + (r"\,s" if elapsed is not None else "") + "\n"
                        + r"    }%" + "\n" + "}")
            else:
                cell = ""
            assess = r"\texttt{" + escaped(assessment) + "}" if assessment is not None else "--"
            tex.append(" & ".join([cell, escaped(query), assess, escaped(findings), escaped(actual), escaped(false)]) + r" \\")
            previous = project
        tex.extend([r"\bottomrule", r"\end{tabular}", r"\end{table*}"])
    elif name == "rq2_rusty_external_ds":
        def paper_cell(value):
            escaped = "".join(escape.get(c, c) for c in format_value(value))
            return escaped
        paper_rows = []
        for row in table:
            cells = [paper_cell(value) for value in row]
            if row[0] != "Completed":
                cells[0] = r"\texttt{" + cells[0] + "}"
            else:
                paper_rows.append(r"\midrule")
            paper_rows.append(" & ".join(cells) + r" \\")
        tex = [r"\begin{table}", r"\centering", r"\caption{External RUSTY benchmark comparison.}",
               r"\label{tab:rusty_external}", r"\begin{tabular}{llll}", r"\toprule", tex_row(headers),
               r"\midrule", *paper_rows, r"\bottomrule", r"\end{tabular}", r"\end{table}"]
    elif timing:
        widths = [r"p{0.15\linewidth}" if header == "Project" else
                  r"p{0.08\linewidth}" if header in ("Protocol", "Status", "Interval") else
                  r"p{0.055\linewidth}" for header in headers]
        tex = [r"\begin{landscape}", r"\begingroup", r"\scriptsize", r"\setlength{\tabcolsep}{2pt}",
               r"\begin{longtable}{@{}" + "".join(widths) + "@{}}", r"\hline",
               tex_row(headers), r"\hline", r"\endhead", *map(tex_row, table),
               r"\hline", r"\end{longtable}", r"\endgroup", r"\end{landscape}"]
    else:
        tex = [r"\begin{tabular}{" + "l" * len(headers) + "}", r"\hline", tex_row(headers), r"\hline",
               *map(tex_row, table), r"\hline", r"\end{tabular}"]
    (output / f"{name}.tex").write_text("\n".join(tex) + "\n", encoding="utf-8")


def render(output, bundles):
    schema = load(SCHEMA)
    columns = {table["filename"]: table["columns"] for table in schema["tables"]}
    for name in TOOLS:
        for section in ("property", "family"):
            pattern = "rq2_{baseline}_by_" + section
            columns[pattern.format(baseline=name)] = columns[pattern]
    for rq, bundle in bundles.items():
        tables = {"rq1": lambda: rq1_tables(bundle["queries"], schema, bool(bundle.get("origins"))), "rq2": lambda: rq2_tables(bundle, schema),
                  "rq3": lambda: rq3_tables(bundle, schema)}[rq]()
        if "origins" in bundle:
            tables = (*tables, *dataset_coverage(rq, bundle))
        for stem, table in tables:
            render_table(output, stem, columns[stem], table)
            if stem == "rq1_metrics":
                paper_table(output, table, bundle["queries"], display)
        if rq == "rq1":
            timing_reports(output, bundle, render_table)
        elif rq == "rq3":
            protocol = bundle["timing_protocol"]
            (output / "rq3_timing_boundary.md").write_text(
                f"Timing protocol `{protocol}`. Runtime is the median of successful complete project "
                "attempts under that protocol. See the evaluation timing audit for boundaries.\n",
                encoding="utf-8")
        elif rq == "rq2" and "timing_execution_counts" in bundle:
            report_rq2_timing_evidence(output, bundle)


def report_rq2_timing_evidence(output, bundle):
    """Expose paired raw boundaries without implying a common runtime metric."""
    protocol = bundle["timing_protocol"]
    paired = [[protocol, TOOLS[name], row["target_id"], ", ".join(row["properties"]),
               Decimal(str(row["cqpl_ns"])) / 10**9, Decimal(str(row["baseline_ns"])) / 10**9]
              for name, candidates in bundle["paired_times"].items() for row in candidates]
    render_table(output, "rq2_timing_paired_receipts",
                 ["Protocol", "Baseline", "Project", "Properties", "CQPL median seconds",
                  "Docker median seconds"], paired)
    counts = [[TOOLS[name], status, count]
              for name, statuses in bundle["timing_execution_counts"].items()
              for status, count in sorted(statuses.items())]
    external = bundle.get("external_timings", [])
    for tool, key in (("External CQPL", "cqpl_status"), ("External RUSTY", "baseline_status")):
        counts.extend([tool, status, count] for status, count in sorted(Counter(r[key] for r in external).items()))
    render_table(output, "rq2_timing_execution_counts", ["Tool", "Status", "Attempts"], counts)
    (output / "rq2_timing_boundaries.md").write_text(
        f"# RQ2 timing boundaries\n\nProtocol `{protocol}`. "
        "Matched internal receipts use complete property scope and successful paired repetitions. "
        "CQPL charges one shared model export and the matched primary checker invocations. "
        "Baseline receipts include Docker startup, teardown and any in-container preparation. "
        "These different boundaries preclude a common runtime aggregate. "
        "External RUSTY and CQPL per-case receipts are in the sealed RQ2 records. "
        "The external diagnostic tables remain unchanged.\n", encoding="utf-8")


def compare_rq3(observed, reference):
    expected = unique(reference, lambda r: (r["target_id"], r["query_id"]))
    differences = []
    for row in observed:
        key = row["target_id"], row["query_id"]
        old = expected[key]
        changes = {field: {"reference": old[field], "observed": row[field]}
                   for field in ("execution_status", "result", "subresult", "strength", "finding_count")
                   if old[field] != row[field]}
        if changes:
            differences.append({"key": [*key, row["repetition"]], "fields": changes})
    return differences
