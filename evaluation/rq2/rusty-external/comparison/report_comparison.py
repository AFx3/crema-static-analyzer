#!/usr/bin/env python3
"""Compare results of the two frozen local microbenchmark replays; never infer negatives."""
import argparse
import csv
import hashlib
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ART=HERE.parent
PROPS=('ML','DF','UAF','AM')
QMAP={'ML':'ML','DF_NORMAL':'DF','UAF':'UAF','ALLOC_MISMATCH':'AM'}
TOOLS=('CQPL','RUSTY')


def require(ok,message):
    if not ok: raise ValueError(message)


def read(p,sep='\t'):
    with p.open(newline='') as f: return list(csv.DictReader(f,delimiter=sep))


def index(rows,keys):
    d={tuple(r[k] for k in keys):r for r in rows}
    require(len(d)==len(rows),'Duplicate row: '+str(keys))
    return d


def load(p): return json.loads(p.read_text())

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()

def pct(a,b): return f'{100*a/b:.2f}' if b else 'N/A'

def write(p,rows):
    with p.open('x',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator='\n'); w.writeheader(); w.writerows(rows)

def md(rows):
    keys=list(rows[0]); fmt=lambda s:str(s).replace('|','\\|').replace('\n',' ')
    return '\n'.join(['| '+' | '.join(keys)+' |','| '+' | '.join(['---']*len(keys))+' |']+['| '+' | '.join(fmt(r[k]) for k in keys)+' |' for r in rows])+'\n'


