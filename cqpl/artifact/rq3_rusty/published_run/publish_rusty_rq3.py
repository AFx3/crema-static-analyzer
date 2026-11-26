#!/usr/bin/env python3
"""Publish and verify the frozen CQPL/RUSTY RQ3 campaign (Python 3.9+).
No analyzer changes, no Docker execution, no use of oracle to reclassify warnings.
"""
import argparse
import csv
import hashlib
import importlib.util
import json
import math
import os
import re
import shutil
import sys
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

FAMILIES = {'a-code_c_ffi': 15, 'a-code_c_to_rust_alloc': 16, 'a-code_c_ffi_bodyless_gate': 83}
PROPS = {'ML':'ml_count','DF':'df_count','UAF':'uaf_count','AM':'allocator_mismatch_count'}
MODES = {'fine': (list(PROPS), ['CQPL','RUSTY']), 'harmonized': (['ML','DF','UAF/AM'], ['CQPL','FFIChecker','RUSTY'])}
EXPECTED = {'oracle.csv':'6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a', 'RQ1_REFERENCE.tsv':'8b9205d2371b3c7717f444f675491f60ea5e60847541c113df598ec0273cdc7c', 'FFICHECKER_REFERENCE.tsv':'7b493efa0622d8cb615eacedcb62b378f2eb4251ee3fa706a330a1e5c0b63f84', 'runner.py':'48d1e7b7e359207a0eb5487fe6b217d0da64319c4d2620516bbb9f30d1afc5ef'}
IMAGE = 'sha256:23f030de6f99c7e48726d28e037a43cfb7fc9ae422ad87a9badde45ef5c83df3'
DERIVED = ['RQ3_CLASSIFICATION.tsv','RQ3_METRICS.csv','RQ3_COVERAGE.tsv','RQ3_EXCLUSIONS.tsv','RQ3_DISAGREEMENTS.tsv','RQ3_PROPERTY_COVERAGE.tsv']
INPUTS = ['cohort.txt','oracle.csv','RQ1_REFERENCE.tsv','FFICHECKER_REFERENCE.tsv','results.tsv','provenance.json','runner.py']
METRIC_COLS = ['N','TP','FP','TN','FN','Precision','Recall','Accuracy','F1','Specificity']

def require(cond, msg):
    if not cond: raise RuntimeError(msg)

def sha(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for b in iter(lambda:f.read(1024*1024), b''): h.update(b)
    return h.hexdigest()

def read(p, sep='\t'):
    with p.open(newline='') as f: return list(csv.DictReader(f, delimiter=sep))

def write(p, rows, sep='\t'):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),delimiter=sep); w.writeheader(); w.writerows(rows)

def jread(p): return json.loads(p.read_text())
def jwrite(p,x): p.write_text(json.dumps(x,indent=2,sort_keys=True)+'\n')
def keyed(rows, fn):
    d={fn(r):r for r in rows}; require(len(d)==len(rows),'Duplicate key'); return d

def metric(pairs):
    c=Counter(('TP' if v else 'FN') if y else ('FP' if v else 'TN') for y,v in pairs)
    tp,fp,tn,fn=(c[k] for k in ['TP','FP','TN','FN']); n=tp+fp+tn+fn
    def pct(a,b): return 100*a/b if b else None
    return dict(N=n,TP=tp,FP=fp,TN=tn,FN=fn,Precision=pct(tp,tp+fp),Recall=pct(tp,tp+fn),Accuracy=pct(tp+tn,n),F1=pct(2*tp,2*tp+fp+fn),Specificity=pct(tn,tn+fp))

