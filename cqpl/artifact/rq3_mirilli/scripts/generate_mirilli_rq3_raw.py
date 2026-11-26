#!/usr/bin/env python3
"""Raw-only CQPL / MiriLLI RQ3 reporting; Python 3.9+, standard library.
No external review is read. Raw categories and automatic evidence rules are distinct.
"""
import argparse, ast, csv, hashlib, io, json, re, tarfile
from collections import Counter
from pathlib import Path, PurePosixPath

BASE=Path('/mnt/wsx-storage/af/CQPL8_RQ3_MIRILLI')
REF='35f791f21658e1648070abeae67083cd0e23f922'
IMAGE='sha256:1c3d7a024af9ee5cc8daef4a70e297f6e336377087b577bbb1d94eebe2e83ed4'
ORACLE='6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a'
RQ1='8b9205d2371b3c7717f444f675491f60ea5e60847541c113df598ec0273cdc7c'
V2='4cdc65cd3eec198711fe9ec712e6482fae6bd9b66b02e4c596d2ff8aced49899'
V1='ef2d3390ed6474fd844b92a2499b74512b80d51ab16f75772e6453e4c34482bb'
PROPS=('ML','DF','UAF','AM')
FAMILIES={'a-code_full_rust':61,'a-code_c_ffi':15,'a-code_c_to_rust_alloc':16,'a-code_c_ffi_bodyless_gate':83}
COLS=dict(zip(PROPS,('ml_count','df_count','uaf_count','allocator_mismatch_count')))
USEFUL={'EXIT_ZERO','DIAGNOSTIC_REVIEW'}
REVIEW_FIELDS=['diagnostic_id','test_name','diagnostic_sha256','suggestion','decision','reason','diagnostic']

def check(ok,msg):
    if not ok: raise ValueError(msg)
def sha(b): return hashlib.sha256(b).hexdigest()
def read_rows(b,sep=','): return list(csv.DictReader(io.StringIO(b.decode()),delimiter=sep))
def write_rows(path,rows,fields,sep='\t'):
    with path.open('w',newline='',encoding='utf-8') as f:
        w=csv.DictWriter(f,fieldnames=fields,delimiter=sep); w.writeheader(); w.writerows(rows)
def js(b): return json.loads(b)
def dump(p,x): p.write_text(json.dumps(x,indent=2,sort_keys=True)+'\n')
def path_ok(n): return not PurePosixPath(n).is_absolute() and '..' not in PurePosixPath(n).parts

class Archive:
    def __init__(self,path):
        self.path=path; self.tar=tarfile.open(path,'r:*') if path.is_file() else None; self.index={}
        if self.tar:
            for m in self.tar.getmembers():
                n=PurePosixPath(m.name).as_posix(); check(path_ok(n),f'Unsafe archive name {n}')
                if m.isdir(): continue
                check(m.isfile() and n not in self.index,f'Nonregular or duplicate artifact {n}')
                self.index[n]=m
    def get(self,n):
        if self.tar: return self.tar.extractfile(self.index[n]).read()
        p=self.path/n; check(p.is_file() and p.resolve().is_relative_to(self.path.resolve()),f'Missing/unsafe {n}'); return p.read_bytes()
    def has(self,n): return n in self.index if self.tar else (self.path/n).is_file()
    def close(self):
        if self.tar: self.tar.close()

def snapshot(a,case,kind):
    expected=js(a.get(case+f'/input_{kind}.json'))
    file=case+f'/input_{kind}.tar.gz'
    if kind=='adapted' and not a.has(file): file=case+'/input_original.tar.gz'
    seen={}; sources={}
    with tarfile.open(fileobj=io.BytesIO(a.get(file)),mode='r:gz') as t:
        for m in t:
            n=PurePosixPath(m.name).as_posix(); check(path_ok(n),f'Unsafe snapshot path {n}')
            if m.isdir(): continue
            check(n not in seen,f'Duplicate snapshot path {n}')
            if m.issym(): seen[n]={'symlink':m.linkname}
            else:
                check(m.isfile(),f'Unsupported snapshot member {n}')
                b=t.extractfile(m).read(); seen[n]={'sha256':sha(b)}
                if n.endswith(('.rs','.c','.h','.cpp','.cc')): sources[n]=b.decode(errors='replace')
    check(seen==expected,f'Snapshot hash mismatch {case} {kind}')
    return seen,sources