def summarize(rows,endpoint,property_name,tool):
    subset=[r for r in rows if property_name=='Overall' or r['property']==property_name]
    paired=[r for r in subset if r['paired']=='yes']
    label=lambda r:r[endpoint]
    pred=lambda r:r[tool]
    positive=[r for r in paired if label(r)=='PRESENT']
    negative=[r for r in paired if label(r)=='ABSENT']
    unknown=[r for r in paired if label(r)=='UNKNOWN']
    tp=sum(pred(r)=='1' for r in positive); fn=sum(pred(r)=='0' for r in positive)
    fp=sum(pred(r)=='1' for r in negative); tn=sum(pred(r)=='0' for r in negative)
    require(tp+fn==len(positive) and fp+tn==len(negative),'Paired prediction missing')
    # Full matrix is valid only when there are no unreviewed labels on the paired cohort.
    matrix_complete=bool(paired) and not unknown
    npositive=sum(label(r)=='PRESENT' for r in subset)
    available=[r for r in subset if r[tool+'_complete']=='yes' and label(r)=='PRESENT']
    detected=sum(pred(r)=='1' for r in available)
    return dict(endpoint=endpoint,property=property_name,tool=tool,paired_observations=len(paired),paired_known_positives=len(positive),paired_known_negatives=len(negative),paired_unknown_labels=len(unknown),TP=tp,FN=fn,FP=fp if matrix_complete else 'N/A',TN=tn if matrix_complete else 'N/A',Precision=pct(tp,tp+fp) if matrix_complete else 'N/A',Recall=pct(tp,tp+fn),Accuracy=pct(tp+tn,len(paired)) if matrix_complete else 'N/A',F1=pct(2*tp,2*tp+fp+fn) if matrix_complete else 'N/A',all_annotated_positives=npositive,evaluated_positive_complete_cases=len(available),detected_positive_complete_cases=detected,conditional_recall_all_complete=pct(detected,len(available)),end_to_end_detection=pct(detected,npositive))


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--cqpl',type=Path,required=True)
    ap.add_argument('--rusty',type=Path,required=True)
    ap.add_argument('--out',type=Path,required=True)
    ap.add_argument('--reviewed-oracle',type=Path)
    a=ap.parse_args(); c,r,o=(p.resolve() for p in (a.cqpl,a.rusty,a.out))
    require(not o.exists(),'Output already exists')
    oracle_path=ART/'metadata/RUSTY_PROPERTY_ORACLE_PROPOSED.tsv'
    oracle=index(read(oracle_path),('case_id','property'))
    cases={k[0] for k in oracle}; expected={(k,p) for k in cases for p in PROPS}
    require(len(cases)==12 and set(oracle)==expected,'Wrong oracle inventory')
    for key,n in [('author_reference',18),('sensitivity_reference',16)]:
        require(all(v[key] in ('PRESENT','UNKNOWN') for v in oracle.values()) and sum(v[key]=='PRESENT' for v in oracle.values())==n,'Wrong reference labels')
    endpoints=['author_reference','sensitivity_reference']
    if a.reviewed_oracle:
        reviewed=index(read(a.reviewed_oracle),('case_id','property'))
        require(set(reviewed)==expected,'Reviewed oracle must list all 48 pairs')
        for k,v in reviewed.items():
            require(v['reviewed_label'] in ('PRESENT','ABSENT','UNKNOWN'),'Invalid reviewed label')
            require(bool(v['rationale'].strip()),'Review rationale missing: '+str(k))
            oracle[k]['reviewed_reference']=v['reviewed_label']
        endpoints.append('reviewed_reference')
    cprov=load(c/'tables/REPORT_PROVENANCE.json')
    require(cprov['report_status']=='INPUTS_AND_RAW_QUERY_RECORDS_VERIFIED' and not cprov['raw_query_records_not_verified'],'CQPL report verification incomplete')
    require(load(c/'SUMMARY.json')['input_integrity']=='PASS','CQPL input integrity failed')
    require(load(r/'SUMMARY.json')['input_integrity']=='PASS','RUSTY input integrity failed')
    cc=index(read(c/'COVERAGE.tsv'),('case_id',)); rr=index(read(r/'RESULTS.tsv'),('case_id',))
    require(set(cc)==set(rr)=={(k,) for k in cases},'Cohort mismatch')
    cp=index(read(c/'PRIMARY_RESULTS.tsv'),('case_id','query_id'))
    require(all((k[0] in cases and k[1] in QMAP) for k in cp),'Unexpected CQPL primary rows')
    rows=[]; coverage=[]
    for case in sorted(cases):
        cv=cc[(case,)]['status']; rv=rr[(case,)]; rs=rv['status']
        cvalues={}
        for q,p in QMAP.items():
            v=cp.get((case,q),{})
            d=v.get('operational_detection','')
            require(v.get('execution_status')!='OK' or d in ('true','false'),'Invalid CQPL prediction')
            cvalues[p]=('1' if d=='true' else '0') if v.get('execution_status')=='OK' else 'N/E'
        rvalues={p:rv['pred_'+p.lower()] if rs=='COMPLETED' and rv['pred_'+p.lower()] in ('0','1') else 'N/E' for p in PROPS}
        cdone=cv=='PASS' and all(v in ('0','1') for v in cvalues.values())
        rdone=rs=='COMPLETED' and all(v in ('0','1') for v in rvalues.values())
        require(cv!='PASS' or cdone,'CQPL complete case missing prediction')
        paired=cdone and rdone
        coverage.append(dict(case_id=case,CQPL_status=cv,RUSTY_status=rs,CQPL_complete='yes' if cdone else 'no',RUSTY_complete='yes' if rdone else 'no',paired='yes' if paired else 'no'))
        for p in PROPS:
            record=dict(case_id=case,property=p,**{ep:oracle[(case,p)][ep] for ep in endpoints},CQPL=cvalues[p],RUSTY=rvalues[p],CQPL_complete='yes' if cdone else 'no',RUSTY_complete='yes' if rdone else 'no',paired='yes' if paired else 'no')
            rows.append(record)
    metrics=[summarize(rows,e,p,t) for e in endpoints for p in (*PROPS,'Overall') for t in TOOLS]
    o.mkdir(parents=True)
    write(o/'PROJECT_PROPERTY_COMPARISON.csv',rows)
    write(o/'COVERAGE.csv',coverage)
    write(o/'COMPARISON_METRICS.csv',metrics)
    compact=[{k:m[k] for k in ('property','tool','TP','FP','TN','FN','Precision','Recall','Accuracy','F1','paired_unknown_labels','end_to_end_detection')} for m in metrics if m['endpoint']=='author_reference']
    coverage_summary=[dict(tool=t,attempted=12,complete=sum(v[t+'_complete']=='yes' for v in coverage),coverage_pct=pct(sum(v[t+'_complete']=='yes' for v in coverage),12)) for t in TOOLS]
    text=['# External RUSTY benchmark — actual replay comparison','',md(coverage_summary),f'Paired complete projects: {sum(v["paired"]=="yes" for v in coverage)}/12.','', '## Original author reference','',md(compact),'## All endpoints and end-to-end detection','',md(metrics),'## Per-case coverage','',md(coverage),'## Interpretation','', 'TP and FN refer to known positive project–property labels, not individual bugs. Only the common complete-project cohort enters the paired confusion matrix. An unresolved RUSTY AM prediction excludes its project from the four-property paired comparison. The end-to-end numerator counts detections from complete projects only, including complete projects not shared by both tools. N/E is unavailable, not a negative prediction. FP, TN, precision, accuracy and F1 are N/A whenever any paired ground-truth label is UNKNOWN. A reviewed oracle is a separate endpoint, not a replacement for the author annotations. RUSTY predictions are from this replay, not transcribed from the paper. DF_FULL is excluded from primary metrics. All ratios are percentages.']
    (o/'RESULTS.md').write_text('\n'.join(text)+'\n')
    sources=[c/'PRIMARY_RESULTS.tsv',c/'COVERAGE.tsv',c/'SUMMARY.json',c/'tables/REPORT_PROVENANCE.json',r/'RESULTS.tsv',r/'SUMMARY.json',r/'PROVENANCE.json',oracle_path]
    if a.reviewed_oracle: sources.append(a.reviewed_oracle.resolve())
    (o/'PROVENANCE.json').write_text(json.dumps({'reference_endpoints':endpoints,'paired_projects':sum(v['paired']=='yes' for v in coverage),'input_hashes':{str(p):sha(p) for p in sources},'policy':'Complete-project paired cohort; unknown labels never treated as negatives; original and sensitivity references retained.'},indent=2)+'\n')
    print((o/'RESULTS.md').read_text())

if __name__=='__main__': main()