def validate(root, evidence=False):
    for name,digest in EXPECTED.items(): require(sha(root/name)==digest,'Unexpected SHA-256: '+name)
    prov=jread(root/'provenance.json')
    for k,n in [('oracle_sha256','oracle.csv'),('rq1_sha256','RQ1_REFERENCE.tsv'),('ffichecker_sha256','FFICHECKER_REFERENCE.tsv'),('runner_sha256','runner.py')]:
        require(prov[k]==EXPECTED[n], 'Provenance mismatch: '+k)
    require(prov['rusty_image']==IMAGE and prov['planned_projects']==114,'Unexpected environment')
    cohort=(root/'cohort.txt').read_text().splitlines()
    rows=read(root/'results.tsv'); results=keyed(rows,lambda r:r['test_name'])
    oracle=keyed(read(root/'oracle.csv',','),lambda r:r['test_name'])
    ff=keyed(read(root/'FFICHECKER_REFERENCE.tsv'),lambda r:r['test_name'])
    refs=keyed(read(root/'RQ1_REFERENCE.tsv'),lambda r:(r['target_id'],'AM' if r['property']=='ALLOC_MISMATCH' else r['property']))
    require(len(oracle)==175 and len(refs)==700 and len(cohort)==len(set(cohort))==114,'Unexpected reference size')
    require(set(cohort)==set(results)==set(ff)=={n for n in oracle if n.split('/')[0] in FAMILIES},'Cohort mismatch')
    require(Counter(n.split('/')[0] for n in cohort)==Counter(FAMILIES),'Family mismatch')
    for n in cohort:
        require(ff[n]['status']=='COMPLETED' and ff[n]['exit_code']=='0','Incomplete FFIChecker: '+n)
        for p,col in PROPS.items():
            ref=refs[n,p]; y=int(int(oracle[n][col])>0)
            require(ref['primary']=='true' and ref['execution_status']=='OK' and ref['query_id']==('DF_NORMAL' if p=='DF' else 'ALLOC_MISMATCH' if p=='AM' else p),'Invalid CQPL query: '+n+'/'+p)
            require(int(ref['oracle_positive']=='true')==y==int(ff[n]['oracle_'+p.lower()]),'Oracle mismatch: '+n+'/'+p)
        r=results[n]
        if r['status']=='COMPLETED':
            require(r['exit_code']=='0' and all(r['pred_'+p.lower()] in ('0','1','') for p in PROPS),'Invalid successful row: '+n)
        else:
            require(all(not r['pred_'+p.lower()] for p in PROPS),'Failure has predictions: '+n)
    # Rerun the original, hash-pinned evaluator in a scratch directory. Never overwrite the run.
    sys.dont_write_bytecode=True
    spec=importlib.util.spec_from_file_location('frozen_rusty_runner',root/'runner.py'); mod=importlib.util.module_from_spec(spec); spec.loader.exec_module(mod)
    with tempfile.TemporaryDirectory() as tmp:
        t=Path(tmp); mod.evaluate(t,rows,oracle,refs,ff)
        for name in DERIVED: require((t/name).read_bytes()==(root/name).read_bytes(),'Evaluator output differs: '+name)
    # Independently reconstruct observation-level predictions and metrics.
    obs=read(root/'RQ3_CLASSIFICATION.tsv'); index=keyed(obs,lambda o:(o['mode'],o['project'],o['property']))
    require(len(obs)==114*7,'Unexpected observation count')
    for mode,(props,tools) in MODES.items():
        for n in cohort:
            r=results[n]; pairs=[]
            for p in props:
                gs=['UAF','AM'] if p=='UAF/AM' else [p]
                y=int(any(int(oracle[n][PROPS[g]])>0 for g in gs))
                cq=int(any(refs[n,g]['operational_detection'] in ('true','1') for g in gs))
                vals=[r['pred_'+g.lower()] for g in gs]
                rp=('1' if '1' in vals else '0' if all(v=='0' for v in vals) else '') if r['status']=='COMPLETED' else ''
                o=index[mode,n,p]; pairs.append(o)
                require(o['oracle']==str(y) and o['CQPL']==str(cq) and o['RUSTY']==rp and o['status']==r['status'],'Classification mismatch: '+n+'/'+p)
                if mode=='harmonized': require(o['FFIChecker']==ff[n]['pred_'+('uaf' if p=='UAF/AM' else p.lower())],'FFIChecker prediction mismatch')
            require(all(o['paired']==str(int(all(x['RUSTY']!='' for x in pairs))) for o in pairs),'Paired cohort mismatch: '+n)
    metrics=read(root/'RQ3_METRICS.csv',','); mi=keyed(metrics,lambda m:(m['mode'],m['scope'],m['property'],m['tool']))
    expected_keys=set()
    for mode,(props,tools) in MODES.items():
        for scope in ['ALL',*FAMILIES]:
            base=[o for o in obs if o['mode']==mode and o['paired']=='1' and (scope=='ALL' or o['family']==scope)]
            for p in [*props,'Total','ANY']:
                for tool in tools:
                    k=(mode,scope,p,tool); expected_keys.add(k)
                    if p=='ANY':
                        pairs=[(int(any(o['oracle']=='1' for o in base if o['project']==n)),int(any(o[tool]=='1' for o in base if o['project']==n))) for n in sorted({o['project'] for o in base})]
                    else: pairs=[(int(o['oracle']),int(o[tool])) for o in base if p=='Total' or o['property']==p]
                    calculated=metric(pairs); actual=mi[k]
                    for field,v in calculated.items():
                        require((actual[field]=='' if v is None else math.isclose(float(actual[field]),v,rel_tol=1e-12,abs_tol=1e-12)),f'Metric mismatch: {k}/{field}')
    require(set(mi)==expected_keys,'Unexpected metrics rows')
    if evidence:
        for n,r in results.items():
            c=root/'cases'/n; out=c/'output'; inp=c/'input'
            require(inp.is_dir() and out.is_dir(),'Missing case evidence: '+n)
            hashes=jread(c/'input_sha256.json'); actual={str(p.relative_to(inp)):sha(p) for p in sorted(inp.rglob('*')) if p.is_file()}
            require(hashes==actual,'Input hash mismatch: '+n)
            record=jread(out/'result.json')
            for k in ['status','failed_stage','exit_code','warning_count','pred_ml','pred_df','pred_uaf','pred_am','pred_ub','ub_unknown','ffi_count','selected_defs']:
                require(str(record.get(k,''))==r[k],f'Case result mismatch: {n}/{k}')
            if r['failed_stage']=='analysis' or r['status']=='COMPLETED':
                require((out/'analysis.exit_code.txt').read_text().strip()==r['exit_code'],'Exit code mismatch: '+n)
                require((out/'analysis.stderr.log').is_file() and (out/'modules.json').is_file() and (out/'ffi_symbols.json').is_file(),'Missing analysis logs: '+n)
            if r['status']=='COMPLETED':
                raw=[l for l in (out/'analysis.stderr.log').read_text(errors='replace').splitlines() if mod.DIAG.match(l.strip())]
                require(len(raw)==int(r['warning_count']) and (out/'warnings.txt').read_text().splitlines()==raw,'Warning record mismatch: '+n)
                for p,label in [('ML','Memory Leak'),('DF','Double Free'),('UAF','Use-After-Free')]:
                    require(str(int(any(l.strip().startswith(label+' at ') for l in raw)))==r['pred_'+p.lower()],'Warning category mismatch: '+n+'/'+p)
                require((out/'selected.ll').is_file() and (out/'ub_provenance.json').is_file(),'Missing AM evidence: '+n)
                proved=set(jread(out/'ub_provenance.json')['raw_functions_with_rust_dealloc_and_no_ffi_call'])
                am=unknown=invalid=ub=npd=0
                for line in raw:
                    kind,detail=mod.DIAG.match(line.strip()).groups()
                    if kind=='Null Pointer': npd+=1
                    if kind!='Undefined Behavior': continue
                    ub+=1
                    mismatch=bool(re.search(r'object alloced in (?:Rust but freed in C/C\+\+|C/C\+\+ but freed in Rust)',detail))
                    stack='object allocated on stack but been freed' in detail
                    raw_fn=re.match(r'raw function (.*?), but the source position is unknown',detail)
                    if stack: invalid+=1
                    if mismatch or (not stack and (re.fullmatch(r'.+:\d+\s*',detail) or (raw_fn and raw_fn[1] in proved))): am+=1
                    elif not stack: unknown+=1
                checked={'pred_am':'1' if am else '' if unknown else '0','pred_ub':str(int(ub>0)),'ub_unknown':str(unknown),'invalid_free':str(invalid),'npd':str(int(npd>0))}
                require(all(r[k]==v for k,v in checked.items()),'UB/NPD normalization mismatch: '+n)
    return rows,obs,metrics,prov,ff

