#!/usr/bin/env python3
"""Automatic diagnostic-operation mapping for CQPL/MiriLLI RQ3.
No external review labels are accepted. No oracle labels enter the classifier.
Python 3.9+, standard library. Rules apply to the observed MiriLLI V2 format.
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

def classify_operation(head, primary, trace, sources):
    """Return label, rule and evidence; unknown formats remain unresolved."""
    if head.startswith('memory leaked:'):
        return 'ML','explicit leak header',head
    if re.search(r'which is (C|Rust) heap memory, using (?!\1)(C|Rust) heap deallocation operation',head):
        return 'AM','explicit incompatible heap header',head
    if 'has been freed' not in head:
        if any(x in head for x in ('incorrect layout on deallocation','`realloc` with a size of zero','using uninitialized data, but this operation requires initialized memory')):
            return 'OTHER_UB','explicit non-target UB header',head
        return '', 'unrecognized UB header',head
    span=re.search(r'(?m)^\s*\d+\s*\| (.*)\n\s*\| ([ _]*)(\^+)',primary)
    expr=''
    if span:
        line,offset,caret=span.groups()
        expr=line[len(offset):] if '_' in offset else line[len(offset):len(offset)+len(caret)]
        expr=expr.strip()
    if head.startswith('Undefined Behavior: out-of-bounds pointer use:'):
        if 'library/alloc/src/boxed.rs:' in primary and expr=='Box(unsafe { Unique::new_unchecked(raw) }, alloc)':
            return 'OTHER_UB','Box pointer validity check before deallocation/access',expr
        return '', 'unresolved pointer validity failure',expr
    if not head.startswith('Undefined Behavior: memory access failed:'):
        return '', 'unrecognized freed-allocation header',head
    if expr:
        if re.fullmatch(r'__rust_dealloc\(.*\)',expr) and 'library/alloc/src/alloc.rs:' in primary:
            return 'DF','Rust deallocation primary span',expr
        if re.fullmatch(r'free\(.*\)',expr):
            return 'DF','free primary span',expr
        if re.fullmatch(r'\*[A-Za-z_]\w*|\*\(.+\)',expr):
            return 'UAF','dereference primary span',expr
        if re.match(r'(?:(?:std|core)::)?ptr::(?:read|read_volatile)\(',expr):
            return 'UAF','pointer read primary span',expr
        if re.match(r'(?:strlen|memcpy|memcmp|memset|memchr|write)\(',expr):
            return 'UAF','memory-accessing library call primary span',expr
        return '', 'unrecognized primary operation',expr
    # No Rust span. Prefer the actual LLVM operation in the foreign trace.
    op=re.search(r'(?m)^@\s+((?:%[^\n=]+\s*=\s*)?load\s+[^\n]+|store\s+[^\n]+)$',trace)
    if op:
        return 'UAF','foreign LLVM load/store',op.group(1)
    # Resolve the first C location recorded in the trace, not a project label.
    loc=re.search(r'(?m)^/case/([^\n:]+\.(?:c|cpp|cc)):(\d+):(\d+)\s*$',trace)
    if loc:
        path,row,col=loc.groups(); source=sources.get(path)
        if source is not None and 1<=int(row)<=len(source.splitlines()):
            line=source.splitlines()[int(row)-1]; operation=line[int(col)-1:].strip()
            if re.fullmatch(r'free\([^;]+\);',operation):
                return 'DF','foreign trace resolves to C free statement',f'{path}:{row}:{col}: {operation}'
    return '', 'unresolved foreign operation',trace


def diagnostic_records(name,stderr,sources):
    starts=list(re.finditer(r'^error: (memory leaked:.*|Undefined Behavior:.*)$',stderr,re.M))
    out=[]; evidence=[]
    for i,m in enumerate(starts):
        block=stderr[m.start():starts[i+1].start() if i+1<len(starts) else len(stderr)]
        head=m.group(1)
        primary=re.split(r'(?m)^help: |^\s*= help: |^\s*= note: BACKTRACE',block,maxsplit=1)[0]
        prev=stderr[starts[i-1].end() if i else 0:m.start()]
        trace=prev[prev.rfind('---- Foreign Error Trace ----'):] if '---- Foreign Error Trace ----' in prev else ''
        sig=sha((trace+block).encode()); decision,rule,operation=classify_operation(head,primary,trace,sources)
        key=f'{name}#{i+1}'
        out.append(dict(diagnostic_id=key,test_name=name,diagnostic_sha256=sig,suggestion=decision or 'UNRESOLVED',decision=decision,reason=rule,diagnostic=head,operation=operation))
        evidence.append(f'\n## {key}\n\nAutomatic label: {decision or "UNRESOLVED"}. Rule: {rule}. Operation: `{operation}`\n\n```text\n{trace}{block}\n```\n')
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
    run=args.run or Path((BASE/'metadata/LATEST_FULL_V2_RUN.txt').read_text().strip()); out=args.out or (run/'rq3_automatic_operations' if run.is_dir() else run.parent/(run.stem+'_evaluation')); out.mkdir(parents=True,exist_ok=True)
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
    decision_file=out/'RQ3_AUTOMATIC_DIAGNOSTICS.tsv'
    write_rows(decision_file,diagnostics,[*REVIEW_FIELDS,'operation'])
    (out/'RQ3_DIAGNOSTIC_EVIDENCE.md').write_text('# Diagnostic evidence (no oracle labels)\n'+''.join(evidence))
    pending={d['test_name'] for d in diagnostics if not d['decision']}; pred={n:set() for n in names}
    for d in diagnostics:
        if d['decision'] in PROPS: pred[d['test_name']].add(d['decision'])
    paired=usable-pending
    for n in sorted(pending): exclusions.append(dict(test_name=n,status=rr[n]['status'],stage='semantic_review',reason='Unresolved diagnostic; excluded from paired tables'))
    final=v2 and not pending
    # Report end-to-end detection separately. Unknown labels never count as confirmed reports.
    scopes={'ALL':set(names),'FFI':{n for n in names if rr[n]['family']!='a-code_full_rust'},'PURE_RUST':{n for n in names if rr[n]['family']=='a-code_full_rust'},**{f:{n for n in names if rr[n]['family']==f} for f in FAMILIES},'FFI_WITHOUT_EXTERNAL_FIXTURES':{n for n in names if rr[n]['family']!='a-code_full_rust'}-fixture}
    metrics=[]; e2e=[]; cov=[]; classifications=[]
    for n in names:
        for prop in PROPS:
            classifications.append(dict(test_name=n,property=prop,oracle_positive=int(truth[n][prop]),cqpl_positive=int(cq[n,prop]),mirilli_confirmed_positive=int(prop in pred[n]),paired_eligible=int(n in paired),status=rr[n]['status'],pending_review=int(n in pending)))
    for scope,ns in scopes.items():
        eligible=sorted(ns & paired); cov.append(dict(scope=scope,N=len(ns),Diagnostic=sum(rr[n]['status']=='DIAGNOSTIC_REVIEW' for n in ns),Exit_zero=sum(rr[n]['status']=='EXIT_ZERO' for n in ns),Unavailable=len(ns-usable),Pending=len(ns&pending),Paired=len(eligible),Coverage_pct=100*len(ns&usable)/len(ns) if ns else None))
        for mode,groups in [('fine',[(p,(p,)) for p in PROPS]),('harmonized',[('ML',('ML',)),('DF',('DF',)),('UAF/AM',('UAF','AM'))])]:
            for tool in ('CQPL','MiriLLI'):
                total=[]; full=[]
                for label,ps in groups:
                    def pair(n): return (any(truth[n][p] for p in ps),any(cq[n,p] if tool=='CQPL' else p in pred[n] for p in ps))
                    pairs=[pair(n) for n in eligible]; total+=pairs; metrics.append(metric(scope,mode,label,tool,pairs))
                    fpairs=[pair(n) for n in sorted(ns)]; full+=fpairs
                    m=metric(scope,mode,label,tool,fpairs); e2e.append(dict(scope=scope,mode=mode,property=label,tool=tool,Oracle_positives=m['TP']+m['FN'],Detected=m['TP'],Not_detected=m['FN'],Recall=m['Recall']))
                metrics.append(metric(scope,mode,'Total',tool,total)); m=metric(scope,mode,'Total',tool,full); e2e.append(dict(scope=scope,mode=mode,property='Total',tool=tool,Oracle_positives=m['TP']+m['FN'],Detected=m['TP'],Not_detected=m['FN'],Recall=m['Recall']))
    fields=list(metrics[0]); write_rows(out/'RQ3_METRICS.csv',metrics,fields,','); write_rows(out/'RQ3_END_TO_END.csv',e2e,list(e2e[0]),','); write_rows(out/'RQ3_COVERAGE.tsv',cov,list(cov[0])); write_rows(out/'RQ3_CLASSIFICATION.tsv',classifications,list(classifications[0])); write_rows(out/'RQ3_EXCLUSIONS.tsv',exclusions,['test_name','status','stage','reason'])
    text=['# RQ3 — CQPL vs MiriLLI\n',f'**Status: {"AUTOMATIC MAPPING COMPLETE (rule-based; not independently validated)" if final else "PROVISIONAL — not for publication"}.**\n',f'Run: `{run.name}`. Results SHA-256: `{sha(rb)}`.\n',f'Pending diagnostic projects: {len(pending)}. Verified archived bitcode files: {bc_count}.\n', 'No manual review file is read. Classifier uses primary UB headers, highlighted operations and foreign trace (one C source location resolved against the archived input). Rules were developed after inspecting this run; independent semantic validation is not certified. Pointer-validity failures before actual access/deallocation, layout mismatches, zero-size realloc and uninitialized reads are classified OTHER_UB. Unit: project-property, independent ML/DF/UAF/AM labels. Paired tables use the same evaluable, semantically resolved projects for both tools. A missing diagnostic is an operational non-detection, not proof of safety; first-error termination and single execution restrict dynamic coverage. Unsupported/build failures are excluded from paired matrices, never imputed as TN. End-to-end recall uses the full oracle denominator; unresolved labels can make MiriLLI recall a lower bound. All percentages use micro aggregation for Total; undefined ratios are N/A. Four external-fixture cases in V2 may have different body visibility; the sensitivity scope excludes them. Bitcode hashes verify preservation, not actual interpreter engagement.\n','## Execution coverage\n',table(cov,list(cov[0]))]
    for scope in scopes:
        for mode in ('fine','harmonized'):
            text += [f'## {scope} — {mode} paired comparison\n',table([r for r in metrics if r['scope']==scope and r['mode']==mode],fields[2:])]
        text += [f'## {scope} — end-to-end recall (fine)\n',table([r for r in e2e if r['scope']==scope and r['mode']=='fine'],list(e2e[0])[2:])]
    text += ['## Family-level paired micro totals (fine)\n',table([r for r in metrics if r['scope'] in FAMILIES and r['mode']=='fine' and r['property']=='Total'],['scope','tool',*fields[4:]]),'## Exclusions\n',table(exclusions,['test_name','status','stage','reason'])]
    (out/'RQ3_TABLES.md').write_text('\n'.join(text)); dump(out/'RQ3_EVALUATION_VALIDATION.json',dict(run=str(run),runner_sha256=runner,results_sha256=sha(rb),oracle_sha256=sha(ob),rq1_sha256=sha(qb),automatic_diagnostics_sha256=sha(decision_file.read_bytes()),manual_review_used=False,projects=175,archived_snapshots_verified=175,bitcode_files_verified=bc_count,evaluable_projects=len(usable),pending_projects=len(pending),paired_projects=len(paired),diagnostic_rows=len(diagnostics),metrics_finalized=final))
    a.close(); print(f'REPORT: {out / "RQ3_TABLES.md"}\nAUTOMATIC DIAGNOSTICS: {decision_file}\nPending projects: {len(pending)}; paired projects: {len(paired)}; finalized: {final}')
    if pending: raise SystemExit('Unresolved diagnostic operations remain; metrics provisional.')

if __name__=='__main__': main()
