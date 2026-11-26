#!/usr/bin/env python3
"""Regenerate both evaluations and compare two execution artifacts. No review TSV."""
import argparse, csv, hashlib, json, re, subprocess, sys
from pathlib import Path
from generate_mirilli_rq3_operations import Archive, read_rows

REFERENCE='5b2a55d50c147894f79b28745ebbf81a7684229ad05bfeae7f35b5cfe5e744dd'
DIAGNOSTICS='ff6a591eb2f7e251f1afb627250e951261aa6f56d1b95eb95f8f99e66a19d1cc'
def sha(b): return hashlib.sha256(b).hexdigest()
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--reference',type=Path,required=True)
    p.add_argument('--replay',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args()
    if a.reference.resolve()==a.replay.resolve(): p.error('Use a separate replay run, not the reference itself')
    a.out.mkdir(parents=True,exist_ok=False)
    old,new=Archive(a.reference),Archive(a.replay)
    try:
        if sha(old.get('results.tsv'))!=REFERENCE: raise ValueError('Reference results mismatch')
        evaluator=Path(__file__).with_name('generate_mirilli_rq3_operations.py')
        for label,source in [('reference',a.reference),('replay',a.replay)]:
            subprocess.run([sys.executable,str(evaluator),'--run',str(source),'--out',str(a.out/label)],check=True)
        if sha((a.out/'reference/RQ3_AUTOMATIC_DIAGNOSTICS.tsv').read_bytes())!=DIAGNOSTICS: raise ValueError('Reference diagnostic mapping mismatch')
        rows=[{r['test_name']:r for r in read_rows(x.get('results.tsv'),'\t')} for x in (old,new)]
        if set(rows[0])!=set(rows[1]) or len(rows[0])!=175: raise ValueError('Different cohorts')
        if set(next(iter(rows[0].values())))!=set(next(iter(rows[1].values()))): raise ValueError('Different result schemas')
        fields=sorted(set(next(iter(rows[0].values())))-{'wall_seconds'})
        diffs=[]; snapshots=[]; unsupported=[]; bitcode=[]
        for n in sorted(rows[0]):
            for f in fields:
                if rows[0][n][f]!=rows[1][n][f]: diffs.append(dict(test_name=n,field=f,reference=rows[0][n][f],replay=rows[1][n][f]))
            for k in ('original','adapted'):
                path=f'cases/{n}/input_{k}.json'
                if json.loads(old.get(path))!=json.loads(new.get(path)): snapshots.append(dict(test_name=n,snapshot=k))
            if any(r[n]['status']=='UNSUPPORTED_REVIEW' for r in rows):
                path=f'cases/{n}/mirilli.stderr.log'
                def headers(x): return re.findall(r'^error: unsupported operation:.*$',x.get(path).decode(errors='replace'),re.M) if x.has(path) else []
                if not headers(old) or headers(old)!=headers(new): unsupported.append(n)
            path=f'cases/{n}/bitcode_inventory.json'
            def inventory(x): return sorted((b['source'],b['artifact'],b['sha256']) for b in json.loads(x.get(path))) if x.has(path) else []
            if inventory(old)!=inventory(new): bitcode.append(n)
        files=['RQ3_METRICS.csv','RQ3_END_TO_END.csv','RQ3_CLASSIFICATION.tsv','RQ3_COVERAGE.tsv','RQ3_EXCLUSIONS.tsv']
        equal={f:(a.out/'reference'/f).read_bytes()==(a.out/'replay'/f).read_bytes() for f in files}
        # Compare operation evidence and primary headers, excluding the hash of the full diagnostic block.
        keys=['diagnostic_id','test_name','decision','reason','diagnostic','operation']
        def diag(label): return [tuple(r[k] for k in keys) for r in read_rows((a.out/label/'RQ3_AUTOMATIC_DIAGNOSTICS.tsv').read_bytes(),'\t')]
        d1,d2=diag('reference'),diag('replay'); diagnostics=d1==d2
        result_bytes_equal=old.get('results.tsv')==new.get('results.tsv')
        ok=not (diffs or snapshots or unsupported) and all(equal.values()) and diagnostics
        report=dict(passed=ok,projects=175,stable_fields=fields,excluded_field='wall_seconds',stable_field_differences=diffs,snapshot_differences=snapshots,unsupported_header_differences=unsupported,diagnostic_operation_evidence_equal=diagnostics,diagnostic_messages_reference=len(d1),diagnostic_messages_replay=len(d2),derived_files_equal=equal,bitcode_hash_differences_informational=bitcode,raw_results_byte_identical_informational=result_bytes_equal,reference=str(a.reference),replay=str(a.replay),scope='Execution-output comparison; no claim of independent-host reproduction or byte-identical complete logs. A real separate execution must be supplied by the experimenter.')
        (a.out/'REPLAY_VALIDATION.json').write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
        print(json.dumps(report,indent=2)); return 0 if ok else 1
    finally: old.close(); new.close()
if __name__=='__main__': sys.exit(main())