def fmt(v): return 'N/A' if v in ('',None) else f'{float(v):.2f}%'
def table(head,rows):
    esc=lambda x:str(x).replace('|','\\|').replace('\n',' ')
    return '\n'.join(['| '+' | '.join(map(esc,head))+' |','| '+' | '.join(['---']*len(head))+' |',*['| '+' | '.join(map(esc,r))+' |' for r in rows]])+'\n'
def mt(rows, first='property'):
    return table([first,'Tool',*METRIC_COLS],[[r[first],r['tool'],*[r[k] for k in METRIC_COLS[:5]],*[fmt(r[k]) for k in METRIC_COLS[5:]]] for r in rows])

def report(dest, data, evidence, campaign):
    rows,obs,metrics,prov,ff=data; cov=read(dest/'RQ3_COVERAGE.tsv'); pc=read(dest/'RQ3_PROPERTY_COVERAGE.tsv')
    status=Counter(r['status'] for r in rows); result={r['test_name']:r for r in rows}
    text=['# RQ3: CQPL versus RUSTY and FFIChecker','',f'- Campaign: `{campaign}`',f'- Repository commit: `{prov["git_head"]}`',f'- Reference commit: `{prov["reference_git_head"]}`','- CQPL double-free query: `DF_NORMAL`. FFIChecker precision filter: `low` (reference campaign).','- Scope: 114 Rust/C FFI projects out of 175; 61 pure-Rust projects are outside the baselines\' intended scope.',f'- Archived per-case evidence: {"yes" if evidence else "no (summary-only export)"}.','', '## 1. Analysis coverage','']
    text += [table(['Family','Planned','CQPL completed','FFIChecker completed','RUSTY completed','RUSTY coverage','Fine paired','Harmonized paired'],[[f,n,n,n, sum(r['status']=='COMPLETED' and (f=='ALL' or r['test_name'].split('/')[0]==f) for r in rows),fmt(100*sum(r['status']=='COMPLETED' and (f=='ALL' or r['test_name'].split('/')[0]==f) for r in rows)/n),*[next(c['paired_projects'] for c in cov if c['mode']==m and c['scope']==f) for m in MODES]] for f,n in [*FAMILIES.items(),('ALL',114)]]),table(['RUSTY status','Projects'],sorted(status.items())), 'Failures and unknown predictions are not counted as TN or FN. Paired metrics use a common complete-project subset for each comparison.','',table(['Excluded project','Mode','Status','Exit code','Reason'],[[e['project'],e['mode'],e['status'],result[e['project']]['exit_code'],e['reason']] for e in read(dest/'RQ3_EXCLUSIONS.tsv')]),'## 2. Diagnostic normalization','',table(['Property','CQPL / oracle','RUSTY','FFIChecker (harmonized)'],[['ML','ML','Memory Leak','Memory Leakage'],['DF','DF','Double Free','Double Free'],['UAF','UAF','Use-After-Free','—'],['AM','Allocator Mismatch','Allocator-related Undefined Behavior','—'],['UAF/AM','UAF OR AM','UAF OR AM','Use After Free']]),'A positive project-property prediction denotes at least one emitted violation of that property. The combined category counts each project at most once. CQPL uses RQ1 operational detection. NPD and other UB are outside the four-property comparison.','',f'AM normalization: {prov["am_policy"]}. This is an external parsing policy, not a modification of RUSTY. Raw diagnostic records are not individual concrete bugs.','', '## 3. Ground truth and property coverage','']
    text += [table(['Mode','Property','Planned','Paired','Oracle positives','Paired positives','Paired negatives','Detected positives (known)'],[[r['mode'],r['property'],r['planned'],r['paired'],r['oracle_positive'],r['paired_positive'],int(r['paired'])-int(r['paired_positive']),r['known_detected_positive']] for r in pc]),'## 4. Overall project-property comparison','']
    for mode in MODES:
        text += [f'### {mode.capitalize()} comparison','',mt([r for r in metrics if r['scope']=='ALL' and r['unit']=='project-property' and r['mode']==mode])]
    text += ['Total metrics are micro-aggregated (sum confusion matrices before computing rates).','', '## 5. Comparison by benchmark family','']
    for mode in MODES:
        text += [f'### {mode.capitalize()} totals by family','',mt([r for r in metrics if r['scope']!='ALL' and r['property']=='Total' and r['mode']==mode],'scope')]
        for f in FAMILIES: text += [f'#### {f}','',mt([r for r in metrics if r['scope']==f and r['unit']=='project-property' and r['mode']==mode])]
    text += ['## 6. Category-independent project-level comparison','']
    for mode in MODES: text += [f'### {mode.capitalize()}','',mt([r for r in metrics if r['mode']==mode and r['scope']=='ALL' and r['unit']=='project'])]
    text += ['ANY is a secondary project-level measure: any evaluated positive property in a project yields a positive prediction; it does not require category correspondence.','', '## 7. Interpretation and end-to-end detection','']
    for mode,(_,tools) in MODES.items():
        totals={r['tool']:r for r in metrics if r['mode']==mode and r['scope']=='ALL' and r['property']=='Total'}
        cq=totals['CQPL']; text += [f'**{mode.capitalize()}:** CQPL F1 {fmt(cq["F1"])}; '+ '; '.join(f'{t} F1 {fmt(totals[t]["F1"])} (CQPL minus {t}: {float(cq["F1"])-float(totals[t]["F1"]):+.2f} percentage points)' for t in tools if t!='CQPL')+'.','']
    e2=[]
    for mode,(props,tools) in MODES.items():
        for p in [*props,'Total']:
            sub=[o for o in obs if o['mode']==mode and (p=='Total' or o['property']==p)]; pos=sum(o['oracle']=='1' for o in sub)
            for tool in tools:
                tp=sum(o['oracle']=='1' and o[tool]=='1' for o in sub); known=sum(o['oracle']=='1' and o[tool]!='' for o in sub)
                e2.append(dict(mode=mode,property=p,tool=tool,oracle_positive=pos,known_positive=known,detected_positive=tp,detection_rate=100*tp/pos if pos else None))
    write(dest/'RQ3_END_TO_END.csv',e2,',')
    text += ['End-to-end detection rate = observed TP / all oracle-positive observations in the planned cohort. Failed analyses contribute no observed detection, but are not assigned a negative prediction. This is not conditional recall.','',table(['Mode','Property','Tool','Oracle positives','Known positives','Detected positives','Detection rate'],[[r[k] for k in ['mode','property','tool','oracle_positive','known_positive','detected_positive']]+[fmt(r['detection_rate'])] for r in e2]),'These results describe empirical project-property classification, not formal soundness or causal explanations for errors. The bodyless-gate family also contains body-present controls.','', '## 8. Diagnostic records and disagreements','']
    text += [table(['Quantity','Count'],[['RUSTY warning records (completed projects)',sum(int(r['warning_count']) for r in rows if r['status']=='COMPLETED')],['FFIChecker warning records (all 114)',sum(int(r['warning_count']) for r in ff.values())],*[ [f'{m}: paired observations with any tool disagreement',sum(o['mode']==m for o in read(dest/'RQ3_DISAGREEMENTS.tsv'))] for m in MODES]]),'Warning records, project-property predictions, and distinct concrete defects are different quantities.','', '## 9. Original CQPL–FFIChecker comparison (114 projects)','', 'This comparison retains all 114 projects independently of RUSTY failures. Its values are not directly comparable to scores on the smaller paired cohort.','']
    full=[]
    for p in ['ML','DF','UAF/AM','Total','ANY']:
        sub=[o for o in obs if o['mode']=='harmonized' and (p in ('Total','ANY') or o['property']==p)]
        for tool in ['CQPL','FFIChecker']:
            pairs=[(int(o['oracle']),int(o[tool])) for o in sub] if p!='ANY' else [(int(any(o['oracle']=='1' for o in sub if o['project']==n)),int(any(o[tool]=='1' for o in sub if o['project']==n))) for n in sorted(result)]
            full.append(dict(property=p,tool=tool,**metric(pairs)))
    write(dest/'RQ3_FFICHECKER_FULL114.csv',full,','); text += [mt(full),'## 10. Reproducibility','']
    text += [f'- `{k}`: `{v}`' for k,v in prov.items() if k.endswith('sha256') or k in ['rusty_image','cache_image']]
    text += ['',f'Input policy: {prov["input_policy"]}.','', 'RUSTY uses the official Zenodo artifact (10.5281/zenodo.16677331) and the documented C++ compilation compatibility patch in `Domain.cpp`. The detection algorithm and transfer functions were not modified.','', 'The original evaluator outputs were regenerated byte-for-byte and all metric rows were independently recomputed. This verifies the classification arithmetic, not the semantic validity of every diagnostic. See `RQ3_VALIDATION.json`, `RQ3_PROVENANCE.json`, and `SHA256SUMS`.','', 'Machine-readable files: `RQ3_CLASSIFICATION.tsv`, `RQ3_METRICS.csv`, `RQ3_COVERAGE.tsv`, `RQ3_PROPERTY_COVERAGE.tsv`, `RQ3_EXCLUSIONS.tsv`, `RQ3_DISAGREEMENTS.tsv`, `RQ3_END_TO_END.csv`, and `RQ3_FFICHECKER_FULL114.csv`.','']
    (dest/'RQ3_REPORT.md').write_text('\n'.join(text)+'\n')

