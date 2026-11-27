#!/usr/bin/env python3
"""Read-only reporter for a completed local RUSTY microbenchmark campaign.
No analyzer or benchmark is executed. UNKNOWN is not a negative oracle label.
"""
import argparse
import csv
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parents[1]
QMAP = {'ML':'ML','DF_NORMAL':'DF','UAF':'UAF','ALLOC_MISMATCH':'AM'}
QUERIES = {**QMAP, 'DF_FULL':'DF'}
PROPS = ('ML','DF','UAF','AM')
QHASH = {
 'ML':'3976464a37e9f87b52fb0e4280cc317ccc5cc87dc1e278938206feb4706b3594',
 'DF_NORMAL':'b66ec725ccb9eadd6a562e70fabcfaf95f2f9ea57ff9ed6d02a976bb7c16fe77',
 'DF_FULL':'9e8e50ae384d78db6dea4f2cca3e0667bfea9e1e6962223ecb220adaac2af7eb',
 'UAF':'4def454e37cda3f1fa88305a85bdd2e59d03add8bfa8c5ceb92e68104981b6f7',
 'ALLOC_MISMATCH':'3f55b9bf792527dfae6f686a659119191628af89a9a362b8b1bb6eefdb336eed'}
CHECKER='7dea88773b2d9922ee709434c5f699b157b4afa9411784d796545b247fe2ee98'
CREMA='4caffd9a8feb388d8a61dc0d7b1f2fe6722a9a9f07d9b8fe5e9f4700ff26654b'

def require(x, msg):
    if not x: raise ValueError(msg)

def sha(p):
    with p.open('rb') as f:
        h=hashlib.sha256()
        for block in iter(lambda:f.read(1024*1024),b''): h.update(block)
    return h.hexdigest()

def sha_bytes(b): return hashlib.sha256(b).hexdigest()
def load(p): return json.loads(p.read_text())
def tsv(p):
    with p.open(newline='') as f: return list(csv.DictReader(f,delimiter='\t'))
def index(rows,keys):
    d={tuple(r[k] for k in keys):r for r in rows}
    require(len(d)==len(rows),f'Duplicate rows: {keys}')
    return d

def detection(result,sub,count):
    if result=='tt':return True,'tt'
    if result=='ff':return False,'ff'
    if result!='unk':return None,'unrecognized_logical_result'
    if sub in ('unk_true','unk_mixed'):return True,sub
    if sub=='unk_unoriented':return (count>0),('unk_unoriented_with_finding' if count else 'unk_unoriented_without_finding')
    if sub=='unk_false':return False,'unk_false'
    return (count>0),('unrecognized_unknown_with_finding' if count else 'unrecognized_unknown_without_finding')

def write_csv(p,rows):
    require(bool(rows),f'No rows for {p}')
    with p.open('x',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator='\n');w.writeheader();w.writerows(rows)

