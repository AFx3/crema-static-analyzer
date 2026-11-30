"""Additive RQ1 paper and timing outputs derived from canonical records."""
from collections import defaultdict
from decimal import Decimal
from statistics import median

from evaluation.run_io import LEGACY_TIMING_PROTOCOL, TIMING_PROTOCOL


def paper_table(output, numbers, records, display):
    primary = [r for r in records if r["primary"] and r["repetition"] == 1]
    projects = len({r["target_id"] for r in primary})
    fn_note = " (always $0$)" if all(v == 0 for v in numbers[3][1:]) else ""
    lines = [
        r"\begin{table*}[htbp]",
        rf"\caption{{CQPL performance over ${projects}$ Rust and Rust/C FFI",
        rf"test projects, with ${len(primary)}$ project--property observations.\\",
        rf"{{\texttt{{FP}}: False Positives, \texttt{{FN}}: False Negatives{fn_note},",
        r"\texttt{TP}: True Positives, \texttt{TN}: True Negatives.}",
        r"Double-free results refer to normal--path assessment.",
        r"The \textbf{Total} column reports aggregated results.}",
        r"\centering", r"\scriptsize", r"\setlength{\tabcolsep}{4pt}",
        r"\renewcommand{\arraystretch}{1.1}", "",
        r"\begin{tabular}{@{}llrrrrr@{}}", r"    \toprule",
        r"    \textbf{Metric} & & \textbf{Memory Leak} & \textbf{Double Free}",
        r"    & \textbf{Use-After-Free} & \textbf{Allocator Mismatch} & \textbf{Total} \\",
        r"    \midrule", "",
    ]
    for label, *values in numbers[:4]:
        if label == "FN" and fn_note:
            continue
        cells = [display(v, "--") for v in values]
        cells[-1] = r"\textbf{" + cells[-1] + "}"
        lines.append("    " + " & ".join([label, "--" if label == "FN" else "", *cells]) + r" \\")
    lines += ["", r"    \midrule", ""]
    formulas = (r"\frac{TP}{TP + FP}", r"\frac{TP}{TP + FN}",
                r"\frac{TP + TN}{TP + TN + FP + FN}", r"\frac{TP}{TP + 0.5(FP + FN)}")
    for (label, *values), formula, spacing in zip(numbers[4:], formulas, (2, 2, 3, 2)):
        lines += [f"    {'F1-score' if label == 'F1' else label} &", rf"    $\displaystyle {formula}$ &"]
        for index, value in enumerate(values):
            number = ("100" if value == 100 else display(value)).replace(".", "{.}")
            percent = number + r"\,\%"
            cell = "--" if value is None else (
                rf"$\mathbf{{{percent}}}$" if index == 4 else f"${percent}$")
            lines.append(f"    {cell}" + (" &" if index < 4 else rf" \\[{spacing}ex]"))
        lines.append("")
    lines += [r"    \bottomrule", r"\end{tabular}", r"\label{tab:rq1_per_query}", r"\end{table*}", "%"]
    (output / "rq1_paper_exact.tex").write_text("\n".join(lines) + "\n", encoding="utf-8")


def seconds(value):
    return Decimal(str(value)) / 10**9 if value is not None else None


def summary(rows):
    valid = [elapsed for _, elapsed, status in rows if elapsed is not None and status == "OK"]
    return [len({target for target, _, _ in rows}), len(valid), len(rows) - len(valid),
            sum(status == "TIMEOUT" for _, _, status in rows),
            sum(status == "FAILED" for _, _, status in rows),
            sum(status in ("UNAVAILABLE", "NOT_RUN") for _, _, status in rows),
            *(map(seconds, (sum(valid), Decimal(sum(valid)) / len(valid), median(valid)))
              if valid else (None, None, None))]