def diagnostic_records(name,stderr,sources):
    # Classify one primary diagnostic at a time; don't match allocation history,
    # benchmark identifiers, comments elsewhere, or oracle labels.
    starts=list(re.finditer(r'^error: (memory leaked:.*|Undefined Behavior:.*)$',stderr,re.M))
    out=[]; evidence=[]
    for i,m in enumerate(starts):
        block=stderr[m.start():starts[i+1].start() if i+1<len(starts) else len(stderr)]
        head=m.group(1); primary=re.split(r'(?m)^help: |^\s*= help: |^\s*= note: BACKTRACE',block,maxsplit=1)[0]
        # Foreign trace precedes the primary error in MiriLLI.
        prev=stderr[starts[i-1].end() if i else 0:m.start()]
        trace=prev[prev.rfind('---- Foreign Error Trace ----'):] if '---- Foreign Error Trace ----' in prev else ''
        sig=sha((trace+block).encode()); suggestion='REVIEW'; decision=''; reason=''
        if head.startswith('memory leaked:'):
            suggestion=decision='ML'; reason='Explicit memory leak diagnostic.'
        elif re.search(r'which is (C|Rust) heap memory, using (?!\1)(C|Rust) heap deallocation operation',head):
            suggestion=decision='AM'; reason='Explicit incompatible C/Rust heap deallocation.'
        elif 'has been freed' in head:
            if '__rust_dealloc(' in primary and 'library/alloc/src/alloc.rs:' in primary:
                suggestion=decision='DF'; reason='Primary error span is Rust deallocation of a freed allocation.'
            elif 'let len = strlen(ptr)' in primary and 'library/alloc/src/ffi/c_str.rs:' in primary:
                suggestion=decision='UAF'; reason='Primary error span is strlen reading a freed allocation.'
            elif 'out-of-bounds pointer use:' in head:
                suggestion='OTHER_UB or UAF'; reason='Pointer validity failure; inspect whether a memory access actually occurred.'
            else:
                suggestion='DF or UAF'; reason='Inspect the operation at the primary span / foreign trace, not allocation history.'
        elif 'incorrect layout on deallocation' in head:
            suggestion=decision='OTHER_UB'; reason='Layout mismatch alone is not cross-allocator mismatch.'
        else:
            reason='Unrecognized UB; review against property definitions.'
        key=f'{name}#{i+1}'
        out.append(dict(diagnostic_id=key,test_name=name,diagnostic_sha256=sig,suggestion=suggestion,decision=decision,reason=reason,diagnostic=head))
        # Include the complete error and source lines for human review, no ground truth.
        evidence.append(f'\n## {key}\n\nSuggestion: {suggestion}\n\n```text\n{trace}{block}\n```\n')
        if not decision:
            for p,s in sorted(sources.items()):
                if not p.startswith('tests_and_target_repos/'+name+'/') and p not in trace: continue
                evidence.append(f'\nSource: `{p}`\n\n```text\n'+ '\n'.join(f'{j:4d} | {line}' for j,line in enumerate(s.splitlines(),1))+'\n```\n')
    return out,evidence

def metric(scope,mode,prop,tool,pairs):
    tp=sum(y and p for y,p in pairs); fp=sum(not y and p for y,p in pairs); tn=sum(not y and not p for y,p in pairs); fn=sum(y and not p for y,p in pairs)
    def div(x,y): return 100*x/y if y else None
    return dict(scope=scope,mode=mode,property=prop,tool=tool,N=len(pairs),TP=tp,FP=fp,TN=tn,FN=fn,Precision=div(tp,tp+fp),Recall=div(tp,tp+fn),Accuracy=div(tp+tn,len(pairs)),F1=div(2*tp,2*tp+fp+fn),Specificity=div(tn,tn+fp))
def fmt(v): return 'N/A' if v is None else f'{v:.2f}' if isinstance(v,float) else str(v)
def table(rows,fields):
    return '| '+' | '.join(fields)+' |\n| '+' | '.join(['---']*len(fields))+' |\n'+''.join('| '+' | '.join(fmt(r[f]).replace('|','\\|').replace('\n',' ') for f in fields)+' |\n' for r in rows)+'\n'