def manifest(root):
    return ''.join(f'{sha(p)}  {p.relative_to(root).as_posix()}\n' for p in sorted(root.rglob('*')) if p.is_file() and p.name!='SHA256SUMS' and '__pycache__' not in p.parts)

def publish(run,out,experiment,summary):
    require(not out.exists(),'Output already exists: '+str(out))
    require(not out.is_relative_to(run),'Output must be outside source run')
    data=validate(run,not summary)
    out.parent.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='.rq3-publish-',dir=out.parent) as tmp:
        dest=Path(tmp)/'artifact'; dest.mkdir()
        for n in INPUTS+DERIVED: shutil.copy2(run/n,dest/n)
        shutil.copy2(Path(__file__).resolve(),dest/'publish_rusty_rq3.py')
        if not summary:
            shutil.copytree(run/'cases',dest/'cases')
            require(experiment is not None,'--experiment-root required for full export')
            docker=experiment/'docker'; require((docker/'Dockerfile').is_file(),'Missing Dockerfile')
            (dest/'docker').mkdir(); shutil.copy2(docker/'Dockerfile',dest/'docker/Dockerfile')
            shutil.copytree(docker/'patches',dest/'docker/patches')
            archive=experiment/'artifact/rusty-master.zip'; require(archive.is_file(),'Missing original artifact archive')
            require(hashlib.md5(archive.read_bytes()).hexdigest()=='cfe6377dca6f740b77284de8e8013fbc','Original artifact MD5 mismatch')
            shutil.copy2(archive,dest/'docker/rusty-master.zip')
            md=dest/'metadata'; md.mkdir()
            for p in sorted((experiment/'metadata').iterdir()):
                if p.is_file() and not p.name.startswith('LATEST_'): shutil.copy2(p,md/p.name)
            for n in ['FINAL_DIAGNOSTIC_AUDIT.txt']:
                if (run/n).is_file(): shutil.copy2(run/n,dest/n)
            cache=experiment/'cache/registry.tar'; require(cache.is_file() and sha(cache)==data[3]['cache_sha256'],'Cargo cache unavailable or changed')
        rows,obs,metrics,prov,ff=data
        jwrite(dest/'RQ3_PROVENANCE.json',dict(prov, schema='rq3_rusty_publication_v1',campaign=run.name,results_sha256=sha(run/'results.tsv'),publisher_sha256=sha(dest/'publish_rusty_rq3.py'),per_case_evidence=not summary,cache_included=False))
        jwrite(dest/'RQ3_VALIDATION.json',dict(reference_hashes='PASS',cohort='PASS',original_evaluator_byte_comparison='PASS',independent_metric_rows=len(metrics),observation_count=len(obs),per_case_input_and_log_checks='PASS' if not summary else 'NOT_AVAILABLE',semantic_am_review='NOT_PERFORMED',status_counts=dict(Counter(r['status'] for r in rows))))
        report(dest,data,not summary,run.name)
        (dest/'README.md').write_text('''# RQ3 RUSTY artifact\n\nSee [RQ3_REPORT.md](RQ3_REPORT.md) for Markdown tables.\n\n## Verify archived results (no Docker)\n\n```sh\npython3 publish_rusty_rq3.py --verify .\nsha256sum -c SHA256SUMS\n```\n\nThe publisher verifies the reference hashes and regenerates the original evaluation in a temporary directory. It independently recomputes every metric and checks archived case evidence when present.\n\n## Re-run on the original experimental host\n\nThe frozen `runner.py` is the exact campaign runner. It expects the original `scripts/paths.sh`, CQPL repository, RQ1 references and FFIChecker campaign paths. Source that environment and run `python3 -u runner.py`. The output is a new campaign under `$RUSTY_RQ3/runs`. Publish it with this script, passing its run directory and a new output path. The frozen image ID and Cargo registry archive hash are in `provenance.json`. The cache is not bundled; it can be recovered from the recorded FFIChecker image as in the runner.\n\nFor full exports, `docker/` contains the build recipe, patch and official RUSTY archive; `cases/` contains the adapted inputs, IR and logs. Building from the recipe may not reproduce the exact image ID if upstream packages change; use the recorded image for exact replay. A summary-only export omits these materials and is not a complete execution artifact.\n\nNo analysis results are changed by publication.\n''')
        (dest/'SHA256SUMS').write_text(manifest(dest))
        dest.rename(out)
    print('PUBLISHED:',out); print('REPORT:',out/'RQ3_REPORT.md')