def timing_reports(output, bundle, render_table):
    protocol = bundle.get("timing_protocol", LEGACY_TIMING_PROTOCOL)
    timings = {(t["target_id"], t["repetition"]): t for t in bundle["timings"]}
    groups = defaultdict(list)
    for row in bundle["queries"]:
        groups[row["target_id"], row["repetition"]].append(row)
    project_rows, query_rows = [], []
    all_stages, by_project, by_query = defaultdict(list), defaultdict(list), defaultdict(list)
    for (target, repetition), queries in sorted(groups.items()):
        attempt = timings.get((target, repetition), {})
        if attempt and attempt.get("timing_protocol", LEGACY_TIMING_PROTOCOL) != protocol:
            raise ValueError("mixed RQ1 timing protocols")
        producer = attempt.get("producer", {})
        build = attempt.get("subject_build") or {}
        diagnostic = next((q for q in queries if q["query_id"] == "DF_FULL"), {})
        primary_queries = [q for q in queries if q["primary"]]

        def status(duration, statuses):
            if any("TIMEOUT" in s for s in statuses):
                return "TIMEOUT"
            if any(s != "OK" for s in statuses):
                return "FAILED"
            return "OK" if duration is not None else "UNAVAILABLE"

        def query_status(query):
            execution = query.get("execution_status", "OK")
            return "NOT_RUN" if execution.startswith("PRODUCER_") else execution

        stages = {
            "input preparation": (attempt.get("input_preparation_ns"), []),
            "standalone subject build": (build.get("elapsed_ns"), [build["status"]] if build else []),
            "CREMA invocation": (producer.get("elapsed_ns"), [producer["status"]] if producer else []),
            "primary analysis": (attempt.get("primary_elapsed_ns"), [q.get("execution_status", "OK") for q in primary_queries]),
            "DF_FULL diagnostic": (diagnostic.get("elapsed_ns"),
                                   [query_status(diagnostic)] if diagnostic else []),
            "complete analysis": (attempt.get("complete_elapsed_ns"), [q.get("execution_status", "OK") for q in queries]),
        }
        if protocol == LEGACY_TIMING_PROTOCOL:
            stages["legacy input through CREMA"] = (producer.get("including_preparation_ns"),
                                                    [producer["status"]] if producer else [])
        for stage, (elapsed, statuses) in stages.items():
            outcome = "NOT_RUN" if statuses == ["NOT_RUN"] else status(elapsed, statuses)
            sample = (target, elapsed, outcome)
            all_stages[stage].append(sample)
            by_project[target, stage].append(sample)
            project_rows.append([protocol, target, repetition, stage, outcome, seconds(elapsed)] + [None] * 9)
        for query in queries:
            elapsed, outcome = query.get("elapsed_ns"), query.get("execution_status", "OK")
            measured_status = query_status(query)
            by_query[query["query_id"]].append((target, elapsed, measured_status if measured_status == "NOT_RUN"
                                               else status(elapsed, [measured_status])))
            query_rows.append([protocol, query["query_id"], target, repetition, outcome, seconds(elapsed)] + [None] * 9)

    for (target, stage), samples in by_project.items():
        project_rows.append([protocol, target, None, stage, "successful repetition statistics", None, *summary(samples)])
    stats = ["Projects", "Successful observations", "Excluded observations", "Timeouts", "Failures",
             "Unavailable", "Cumulative seconds", "Mean seconds", "Median seconds"]
    aggregate = [[protocol, stage, *summary(samples)] for stage, samples in all_stages.items()]
    families = defaultdict(list)
    for stage, samples in all_stages.items():
        for sample in samples:
            families[sample[0].split("/", 1)[0], stage].append(sample)
    render_table(output, "rq1_timing_by_family", ["Protocol", "Family", "Interval", *stats],
                 [[protocol, family, stage, *summary(samples)]
                  for (family, stage), samples in sorted(families.items())], timing=True)
    render_table(output, "rq1_timing_summary", ["Protocol", "Interval", *stats],
                 [row for row in aggregate if row[1] in ("primary analysis", "complete analysis")], timing=True)
    render_table(output, "rq1_timing_breakdown", ["Protocol", "Interval", *stats], aggregate, timing=True)
    render_table(output, "rq1_timing_per_project",
                 ["Protocol", "Project", "Repetition", "Interval", "Status", "Seconds",
                  *stats[:-1], "Project median seconds"],
                 project_rows, timing=True)
    for query, samples in sorted(by_query.items()):
        query_rows.append([protocol, query, None, None, "aggregate", None, *summary(samples)])
    render_table(output, "rq1_timing_per_query",
                 ["Protocol", "Query", "Project", "Repetition", "Status", "Seconds", *stats], query_rows, timing=True)
    boundary = {
        LEGACY_TIMING_PROTOCOL: "Primary and complete are historical wall spans from before input staging through "
        "query result validation. They include input staging, prebuild, integrity and runner work. CREMA, prebuild "
        "and queries also have independent subprocess receipts including log open and close.",
        TIMING_PROTOCOL: "Primary sums one complete CREMA invocation (including internal compilation) and the four "
        "primary checker invocations. Complete adds the independently measured DF_FULL invocation. "
        "Subprocess timings include launch, execution, required explanation writes and timeout cleanup.",
        "unmeasured": "Frozen records contain no measured timings.",
    }[protocol]
    (output / "rq1_output_index.md").write_text(
        "# RQ1 outputs\n\n"
        "- [Paper-exact LaTeX](rq1_paper_exact.tex) and [existing scientific tables](rq1_metrics.md)\n"
        + "".join(f"- [{name.replace('_', ' ')}](rq1_timing_{name}.md) "
                  f"([CSV](rq1_timing_{name}.csv), [LaTeX](rq1_timing_{name}.tex))\n"
                  for name in ("summary", "per_project", "per_query", "breakdown", "by_family"))
        + f"\nProtocol `{protocol}`. {boundary}\n\n"
        "Times are seconds. Aggregates use successful measured samples only. Excluded counts include failures, "
        "timeouts and unavailable measurements. Project medians use successful repetitions of that project. "
        "Intervals overlap across rows and should be read independently. "
        + ("Campaign-level monotonic runtime is unavailable for this protocol. "
           if protocol != TIMING_PROTOCOL else
           "Campaign-level runtime is recorded in [provenance](../provenance.json). ")
        + "The paper table requires booktabs. Timing LaTeX requires longtable and pdflscape.\n", encoding="utf-8")
