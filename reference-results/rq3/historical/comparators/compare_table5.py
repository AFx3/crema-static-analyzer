#!/usr/bin/env python3
import argparse
import csv
import json
from pathlib import Path

DEFAULT_GOLDEN = Path("/mnt/wsx-storage/af/RQ1_FP_REDUCTION/TABLE5_GOLDEN_BASELINE.tsv")

def stable_json(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":"))

parser = argparse.ArgumentParser()
parser.add_argument("candidate_results", type=Path)
parser.add_argument("--golden", type=Path, default=DEFAULT_GOLDEN)
parser.add_argument("--output", type=Path, required=True)
args = parser.parse_args()
with args.golden.open(newline="") as handle:
    golden = list(csv.DictReader(handle, delimiter="\t"))
assert len(golden) == 21, len(golden)

documents = {}
rows = []
for expected in golden:
    project = expected["crate_id"]
    if project not in documents:
        path = args.candidate_results / "projects" / project / "queries/LEAK.explain.json"
        documents[project] = json.loads(path.read_text()) if path.is_file() else None
    doc = documents[project]
    row = dict(expected)
    if doc is None:
        row.update(candidate_result="", candidate_subresult="", candidate_match_count="0", status="MISSING")
        rows.append(row)
        continue
    matching = [finding for finding in doc.get("supporting_findings", []) if
                finding.get("allocation") == expected["source_allocation_identity"] and
                finding.get("kind") == expected["baseline_supporting_finding"]]
    witness_matches = [finding for finding in matching if stable_json(finding.get("witness_path", [])) == expected["baseline_witness_json"]]
    assessment = doc.get("assessment", {})
    row.update(
        candidate_result=doc.get("result", ""),
        candidate_subresult=assessment.get("subresult", ""),
        candidate_match_count=str(len(matching)),
        allocation_identity_preserved="YES" if matching else "NO",
        source_error_kind_preserved="YES" if matching else "NO",
        semantic_witness_preserved="YES" if witness_matches else "NO",
    )
    row["status"] = "PASS" if (
        row["candidate_result"] == expected["baseline_query_verdict"] and
        row["candidate_subresult"] == expected["baseline_query_subresult"] and
        len(matching) == 1 and len(witness_matches) == 1
    ) else "FAIL"
    rows.append(row)

fields = list(golden[0]) + ["candidate_result", "candidate_subresult", "candidate_match_count",
          "allocation_identity_preserved", "source_error_kind_preserved", "semantic_witness_preserved", "status"]
with args.output.open("w", newline="") as handle:
    writer = csv.DictWriter(handle, fieldnames=fields, delimiter="\t", lineterminator="\n", extrasaction="ignore")
    writer.writeheader()
    writer.writerows(rows)
failures = [row for row in rows if row["status"] != "PASS"]
print(json.dumps({"table5_real_errors": len(rows), "preserved": len(rows) - len(failures), "regressed": len(failures)}, indent=2))
raise SystemExit(1 if failures else 0)