def ratio(n,d):return f'{100*n/d:.2f}%' if d else 'N/A'
def md_table(rows):
    if not rows:return '(none)\n'
    headers=list(rows[0]); fmt=lambda s:str(s).replace('|','\\|').replace('\n',' ')
    return '\n'.join(['| '+' | '.join(headers)+' |','| '+' | '.join(['---']*len(headers))+' |']+['| '+' | '.join(fmt(r[h]) for h in headers)+' |' for r in rows])+'\n'

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--campaign',required=True,type=Path)
    ap.add_argument('--out',required=True,type=Path)
    a=ap.parse_args(); run=a.campaign.resolve(); out=a.out.resolve()
    require(not out.exists(),f'Output already exists: {out}')
    meta=HERE/'metadata'; inputs=HERE/'build_inputs'
    manifest=index(tsv(meta/'RUSTY_MICROBENCH_MANIFEST.tsv'),['case_id'])
    cases={k[0] for k in manifest}; require(len(cases)==12,'Manifest must contain 12 cases')
    oracle=index(tsv(meta/'RUSTY_PROPERTY_ORACLE_PROPOSED.tsv'),['case_id','property'])
    require(set(oracle)=={(c,p) for c in cases for p in PROPS},'Oracle inventory mismatch')
    for key in ('author_reference','sensitivity_reference'):
        require(all(r[key] in ('PRESENT','UNKNOWN') for r in oracle.values()),'Unexpected oracle label')
    require(sum(r['author_reference']=='PRESENT' for r in oracle.values())==18,'Author pair count mismatch')
    require(sum(r['sensitivity_reference']=='PRESENT' for r in oracle.values())==16,'Sensitivity pair count mismatch')
    cov=index(tsv(run/'COVERAGE.tsv'),['case_id']); require(set(cov)==set(manifest),'Coverage inventory mismatch')
    results=index(tsv(run/'ALL_FIVE_QUERY_RESULTS.tsv'),['case_id','query_id'])
    primary=index(tsv(run/'PRIMARY_RESULTS.tsv'),['case_id','query_id'])
    require(set(primary)=={k for k in results if k[1] in QMAP},'Primary inventory mismatch')
    for k,r in primary.items():
        require(all(r.get(f)==results[k].get(f) for f in ('execution_status','result','subresult','operational_detection','finding_count','query_sha256','artifact_sha256')),f'Primary mismatch: {k}')
    # Verify the original input manifest against independent, pre-run references.
    supplied=load(run/'INPUT_SHA256SUMS.json'); require(isinstance(supplied,list),'Unexpected input manifest')
    seen=set(); input_audit=[]
    for row in supplied:
        c=row['case_id']; require(c in cases,'Unknown subject')
        oldpath=Path(row['path']); parts=oldpath.parts
        require('subjects' in parts,'Unexpected subject path')
        i=parts.index('subjects'); require(parts[i+1]==c,'Subject path/case mismatch')
        rel=Path(*parts[i+2:]); require(not rel.is_absolute() and '..' not in rel.parts,'Unsafe relative path')
        k=(c,rel.as_posix()); require(k not in seen,'Duplicate manifest entry'); seen.add(k)
        p=run/'subjects'/c/rel; actual=sha(p); expected=row['sha256']; m=manifest[(c,)]
        ref=inputs/c
        if rel.as_posix() in ('src/rs.rs','src/c.c'):
            h=m['rust_sha256' if rel.name=='rs.rs' else 'c_sha256']; require(expected==actual==h,f'Original source drift: {p}')
            status='EXACT_SOURCE'
        elif rel.as_posix()=='Cargo.lock':
            h0=sha(ref/'Cargo.lock.original'); h1=sha(ref/'Cargo.lock')
            require(expected in (h0,h1) and actual in (h0,h1),f'Unexpected lockfile bytes: {p}')
            status='EXACT_LOCK' if expected==actual else 'KNOWN_PACKAGE_ORDER_ONLY'
        elif rel.as_posix() in ('Cargo.toml','build.rs'):
            raw=(ref/rel.name).read_bytes()
            if c in ('df-04','uaf-02') and rel.name=='Cargo.toml':
                raw=raw.replace(b'path = "src/rs.rs"',b'path = "src/harness.rs"',1)
            require(expected==actual==sha_bytes(raw),f'Build input drift: {p}')
            status='EXACT_BUILD_INPUT'
        elif rel.as_posix()=='src/harness.rs' and c in ('df-04','uaf-02'):
            # The original sources are checked separately; generated harness is not author code.
            require(expected==actual,f'Harness drift: {p}'); status='UNCHANGED_GENERATED_HARNESS'
        else: raise ValueError(f'Unrecognized input manifest entry: {p}')
        input_audit.append({'case_id':c,'file':rel.as_posix(),'expected_sha256':expected,'actual_sha256':actual,'status':status})
    expected_paths={(c,r) for c in cases for r in ('src/rs.rs','src/c.c','Cargo.lock','Cargo.toml','build.rs')}
    expected_paths.update((c,'src/harness.rs') for c in ('df-04','uaf-02'))
    require(seen==expected_paths,'Input inventory mismatch')
    require(len(input_audit)==62,'Expected 62 monitored files')
    # Cross-check raw query records, when present; never infer missing query outputs.
    verified={}; raw_unverified=[]
    for (c,q),r in results.items():
        require(c in cases and q in QUERIES,f'Unexpected query: {(c,q)}')
        require(r['query_sha256']==QHASH[q],f'Query hash drift: {(c,q)}')
        if 'cqpl_binary_sha256' in r: require(r['cqpl_binary_sha256']==CHECKER,f'Checker drift: {(c,q)}')
        if 'crema_binary_sha256' in r: require(r['crema_binary_sha256']==CREMA,f'Producer drift: {(c,q)}')
        if r['execution_status']!='OK':continue
        count=int(r['finding_count']); require(count>=0,'Negative finding count')
        det,why=detection(r['result'],r['subresult'],count)
        require(det is not None and str(det).lower()==str(r['operational_detection']).lower(),f'Detection policy mismatch: {(c,q)}')
        if 'detection_reason' in r: require(r['detection_reason']==why,f'Detection reason mismatch: {(c,q)}')
        # Paths may be absolute in the original run. Rebase only under the run root.
        def locate(value):
            if not value:return None
            p=Path(value)
            if p.is_file():return p
            if not p.is_absolute() and (run/p).is_file():return run/p
            if run.name in p.parts:
                candidate=run/Path(*p.parts[p.parts.index(run.name)+1:])
                if candidate.is_file():return candidate
            return None
        rp=locate(r.get('result_json')); ep=locate(r.get('explanation_json'))
        if rp and ep:
            rd=load(rp); ed=load(ep)
            require(rd['result']==r['result'] and rd.get('assessment',{}).get('subresult')==r['subresult'],f'Raw result mismatch: {(c,q)}')
            require(len(ed.get('supporting_findings',[]))==count,f'Raw findings mismatch: {(c,q)}')
        else: raw_unverified.append([c,q])
        verified[(c,q)]=det
    # A complete subject requires five successful queries and passing graph audit.
    complete={c for c in cases if cov[(c,)]['status']=='PASS' and all((c,q) in verified for q in QUERIES)}
    require(all(cov[(c,)]['status']!='PASS' or c in complete for c in cases),'PASS subject missing successful query')
    q_for={p:q for q,p in QMAP.items()}
    pairs=[]
    for c in sorted(cases):
        for p in PROPS:
            o=oracle[c,p]; q=q_for[p]; r=primary.get((c,q),{})
            d=verified.get((c,q)) if c in complete else None
            status=('DETECTED' if d else 'MISSED') if o['author_reference']=='PRESENT' and d is not None else ('NOT_EVALUATED' if o['author_reference']=='PRESENT' else ('ADDITIONAL_UNREVIEWED' if d is True else 'UNANNOTATED'))
            pairs.append({'case_id':c,'property':p,'author_reference':o['author_reference'],'sensitivity_reference':o['sensitivity_reference'],'coverage':cov[(c,)]['status'],'prediction':'POSITIVE' if d is True else 'NEGATIVE' if d is False else 'NOT_EVALUATED','classification':status,'result':r.get('result',''),'subresult':r.get('subresult',''),'findings':r.get('finding_count',''),'annotation_ids':o['annotation_ids']})
    summary=[]
    for endpoint,key in [('author','author_reference'),('sensitivity','sensitivity_reference')]:
        for prop in (*PROPS,'TOTAL'):
            rows=[r for r in pairs if r[key]=='PRESENT' and (prop=='TOTAL' or r['property']==prop)]
            n=len(rows); d=sum(r['prediction']=='POSITIVE' for r in rows); m=sum(r['prediction']=='NEGATIVE' for r in rows); u=n-d-m
            summary.append({'endpoint':endpoint,'property':prop,'annotated_positive_pairs':n,'evaluated_positive_pairs':d+m,'detected_positive_pairs':d,'missed_evaluated_pairs':m,'not_evaluated_pairs':u,'conditional_recall':ratio(d,d+m),'end_to_end_detection':ratio(d,n)})
    case_rows=[]
    for c in sorted(cases):
        r=[x for x in pairs if x['case_id']==c]
        case_rows.append({'case_id':c,'coverage':cov[(c,)]['status'],'author_annotated_instances':manifest[c,]['author_total'],'author_categories':', '.join(x['property'] for x in r if x['author_reference']=='PRESENT') or ('NPD (out of scope)' if manifest[c,]['author_NPD']!='0' else 'None annotated'),'CQPL_positive_categories':', '.join(x['property'] for x in r if x['prediction']=='POSITIVE') or 'None','missed_annotated_categories':', '.join(x['property'] for x in r if x['classification']=='MISSED') or 'None','unevaluated_annotated_categories':', '.join(x['property'] for x in r if x['classification']=='NOT_EVALUATED') or 'None','additional_unreviewed_categories':', '.join(x['property'] for x in r if x['classification']=='ADDITIONAL_UNREVIEWED') or 'None'})
    annotations=tsv(meta/'RUSTY_ANNOTATED_BUGS.tsv')
    require(len(annotations)==22 and len({r['annotation_id'] for r in annotations})==22,'Author annotation inventory mismatch')
    counts=[]
    for endpoint,flag in [('author','author_scope_included'),('sensitivity','sensitivity_scope_included')]:
        for p in (*PROPS,'TOTAL'):
            rs=[r for r in annotations if r[flag]=='true' and (p=='TOTAL' or r['cqpl_candidate_property']==p)]
            counts.append({'endpoint':endpoint,'property':p,'annotated_instances':len(rs),'instances_in_complete_cases':sum(r['case_id'] in complete for r in rs),'matched_instances':'NOT_VERIFIED'})
    diagnostics=[{'case_id':c,'coverage':cov[(c,)]['status'],'execution_status':results.get((c,'DF_FULL'),{}).get('execution_status','NOT_EVALUATED'),'subresult':results.get((c,'DF_FULL'),{}).get('subresult',''),'operational_detection':str(verified[(c,'DF_FULL')]).lower() if c in complete and (c,'DF_FULL') in verified else 'NOT_EVALUATED','findings':results.get((c,'DF_FULL'),{}).get('finding_count','')} for c in sorted(cases)]
    prov={'schema':'rusty_external_reporting_v1','report_status':'INPUTS_VERIFIED_RAW_QUERY_RECORDS_INCOMPLETE' if raw_unverified else 'INPUTS_AND_RAW_QUERY_RECORDS_VERIFIED','campaign':str(run),'input_audit_status':'PASS','monitored_input_files':len(input_audit),'lock_order_only_changes':sum(r['status']=='KNOWN_PACKAGE_ORDER_ONLY' for r in input_audit),'dataset_cases':len(cases),'complete_cases':len(complete),'successful_five_query_rows':len(verified),'successful_primary_rows':sum(q in QMAP for c,q in verified),'raw_query_records_not_verified':raw_unverified,'expected_crema_sha256':CREMA,'expected_checker_sha256':CHECKER,'expected_query_sha256':QHASH,'input_hashes':{n:sha(run/n) for n in ('COVERAGE.tsv','PRIMARY_RESULTS.tsv','ALL_FIVE_QUERY_RESULTS.tsv','INPUT_SHA256SUMS.json','PROVENANCE.json')},'reference_hashes':{n:sha(meta/n) for n in ('RUSTY_MICROBENCH_MANIFEST.tsv','RUSTY_PROPERTY_ORACLE_PROPOSED.tsv','RUSTY_ANNOTATED_BUGS.tsv','LOCKFILE_ORDER_AUDIT.json')},'limitations':['Project-property units only; no bug-instance matching inferred from finding counts.','RUSTY results are author annotations/reported detections, not an independently replayed RUSTY run.','Unannotated properties are unknown, not negatives.','This reporter does not independently verify runtime binary bytes or graph semantics; retain execution provenance and graph audits.','Sensitivity endpoint is not a replacement for the original annotations.']}
    out.mkdir(parents=True,exist_ok=False)
    write_csv(out/'INPUT_INTEGRITY.csv',input_audit); write_csv(out/'PROJECT_PROPERTY_RESULTS.csv',pairs);write_csv(out/'PER_CASE.csv',case_rows);write_csv(out/'RECALL_BY_PROPERTY.csv',summary);write_csv(out/'AUTHOR_ANNOTATION_COUNTS.csv',counts);write_csv(out/'DF_FULL_DIAGNOSTICS.csv',diagnostics)
    write_csv(out/'ADDITIONAL_DIAGNOSTICS.csv',[r for r in pairs if r['classification']=='ADDITIONAL_UNREVIEWED'] or [{'status':'NONE'}])
    (out/'REPORT_PROVENANCE.json').write_text(json.dumps(prov,indent=2)+'\n')
    text='# RUSTY external microbenchmark: CQPL evaluation\n\n'
    text+=f'Complete analysis coverage: {len(complete)}/{len(cases)} ({ratio(len(complete),len(cases))}). Successful queries: {len(verified)}; primary: {prov["successful_primary_rows"]}.\n\n'
    text+=f'Input audit: PASS (62 files; {prov["lock_order_only_changes"]} known lockfile-order-only changes). Raw query records not independently verified: {len(raw_unverified)}.\n\n'
    text+='## Per-case comparison\n\n'+md_table(case_rows)+'\n## Recall and end-to-end coverage\n\n'+md_table(summary)
    text+='\n## Full-path DF (diagnostic only)\n\n'+md_table(diagnostics)
    text+='\n## Author-reported annotation inventory (not bug-level recall)\n\n'+md_table(counts)
    text+='\n## Interpretation constraints\n\n'+'\n'.join('- '+s for s in prov['limitations'])+'\n'
    (out/'RESULTS.md').write_text(text)
    print(text); print('REPORT WRITTEN:',out)

if __name__=='__main__':main()