def main():
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument('--run',type=Path); ap.add_argument('--output',type=Path); ap.add_argument('--experiment-root',type=Path); ap.add_argument('--summary-only',action='store_true'); ap.add_argument('--verify',type=Path); ap.add_argument('--rerun',action='store_true',help='execute the frozen runner on the original host, then publish')
    a=ap.parse_args()
    if a.verify:
        root=a.verify.resolve(); require((root/'SHA256SUMS').read_text()==manifest(root),'Artifact checksum manifest mismatch'); validate(root,(root/'cases').is_dir()); print('ARTIFACT VERIFIED:',root)
    else:
        if not a.output: ap.error('--output required')
        if a.rerun:
            if a.run or not a.experiment_root: ap.error('--rerun requires --experiment-root and cannot be combined with --run')
            base=a.experiment_root.resolve(); require(not a.output.exists(),'Output already exists')
            runner=Path(__file__).resolve().parent/'runner.py'
            if not runner.is_file(): runner=base/'scripts/run_rusty_rq3_114_v2.py'
            require(sha(runner)==EXPECTED['runner.py'],'Frozen runner hash mismatch')
            pointer=base/'metadata/LATEST_CQPL_RUN.txt'; previous=pointer.read_text().strip() if pointer.exists() else ''
            subprocess.run([sys.executable,'-u',str(runner)],check=True)
            latest=pointer.read_text().strip(); require(latest!=previous,'No new run registered'); a.run=Path(latest)
        if not a.run: ap.error('--run or --rerun required')
        publish(a.run.resolve(),a.output.resolve(),a.experiment_root.resolve() if a.experiment_root else None,a.summary_only)
if __name__=='__main__': main()