def main():
    p=argparse.ArgumentParser(description=__doc__); p.add_argument('--run',type=Path); p.add_argument('--out',type=Path); args=p.parse_args()
    run=args.run or Path((BASE/'metadata/LATEST_FULL_V2_RUN.txt').read_text().strip()); out=args.out or (run/'rq3_raw_only' if run.is_dir() else run.parent/(run.stem+'_evaluation')); out.mkdir(parents=True,exist_ok=True)
    a=Archive(run); prov=js(a.get('provenance.json')); val=js(a.get('RUN_VALIDATION.json')); runner=sha(a.get('runner.py')); v2=runner==V2
    check(v2,'Unexpected runner hash; expected original V2 full runner')
    check(prov['runner_sha256']==runner and prov['image_id']==IMAGE and prov['reference_commit']==REF,'Provenance mismatch')
    if v2: check(prov['mode']=='full175' and prov['offline_only'] is True,'Need full offline V2 run')
    check(prov['oracle_sha256']==ORACLE and prov['rq1_sha256']==RQ1,'Reference provenance mismatch')
    ob=a.get('oracle.csv'); qb=a.get('RQ1_REFERENCE.tsv'); rb=a.get('results.tsv')
    check(sha(ob)==ORACLE and sha(qb)==RQ1,'Frozen reference hash mismatch')
    oracle=read_rows(ob); names=sorted(r['test_name'] for r in oracle); check(len(names)==len(set(names))==175 and all(path_ok(n) for n in names),'Wrong oracle cohort')
    check(Counter(n.split('/')[0] for n in names)==Counter(FAMILIES),'Wrong families')
    truth={r['test_name']:{p:int(r[COLS[p]])>0 for p in PROPS} for r in oracle}
    cq={}; qrows=read_rows(qb,'\t'); check(len(qrows)==700,'Unexpected CQPL reference rows')
    for r in qrows:
        n=r['target_id']; prop={'ALLOC_MISMATCH':'AM'}.get(r['property'],r['property']); k=(n,prop)
        check(n in truth and prop in PROPS and k not in cq and r['primary']=='true' and r['execution_status']=='OK','Invalid CQPL row')
        check(r['oracle_positive'] in ('true','false') and (r['oracle_positive']=='true')==truth[n][prop],'CQPL oracle discrepancy')
        check(r['operational_detection'] in ('true','false'),'Invalid CQPL prediction'); cq[k]=r['operational_detection']=='true'
    rows=read_rows(rb,'\t'); rr={r['test_name']:r for r in rows}; check(len(rows)==175 and sorted(rr)==names,'Incomplete or duplicated result cohort')
    check(val['rows']==val['unique_projects']==val['inputs_verified']==175 and val['all_projects_attempted'] is True and val['extern_replacements']==87,'Failed run validation')
    check(sum(int(r['extern_replacements']) for r in rows)==87,'Wrong extern edit count')
    if v2:
        check(val['build_adaptations']==val['build_adapted_with_bitcode']==27 and val['external_fixture_runtime_body']==4 and not val['missing_bitcode'] and not val['input_integrity_failures'],'V2 build validation failed')
        check(sum(int(r['build_adaptations']) for r in rows)==27 and sum(int(r['external_fixture_runtime_body']) for r in rows)==4,'V2 row totals mismatch')
        plan=js(a.get('BUILD_ADAPTATION_PLAN.json')); check(len(plan)==27,'Build plan mismatch')
        # Read only a literal from the hash-pinned runner, never execute archived code.
        tree=ast.parse(a.get('runner.py').decode()); trusted=next(ast.literal_eval(x.value) for x in tree.body if isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='BUILD_PLAN' for t in x.targets))
        check(plan==trusted,'Build plan differs from pinned runner')
    else: plan={}
    summary=js(a.get('STATUS_SUMMARY.json'))
    for s in ['ALL',*FAMILIES]: check(summary[s]==dict(Counter(r['status'] for r in rows if s=='ALL' or r['family']==s)),f'Status summary mismatch {s}')
    diagnostics=[]; evidence=[]; bc_count=0; exclusions=[]; fixture=set(); usable=set()
    for n in names:
        r=rr[n]; case='cases/'+n; j=js(a.get(case+'/result.json'))
        check({k:str(v) for k,v in j.items()}==r,f'TSV/JSON mismatch {n}')
        check(r['input_integrity']=='OK' and r['family']==n.split('/')[0],f'Invalid input/family {n}')
        orig,original_src=snapshot(a,case,'original'); adapted,src=snapshot(a,case,'adapted')
        check(orig.keys()==adapted.keys(),f'Input file set changed {n}')
        extern_count=0; build_count=0
        for file in orig:
            if orig[file]==adapted[file]: continue
            check(not file.endswith(('Cargo.toml','Cargo.lock')) and file.startswith('tests_and_target_repos/'+n+'/'),f'Unexpected input change {file}')
            if file in plan:
                build_count+=1
                check(orig[file]['sha256']==plan[file]['sha256'] and adapted[file]['sha256']==plan[file]['adapted_sha256'],f'Build edit hash mismatch {file}')
            else:
                check(file.endswith('.rs') and file in original_src and file in src,f'Unexpected non-Rust edit {file}')
                raw=original_src[file].encode(); check(sha(raw)==orig[file]['sha256'],f'Non-UTF8 changed source {file}')
                changed,count=re.subn(rb'(?m)^([ \t]*)unsafe[ \t]+(extern[ \t]+"C"[ \t]*\{)',rb'\1\2',raw)
                check(count>0 and sha(changed)==adapted[file]['sha256'],f'Unexpected syntax adaptation {file}'); extern_count+=count
        check(extern_count==int(r['extern_replacements']) and build_count==int(r.get('build_adaptations',0)),f'Edit count mismatch {n}')
        if r.get('external_fixture_runtime_body')=='1': fixture.add(n)
        if a.has(case+'/bitcode_inventory.json'):
            inv=js(a.get(case+'/bitcode_inventory.json')); check(len(inv)==int(r['bitcode_count']),f'Bitcode count mismatch {n}')
            for b in inv:
                check(path_ok(b['artifact']) and '/' not in b['artifact'],'Unsafe bitcode name'); raw=a.get(case+'/bitcode/'+b['artifact']); check(len(raw)==b['size'] and sha(raw)==b['sha256'],f'Bitcode hash mismatch {n}'); bc_count+=1
        elif r['bitcode_count'] not in ('','0'): raise ValueError(f'Missing bitcode inventory {n}')
        if r['status'] in USEFUL:
            check(r['runner_started']=='1' and r['stage']=='mirilli','Invalid analysis status '+n); usable.add(n)
        if a.has(case+'/mirilli.stderr.log'):
            err=a.get(case+'/mirilli.stderr.log').decode(errors='replace'); rc=a.get(case+'/mirilli.exit_code.txt').decode().strip(); check(rc==r['exit_code'],f'Exit mismatch {n}')
            ds,ev=diagnostic_records(n,err,src)
            if r['status'] in USEFUL:
                check(len(ds)==int(r['raw_ml'])+int(r['raw_ub']),f'Diagnostic count mismatch {n}')
                check((r['status']=='EXIT_ZERO' and rc=='0' and not ds) or (r['status']=='DIAGNOSTIC_REVIEW' and rc!='0' and ds),f'Inconsistent diagnostic status {n}')
                diagnostics+=ds; evidence+=ev
            else:
                check(not ds,f'Partial diagnostics on failed run require separate policy {n}')
        if n not in usable:
            exclusions.append(dict(test_name=n,status=r['status'],stage=r['stage'],reason='Not an evaluable execution under this protocol'))

    # No review TSV is loaded or written. Categorization uses only the primary error header.
    raw_labels=('ML','AM','FREED','OTHER_UB')
    def raw_label(d):
        h=d['diagnostic']
        if h.startswith('memory leaked:'): return 'ML'
        if re.search(r'which is (C|Rust) heap memory, using (?!\1)(C|Rust) heap deallocation operation',h): return 'AM'
        if 'has been freed' in h: return 'FREED'
        return 'OTHER_UB'
    pred={n:set() for n in names}
    # These are automatic evidence rules from the original parser, not manually supplied labels.
    direct={n:set() for n in names}
    rawrows=[]
    for d in diagnostics:
        n=d['test_name']; lab=raw_label(d); pred[n].add(lab)
        evidence_rule=d['decision'] if lab=='FREED' and d['decision'] in ('DF','UAF') else ''
        if evidence_rule: direct[n].add(evidence_rule)
        rawrows.append(dict(test_name=n,diagnostic_id=d['diagnostic_id'],raw_category=lab,automatic_DF_UAF_evidence=evidence_rule,diagnostic_sha256=d['diagnostic_sha256'],diagnostic=d['diagnostic']))
    check(len(rawrows)==115 and len({d['test_name'] for d in rawrows})==113,'Unexpected diagnostic total')
    check(sha(rb)=='5b2a55d50c147894f79b28745ebbf81a7684229ad05bfeae7f35b5cfe5e744dd','Unexpected run results hash')
    scopes={'ALL':set(names),'FFI':{n for n in names if rr[n]['family']!='a-code_full_rust'},'PURE_RUST':{n for n in names if rr[n]['family']=='a-code_full_rust'},**{f:{n for n in names if rr[n]['family']==f} for f in FAMILIES if f!='a-code_full_rust'},'FFI_WITHOUT_EXTERNAL_FIXTURES':{n for n in names if rr[n]['family']!='a-code_full_rust'}-fixture}
    metrics=[]; e2e=[]; cov=[]; rawcounts=[]; bounds=[]
    groups=[('ML',('ML',),'ML'),('AM',('AM',),'AM'),('DF/UAF proxy',('DF','UAF'),'FREED')]
    def add_e2e(scope,label,tool,full):
        m=metric(scope,'raw',label,tool,full)
        e2e.append(dict(scope=scope,property=label,tool=tool,Oracle_positives=m['TP']+m['FN'],Detected=m['TP'],Not_detected=m['FN'],Recall=m['Recall']))
    for scope,ns in scopes.items():
        eligible=sorted(ns & usable)
        cov.append(dict(scope=scope,N=len(ns),Diagnostic=sum(rr[n]['status']=='DIAGNOSTIC_REVIEW' for n in ns),Exit_zero=sum(rr[n]['status']=='EXIT_ZERO' for n in ns),Unsupported=len(ns-usable),Paired=len(eligible),Coverage_pct=100*len(eligible)/len(ns)))
        for lab in raw_labels:
            rawcounts.append(dict(scope=scope,category=lab,Diagnostic_messages=sum(d['test_name'] in ns and d['raw_category']==lab for d in rawrows),Positive_projects=sum(lab in pred[n] for n in ns)))
        for tool in ('CQPL','MiriLLI'):
            total=[]; full_total=[]
            for label,ps,lab in groups:
                def pair(n):
                    return (any(truth[n][p] for p in ps),any(cq[n,p] for p in ps) if tool=='CQPL' else lab in pred[n])
                pairs=[pair(n) for n in eligible]; full=[pair(n) for n in sorted(ns)]
                metrics.append(metric(scope,'raw',label,tool,pairs)); add_e2e(scope,label,tool,full)
                total+=pairs; full_total+=full
            metrics.append(metric(scope,'raw','Total (includes proxy)',tool,total)); add_e2e(scope,'Total (includes proxy)',tool,full_total)
        # Separate exact CQPL property metrics, and transparent incomplete MiriLLI evidence.
        for prop in ('DF','UAF'):
            m=metric(scope,'fine',prop,'CQPL',[(truth[n][prop],cq[n,prop]) for n in eligible])
            metrics.append(m)
            confirmed={n for n in eligible if prop in direct[n]}
            unknown={n for n in eligible if 'FREED' in pred[n] and not direct[n]}
            pos=sum(truth[n][prop] for n in eligible)
            tp=sum(truth[n][prop] for n in confirmed); fp=len(confirmed)-tp
            up=sum(truth[n][prop] for n in unknown); un=len(unknown)-up
            # Ranges are marginal, not simultaneous across DF and UAF.
            bounds.append(dict(scope=scope,property=prop,N=len(eligible),Oracle_positives=pos,Rule_positive=len(confirmed),Rule_TP=tp,Rule_FP=fp,Unresolved_projects=len(unknown),Unresolved_oracle_positive=up,Unresolved_oracle_negative=un,Recall_lower=100*tp/pos if pos else None,Recall_upper=100*(tp+up)/pos if pos else None))
    write_rows(out/'RQ3_RAW_DIAGNOSTICS.tsv',rawrows,list(rawrows[0]))
    write_rows(out/'RQ3_RAW_METRICS.csv',metrics,list(metrics[0]),',')
    write_rows(out/'RQ3_RAW_END_TO_END.csv',e2e,list(e2e[0]),',')
    write_rows(out/'RQ3_RAW_COVERAGE.tsv',cov,list(cov[0]))
    write_rows(out/'RQ3_RAW_COUNTS.tsv',rawcounts,list(rawcounts[0]))
    write_rows(out/'RQ3_DF_UAF_EVIDENCE.tsv',bounds,list(bounds[0]))
    write_rows(out/'RQ3_RAW_EXCLUSIONS.tsv',exclusions,['test_name','status','stage','reason'])
    text=['# RQ3 — CQPL vs MiriLLI: raw-output evaluation\n',
          '**No manual review / no revised oracle.** This report reads the original V2 run, frozen oracle and frozen CQPL reference only. The previous proposed review TSV is not read. Fine-grained MiriLLI DF/UAF results are not finalized.\n',
          f'Results SHA-256: `{sha(rb)}`. Projects: 175. Verified snapshots: 175 (original and adapted). Verified bitcode files: {bc_count}.',
          'Unit: project-property (binary presence). A zero diagnostic is an operational non-detection, not proof of safety. Unsupported executions are excluded from paired matrices; end-to-end recall counts confirmed matching diagnostics against the full oracle.',
          'ML and AM use explicit diagnostic headers. FREED matches the text `has been freed` in a primary UB header, including pointer-validity failures. DF/UAF proxy compares that raw signal against the union of oracle DF and UAF and CQPL DF and UAF. This proxy is NOT an exact semantic classification; totals containing it must not be presented as four-property results. Other UB is not mapped to the four properties. Percentages are micro-aggregated; undefined ratios are N/A.',
          'Separate DF/UAF evidence uses fixed primary-span rules: Rust `__rust_dealloc` in alloc.rs for DF, and `let len = strlen(ptr)` in alloc/src/ffi/c_str.rs for UAF, in a freed-allocation error. All other freed-allocation diagnostics remain unresolved, without using project names or oracle labels to assign categories. The reported recall interval is conditional on those rules, allowing each unresolved project to be positive or negative for that property; it is not a statistical confidence interval.',
          '## Execution coverage\n',table(cov,list(cov[0])),
          '## Raw diagnostics by scope\n',table(rawcounts,list(rawcounts[0]))]
    for scope in scopes:
        text += [f'## {scope} — paired comparison (ML, AM, and DF/UAF diagnostic proxy)\n',table([r for r in metrics if r['scope']==scope and r['mode']=='raw'],list(metrics[0])[2:]),
                 f'## {scope} — end-to-end diagnostic recall\n',table([r for r in e2e if r['scope']==scope],list(e2e[0])[1:]),
                 f'## {scope} — incomplete separate DF/UAF evidence\n',table([r for r in bounds if r['scope']==scope],list(bounds[0])[1:])]
    text += ['## CQPL exact DF and UAF metrics (same evaluable projects)\n',table([r for r in metrics if r['mode']=='fine'],['scope',*list(metrics[0])[2:]]),
             '## Unsupported projects\n',table(exclusions,['test_name','status','stage','reason'])]
    (out/'RQ3_TABLES_RAW.md').write_text('\n\n'.join(text)+'\n')
    dump(out/'RQ3_RAW_VALIDATION.json',dict(run=str(run),runner_sha256=runner,results_sha256=sha(rb),oracle_sha256=sha(ob),rq1_sha256=sha(qb),projects=175,archived_snapshots_verified=175,bitcode_files_verified=bc_count,evaluable_projects=len(usable),diagnostic_rows=len(rawrows),manual_review_used=False,fine_grained_metrics_finalized=False))
    a.close()
    print(f'REPORT: {out / "RQ3_TABLES_RAW.md"}')
    print(f'Evaluable: {len(usable)}; unsupported: {len(names)-len(usable)}; diagnostic messages: {len(rawrows)}; manual review used: False')

if __name__=='__main__': main()
