#!/usr/bin/env python3
import argparse
import csv
import json
from pathlib import Path

BASE = Path("/mnt/wsx-storage/af/cqpl-nine-fresh/20261015T115923Z-1240770")
QUERIES = ["ALLOC_MISMATCH", "DF_FULL", "DF_NORMAL", "LEAK", "UAF"]

def stable(value):
    if isinstance(value, dict):
        return {k: stable(v) for k, v in value.items() if k not in {"query_file", "generated_at", "timestamp"}}
    if isinstance(value, list):
        return [stable(v) for v in value]
    return value

parser = argparse.ArgumentParser()
parser.add_argument("candidate_results", type=Path)
parser.add_argument("--output", type=Path, required=True)
args = parser.parse_args()
rows = []
for baseline_project in sorted((BASE / "projects").iterdir()):
    for query in QUERIES:
        before_path = baseline_project / "queries" / f"{query}.json"
        before_explain_path = baseline_project / "queries" / f"{query}.explain.json"
        after_path = args.candidate_results / "projects" / baseline_project.name / "queries" / f"{query}.json"
        after_explain_path = args.candidate_results / "projects" / baseline_project.name / "queries" / f"{query}.explain.json"
        row = {"project": baseline_project.name, "query": query}
        if not after_path.is_file() or not after_explain_path.is_file():
            row.update(status="MISSING", regression_status="FAIL")
            rows.append(row)
            continue
        before = json.loads(before_path.read_text())
        after = json.loads(after_path.read_text())
        before_explain = json.loads(before_explain_path.read_text())
        after_explain = json.loads(after_explain_path.read_text())
        before_assessment = before["assessment"]
        after_assessment = after["assessment"]
        before_findings = before_explain.get("supporting_findings", [])
        after_findings = after_explain.get("supporting_findings", [])
        row.update(
            status="OK",
            before_result=before["result"], after_result=after["result"],
            before_subresult=before_assessment["subresult"], after_subresult=after_assessment["subresult"],
            before_direction=before_assessment.get("direction", ""), after_direction=after_assessment.get("direction", ""),
            before_strength=before_assessment.get("strength", ""), after_strength=after_assessment.get("strength", ""),
            before_findings=len(before_findings), after_findings=len(after_findings),
            assessment_equal="YES" if stable(before_assessment) == stable(after_assessment) else "NO",
            findings_equal="YES" if stable(before_findings) == stable(after_findings) else "NO",
            certificates_equal="YES" if stable(before_explain.get("diagnostic_certificates", [])) == stable(after_explain.get("diagnostic_certificates", [])) else "NO",
            witnesses_equal="YES" if stable(before_explain.get("witnesses", [])) == stable(after_explain.get("witnesses", [])) else "NO",
        )
        row["regression_status"] = "PASS" if all(row[key] == "YES" for key in (
            "assessment_equal", "findings_equal", "certificates_equal", "witnesses_equal"
        )) else "FAIL"
        rows.append(row)

assert len(rows) == 45, len(rows)
fields = ["project", "query", "status", "before_result", "after_result", "before_subresult", "after_subresult",
          "before_direction", "after_direction", "before_strength", "after_strength", "before_findings", "after_findings",
          "assessment_equal", "findings_equal", "certificates_equal", "witnesses_equal", "regression_status"]
with args.output.open("w", newline="") as handle:
    writer = csv.DictWriter(handle, fieldnames=fields, delimiter="\t", lineterminator="\n", extrasaction="ignore")
    writer.writeheader()
    writer.writerows(rows)
failures = [row for row in rows if row["regression_status"] != "PASS"]
print(json.dumps({"queries": len(rows), "pass": len(rows) - len(failures), "fail": len(failures)}, indent=2))
raise SystemExit(1 if failures else 0)
