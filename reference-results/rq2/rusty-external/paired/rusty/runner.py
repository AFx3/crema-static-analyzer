#!/usr/bin/env python3
"""RQ3 RUSTY runner: original analyzer, FFIChecker cohort and input snapshots.
Run on the host after sourcing scripts/paths.sh. No oracle labels enter containers.
"""
import csv, difflib, hashlib, json, os, re, shutil, subprocess as sp, sys, time
from collections import Counter
from pathlib import Path
from datetime import datetime

FAMILIES = {'a-code_c_ffi':15, 'a-code_c_to_rust_alloc':16, 'a-code_c_ffi_bodyless_gate':83}
PROPS = {'ML':'ml_count', 'DF':'df_count', 'UAF':'uaf_count', 'AM':'allocator_mismatch_count'}
IMAGE_ID = 'sha256:23f030de6f99c7e48726d28e037a43cfb7fc9ae422ad87a9badde45ef5c83df3'
ORACLE_SHA = '6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a'
RQ1_SHA = '8b9205d2371b3c7717f444f675491f60ea5e60847541c113df598ec0273cdc7c'
FF_SHA = '7b493efa0622d8cb615eacedcb62b378f2eb4251ee3fa706a330a1e5c0b63f84'
COMMIT = '35f791f21658e1648070abeae67083cd0e23f922'
SYM = r'@(?:"([^"\n]+)"|([-A-Za-z$._0-9]+))\s*\('
FUNC = re.compile(r'^(define|declare)\b[^\n]*?'+SYM, re.M)
CALL = re.compile(r'\b(?:call|invoke|callbr)\b[^\n@]*'+SYM)
DIAG = re.compile(r'^(Memory Leak|Double Free|Use-After-Free|Undefined Behavior|Null Pointer) at (.*)$')
FIELDS = ['test_name','status','failed_stage','exit_code','wall_seconds','analysis_seconds','warning_count','pred_ml','pred_df','pred_uaf','pred_am','pred_ub','ub_unknown','invalid_free','npd','ffi_count','selected_defs','adaptations']

def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for chunk in iter(lambda:f.read(1024*1024),b''): h.update(chunk)
    return h.hexdigest()
def read(p, delim='\t'):
    with Path(p).open(newline='') as f: return list(csv.DictReader(f, delimiter=delim))
def write(p, rows, fields, delim='\t'):
    with Path(p).open('w', newline='') as f:
        w=csv.DictWriter(f, fieldnames=fields, delimiter=delim); w.writeheader(); w.writerows(rows)
def dump(p, obj): Path(p).write_text(json.dumps(obj, indent=2)+'\n')
def require(c, msg):
    if not c: raise RuntimeError(msg)
def symbols(text):
    d,u=set(),set()
    for m in FUNC.finditer(text): (d if m[1]=='define' else u).add(m[2] or m[3])
    calls={m[1] or m[2] for m in CALL.finditer(text)}
    return d,u,calls

def compiler_internal(n):
    return (n.startswith(('llvm.', '__rust', 'rust_eh_', 'rust_begin_unwind', 'rust_panic', 'rust_oom', '__rg_', '__rdl_', '__runn', '_Unwind_', '__gcc_', '__gxx_', '__cxa_', '__stack_chk_', '_R'))
            or bool(re.search(r'17h[0-9a-f]{16}E$', n)))

class StageError(Exception):
    def __init__(self, stage, rc): self.stage=stage; self.rc=rc; super().__init__(f'{stage}: {rc}')

def inside():
    out=Path('/output'); project=Path('/tmp/project'); cargo=Path('/tmp/rusty-cargo')
    row={k:'' for k in FIELDS}; row['status']='RUNNER_FAILURE'
    def stage(name, cmd, timeout=300, timed=False):
        cmd=list(map(str,cmd)); full=['timeout','-k','10s',str(timeout)+'s',*cmd]
        if timed: full=['/usr/bin/time','-v','-o',str(out/'runtime.txt'),*full]
        with (out/'commands.jsonl').open('a') as f: f.write(json.dumps({'stage':name,'cmd':full})+'\n')
        start=time.monotonic()
        with (out/(name+'.stdout.log')).open('w') as o,(out/(name+'.stderr.log')).open('w') as e:
            rc=sp.run(full,cwd=project,stdout=o,stderr=e).returncode
        (out/(name+'.exit_code.txt')).write_text(str(rc)+'\n')
        if timed: row['analysis_seconds']=round(time.monotonic()-start,3)
        if rc: raise StageError(name,rc)
    try:
        shutil.copytree('/input',project,ignore=shutil.ignore_patterns('target','.git'))
        cargo.mkdir(); (cargo/'bin').mkdir(); shutil.copy2('/opt/rusty-master/scripts/cc.py',cargo/'bin/cc.py'); (cargo/'bin/cc.py').chmod(0o755)
        os.environ.update(HOME='/tmp',CARGO_HOME=str(cargo),CARGO_NET_OFFLINE='true',LC_ALL='C',
            PATH='/opt/rustup/toolchains/nightly-2023-07-27-x86_64-unknown-linux-gnu/bin:/opt/rusty/bin:/usr/lib/llvm-16/bin:'+os.environ['PATH'])
        for k in ['CARGO_TARGET_DIR','RUSTFLAGS','CARGO_ENCODED_RUSTFLAGS','RUSTC','RUSTC_WRAPPER','RUSTC_WORKSPACE_WRAPPER']: os.environ.pop(k,None)
        stage('cache',['tar','-xf','/cache/registry.tar','-C',cargo])
        idx=cargo/'registry/index'
        if idx.exists() and any(p.name.startswith('github.com-') for p in idx.iterdir()) and not any(p.name.startswith('index.crates.io-') for p in idx.iterdir()):
            os.environ['CARGO_REGISTRIES_CRATES_IO_PROTOCOL']='git'
        if os.environ.get('REGENERATE_LOCK')=='1': (project/'Cargo.lock').unlink(missing_ok=True)
        if not (project/'Cargo.lock').exists(): stage('lock',['cargo','generate-lockfile','--offline'],60)
        stage('metadata',['cargo','metadata','--offline','--locked','--format-version','1'],60)
        metadata=json.loads((out/'metadata.stdout.log').read_text())
        local_targets=set()
        for pkg in metadata['packages']:
            if Path(pkg['manifest_path']).is_relative_to(project):
                local_targets.update(t['name'].replace('-','_') for t in pkg['targets'] if not set(t['kind']) & {'custom-build','proc-macro'})
        shutil.copy2(project/'Cargo.lock',out/'Cargo.lock.before')
        stage('build',['cargo-rusty'])
        shutil.copy2(project/'Cargo.lock',out/'Cargo.lock.after')
        require((out/'Cargo.lock.before').read_bytes()==(out/'Cargo.lock.after').read_bytes(),'Cargo changed the locked dependencies')
        irlist=project/'ir_file.txt'; require(irlist.is_file(),'No IR list produced')
        paths=[x.strip() for x in irlist.read_text().splitlines() if x.strip()]
        require(paths and len(paths)==len(set(paths)),'Empty or duplicate IR list')
        (out/'ir_file.txt').write_text('\n'.join(paths)+'\n')
        irout=out/'ir'; irout.mkdir(); modules=[]; rd=set(); ru=set(); rcalls=set(); cd=set(); cu=set(); ccalls=set(); local_u=set(); local_calls=set()
        for i,p in enumerate(paths):
            path=(project/p).resolve(); require(path.is_relative_to(project),'IR path outside project')
            norm=irout/f'{i:04d}.ll'
            stage(f'ir_{i:04d}',['opt-16','-S','-passes=verify',path,'-o',norm],60)
            text=norm.read_text(errors='replace'); d,u,c=symbols(text)
            native=bool(re.search(r'language: DW_LANG_(?:C(?:\b|[0-9_])|C_plus_plus)',text)) or path.name.endswith('.o.ll')
            rust=bool(re.search(r'language: DW_LANG_Rust\b',text))
            # The original wrapper names native IR <object>.o.ll; Rust output is .ll.
            if native and not rust: lang='C'; cd|=d; cu|=u; ccalls|=c
            elif rust or not native:
                lang='Rust'; rd|=d; ru|=u; rcalls|=c
                if any(path.name==t+'.ll' or path.name.startswith(t+'-') or path.name.startswith(t+'.') for t in local_targets): local_u|=u; local_calls|=c
            else: raise RuntimeError(f'Ambiguous module language: {p}')
            modules.append({'path':p,'normalized':norm.name,'language':lang,'local_rust':lang=='Rust' and any(path.name==t+'.ll' or path.name.startswith(t+'-') or path.name.startswith(t+'.') for t in local_targets),'sha256':sha(path)})
        dump(out/'modules.json',modules)
        # Cross-language symbols with a body, plus direct calls to unresolved
        # externally named functions in local Rust modules. No oracle inputs.
        r2c=(ru & cd); c2r=(cu & rd)
        bodyless={n for n in (local_u & local_calls)-(rd|cd) if not compiler_internal(n)}
        ffi=sorted(r2c|c2r|bodyless)
        dump(out/'ffi_symbols.json',{'rust_to_c':sorted(r2c),'c_to_rust':sorted(c2r),'bodyless':sorted(bodyless),'all_ffi':ffi,'local_targets':sorted(local_targets)})
        row['ffi_count']=len(ffi)
        if not ffi: row['status']='NO_FFI_FOUND'; return row
        (project/'ffi.txt').write_text('\n'.join(ffi)+'\n'); shutil.copy2(project/'ffi.txt',out/'ffi.txt')
        # Check the prior campaign's explicitly native/represented fixture contracts.
        flags=os.environ.get('ADAPTATIONS','').split(',')
        if 'represented_c_bitcode' in flags:
            if 'd3_observe' not in cd: row['status']='REVIEW_C_IR'; return row
        if 'clang_14_to_13_native' in flags:
            objects=list((project/'target').rglob('external.o'))
            if not any(p.open('rb').read(4)==b'\x7fELF' for p in objects) or 'd3_observe' in cd:
                row['status']='REVIEW_NATIVE_EXTERNAL'; return row
        if 'uncompiled_evidence_fixture' in flags and cd:
            row['status']='REVIEW_EVIDENCE_FIXTURE'; return row
        # Do not silently drop native sources that the previous campaign built as IR.
        if any(Path('/input').rglob('*.c')) and not cd and not ({'uncompiled_evidence_fixture','clang_14_to_13_native'} & set(flags)):
            row['status']='REVIEW_C_IR'; return row
        stage('analysis',['rusty','--ffi-file=ffi.txt','--ir-file=ir_file.txt','--dump-selected-ir'],300,True)
        selected=project/'selected.ll'; require(selected.is_file(),'No selected IR')
        shutil.copy2(selected,out/'selected.ll'); sd,su,sc=symbols(selected.read_text(errors='replace'))
        row['selected_defs']=len(sd)
        if not sd or not set(ffi)<=(sd|su) or not (set(ffi)&(sd|sc)):
            row['status']='SELECTION_UNVERIFIED'; return row
        raw=[]; cats=Counter(); unknown=0; invalid=0
        # When debug locations are missing, the printer discards the reason.
        # Recover an AM only if the containing function can be inspected and
        # has a Rust deallocator call but no call to a supplied FFI seed.
        selected_text=selected.read_text(errors='replace')
        # opt accepts either textual LLVM assembly or bitcode (the suffix
        # alone is not authoritative). Preserve the failure log if unreadable.
        model=sp.run(['opt-16','-S','/opt/svf/lib/extapi.bc','-o','-'],capture_output=True,text=True,timeout=60)
        (out/'extapi_read.stderr.log').write_text(model.stderr)
        bodies={}
        for text in [selected_text, model.stdout if model.returncode==0 else '']:
            for m in re.finditer(r'^define\b[^\n]*?'+SYM+r'[^\n]*\{\s*\n(.*?)^\}',text,re.M|re.S):
                name=m[1] or m[2]; calls=symbols(m[3])[2]; bodies.setdefault(name,set()).update(calls)
        proved_raw={n for n,calls in bodies.items() if any(c.startswith('__rust_dealloc') for c in calls) and not set(ffi)&calls}
        dump(out/'ub_provenance.json',{'raw_functions_with_rust_dealloc_and_no_ffi_call':sorted(proved_raw),'extapi_disassembly_exit':model.returncode})
        for line in (out/'analysis.stderr.log').read_text(errors='replace').splitlines():
            m=DIAG.match(line.strip())
            if not m: continue
            kind,detail=m.groups(); raw.append(line)
            if kind=='Undefined Behavior':
                cats['UB']+=1
                mismatch=bool(re.search(r'object alloced in (?:Rust but freed in C/C\+\+|C/C\+\+ but freed in Rust)',detail))
                stack='object allocated on stack but been freed' in detail
                if stack: invalid+=1
                # The only UB emission with an empty message at a known source location
                # is the cross-allocator rule in handleAfterRDealloc.
                raw_fn=re.match(r'raw function (.*?), but the source position is unknown',detail)
                if mismatch or (not stack and (re.fullmatch(r'.+:\d+\s*',detail) or (raw_fn and raw_fn[1] in proved_raw))):
                    cats['AM']+=1
                elif not stack: unknown+=1
            else: cats[{'Memory Leak':'ML','Double Free':'DF','Use-After-Free':'UAF','Null Pointer':'NPD'}[kind]]+=1
        (out/'warnings.txt').write_text('\n'.join(raw)+('\n' if raw else ''))
        row.update(warning_count=len(raw),pred_ml=int(cats['ML']>0),pred_df=int(cats['DF']>0),pred_uaf=int(cats['UAF']>0),pred_am=1 if cats['AM'] else ('' if unknown else 0),pred_ub=int(cats['UB']>0),ub_unknown=unknown,invalid_free=invalid,npd=int(cats['NPD']>0),status='COMPLETED',exit_code=0)
    except StageError as e:
        row.update(failed_stage=e.stage,exit_code=e.rc,status=('ANALYSIS_' if e.stage=='analysis' else 'PREPROCESSING_')+('TIMEOUT' if e.rc==124 else 'FAILURE'))
    except Exception as e:
        (out/'runner_error.txt').write_text(repr(e)+'\n')
    finally: dump(out/'result.json',row)
    return row

def evaluate(run, rows, oracle, ref, ff):
    pred={r['test_name']:r for r in rows}; observations=[]; metrics=[]; coverage=[]; exclusions=[]
    for mode, props, tools in [('fine',['ML','DF','UAF','AM'],['CQPL','RUSTY']),('harmonized',['ML','DF','UAF/AM'],['CQPL','FFIChecker','RUSTY'])]:
        for name,r in pred.items():
            for prop in props:
                gs=['UAF','AM'] if prop=='UAF/AM' else [prop]
                y=int(any(int(oracle[name][PROPS[g]])>0 for g in gs))
                cq=int(any(ref[name,g]['operational_detection'] in ('true','1') for g in gs))
                vals=[r['pred_'+g.lower()] for g in gs]
                rp=(1 if any(str(v)=='1' for v in vals) else (0 if all(str(v)=='0' for v in vals) else '')) if r['status']=='COMPLETED' else ''
                fp=ff[name]['pred_'+('uaf' if prop=='UAF/AM' else prop.lower())] if mode=='harmonized' else ''
                observations.append(dict(mode=mode,project=name,family=name.split('/')[0],property=prop,oracle=y,CQPL=cq,FFIChecker=fp,RUSTY=rp,status=r['status']))
        base=[o for o in observations if o['mode']==mode]
        # A common complete-project cohort per comparison, all properties known.
        eligible={n for n in pred if all(o['RUSTY']!='' for o in base if o['project']==n)}
        for n,r in pred.items():
            if n not in eligible:
                exclusions.append(dict(mode=mode,project=n,status=r['status'],reason=r['status'] if r['status']!='COMPLETED' else 'AMBIGUOUS_UB',unknown_properties=';'.join(o['property'] for o in base if o['project']==n and o['RUSTY']=='')))
        for o in base:
            o['paired']=int(o['project'] in eligible)
            for t in ['CQPL','FFIChecker','RUSTY']:
                v=o[t]; o[t+'_classification']=('TP' if int(v) else 'FN') if v!='' and o['oracle'] else (('FP' if int(v) else 'TN') if v!='' else '')
        for scope in ['ALL',*FAMILIES]:
            subset=[o for o in base if scope=='ALL' or o['family']==scope]
            paired=[o for o in subset if o['project'] in eligible]
            coverage.append(dict(mode=mode,scope=scope,planned_projects=len({o['project'] for o in subset}),paired_projects=len({o['project'] for o in paired})))
            for prop in [*props,'Total','ANY']:
                selected=[o for o in paired if prop in ('Total','ANY') or o['property']==prop]
                if prop=='ANY':
                    selected=[{k:int(any(int(o[k]) for o in paired if o['project']==n)) for k in ['oracle',*tools]} for n in sorted({o['project'] for o in paired})]
                for t in tools:
                    c=Counter(('TP' if int(o[t]) else 'FN') if int(o['oracle']) else ('FP' if int(o[t]) else 'TN') for o in selected)
                    tp,fp,tn,fn=[c[k] for k in ['TP','FP','TN','FN']]
                    pct=lambda a,b: 100*a/b if b else None
                    metrics.append(dict(mode=mode,scope=scope,unit='project' if prop=='ANY' else 'project-property',property=prop,tool=t,N=len(selected),TP=tp,FP=fp,TN=tn,FN=fn,Precision=pct(tp,tp+fp),Recall=pct(tp,tp+fn),Accuracy=pct(tp+tn,len(selected)),F1=pct(2*tp,2*tp+fp+fn),Specificity=pct(tn,tn+fp)))
    write(run/'RQ3_CLASSIFICATION.tsv',observations,list(observations[0])); write(run/'RQ3_METRICS.csv',metrics,list(metrics[0]),','); write(run/'RQ3_COVERAGE.tsv',coverage,list(coverage[0]))
    write(run/'RQ3_EXCLUSIONS.tsv',exclusions,['mode','project','status','reason','unknown_properties'])
    write(run/'RQ3_DISAGREEMENTS.tsv',[o for o in observations if o['paired'] and (int(o['CQPL'])!=int(o['RUSTY']) or (o['mode']=='harmonized' and int(o['FFIChecker'])!=int(o['RUSTY'])))],list(observations[0]))
    property_coverage=[]
    for mode in ('fine','harmonized'):
        base=[o for o in observations if o['mode']==mode]
        for prop in sorted({o['property'] for o in base}):
            obs=[o for o in base if o['property']==prop]
            known=[o for o in obs if o['RUSTY']!='']
            paired=[o for o in obs if o['paired']]
            property_coverage.append(dict(mode=mode,property=prop,planned=len(obs),known=len(known),paired=len(paired),oracle_positive=sum(o['oracle'] for o in obs),known_positive=sum(o['oracle'] for o in known),paired_positive=sum(o['oracle'] for o in paired),known_detected_positive=sum(o['oracle'] and int(o['RUSTY']) for o in known)))
    write(run/'RQ3_PROPERTY_COVERAGE.tsv',property_coverage,list(property_coverage[0]))
    print('STATUS:',dict(Counter(r['status'] for r in rows))); print('COVERAGE:',[r for r in coverage if r['scope']=='ALL'])
    for r in metrics:
        if r['scope']=='ALL' and r['property']=='Total': print(r)

def host():
    root=Path(os.environ['ROOT']); base=Path(os.environ['RUSTY_RQ3']); dataset=Path(os.environ['DATASET']); old=Path(os.environ['FFICHECKER_RUN']); op=Path(os.environ['ORACLE']); rq=Path(os.environ['RQ1_CLASSIFICATION'])
    require(sha(op)==ORACLE_SHA and sha(rq)==RQ1_SHA and sha(old/'results.tsv')==FF_SHA,'Reference hash mismatch')
    current_commit = sp.check_output(
        ['git', '-C', root, 'rev-parse', 'HEAD'],
        text=True
    ).strip()

    print('REFERENCE COMMIT:', COMMIT, flush=True)
    print('CURRENT COMMIT:', current_commit, flush=True)

    experimental_paths = [
        'tests_and_target_repos',
        'cqpl/artifact/RQ1_ORACLE_175.csv',
        'cqpl/fixtures/ene1_external_library',
    ]

    differences = sp.check_output(
        ['git', '-C', root, 'diff', '--name-status',
         COMMIT, current_commit, '--', *experimental_paths],
        text=True
    ).strip()

    require(
        not differences,
        'Experimental inputs differ from reference commit:\n'
        + differences
    )

    print('EXPERIMENTAL INPUTS: IDENTICAL', flush=True)
    require(not sp.check_output(['git','-C',root,'status','--porcelain','--','tests_and_target_repos','cqpl/artifact/RQ1_ORACLE_175.csv','cqpl/fixtures/ene1_external_library'],text=True).strip(),'Modified experimental inputs')
    oracle={r['test_name']:r for r in read(op,',')}; ffrows=read(old/'results.tsv'); ff={r['test_name']:r for r in ffrows}
    targets=sorted(n for n in oracle if n.split('/')[0] in FAMILIES)
    require(len(oracle)==175 and len(targets)==len(ffrows)==len(ff)==114 and set(targets)==set(ff) and Counter(n.split('/')[0] for n in targets)==Counter(FAMILIES),'Cohort mismatch')
    require(all(r['status']=='COMPLETED' and r['exit_code']=='0' for r in ffrows),'Incomplete FFIChecker reference')
    refrows=read(rq); ref={(r['target_id'],'AM' if r['property']=='ALLOC_MISMATCH' else r['property']):r for r in refrows}
    require(len(refrows)==len(ref)==700,'RQ1 reference mismatch')
    for n in targets:
        for p,col in PROPS.items():
            r=ref[n,p]; y=int(int(oracle[n][col])>0)
            require(r['primary']=='true' and r['execution_status']=='OK' and r['query_id']==('DF_NORMAL' if p=='DF' else 'ALLOC_MISMATCH' if p=='AM' else p) and int(r['oracle_positive'] in ('true','1'))==y and int(ff[n]['oracle_'+p.lower()])==y,'Invalid reference '+n+'/'+p)
        require((dataset/n).is_dir() and (old/'cases'/n/'input/Cargo.toml').is_file(),'Missing previous input '+n)
    image=(base/'metadata/DOCKER_IMAGE_ID.txt').read_text().strip(); require(image==IMAGE_ID,'Unexpected RUSTY image')
    sp.run(['docker','image','inspect',image],check=True,stdout=sp.DEVNULL)
    oldimage=json.loads((old/'RQ3_PROVENANCE.json').read_text())['ffichecker_image']
    cache=base/'cache'; cache.mkdir(exist_ok=True); archive=cache/'registry.tar'; marker=cache/'image.txt'
    if not (archive.is_file() and marker.is_file() and marker.read_text().strip()==oldimage):
        temp=cache/'registry.tar.tmp'
        with temp.open('wb') as f: sp.run(['docker','run','--rm','--network','none','--entrypoint','/bin/bash',oldimage,'-c','tar -C /root/.cargo -cf - registry'],stdout=f,check=True)
        sp.run(['tar','-tf',temp],stdout=sp.DEVNULL,check=True); temp.replace(archive); marker.write_text(oldimage+'\n')
    run=base/'runs'/(datetime.now().strftime('%Y%m%d_%H%M%S_%f')+'_all114_v2'); run.mkdir(parents=True)
    print('RUN DIRECTORY:',run,flush=True)
    (run/'cohort.txt').write_text('\n'.join(targets)+'\n'); shutil.copy2(op,run/'oracle.csv'); shutil.copy2(rq,run/'RQ1_REFERENCE.tsv'); shutil.copy2(old/'results.tsv',run/'FFICHECKER_REFERENCE.tsv'); shutil.copy2(__file__,run/'runner.py')
    dump(run/'provenance.json',{'git_head':current_commit,'reference_git_head':COMMIT,'oracle_sha256':ORACLE_SHA,'rq1_sha256':RQ1_SHA,'ffichecker_sha256':FF_SHA,'rusty_image':image,'cache_image':oldimage,'cache_sha256':sha(archive),'runner_sha256':sha(__file__),'planned_projects':114,'input_policy':'prior FFIChecker compatibility snapshots; LLVM16 path and represented-body adapter; direct cc routed through original wrapper; standard C declarations added to two build failures; native external fixtures preserved','am_policy':'explicit cross-language UB, empty-message UB with source location, or raw function whose body calls Rust deallocator but no FFI seed; unresolved UB kept unknown'})
    rows=[]
    with (run/'results.tsv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=FIELDS,delimiter='\t'); w.writeheader()
        for i,n in enumerate(targets,1):
            case=run/'cases'/n; case.mkdir(parents=True); src=old/'cases'/n; inp=case/'input'; out=case/'output'; out.mkdir()
            row={k:'' for k in FIELDS}; row.update(test_name=n,status='RUNNER_FAILURE'); start=time.monotonic()
            flags=ff[n]['adaptations'].split(',') if ff[n]['adaptations'] else []; extra=[]
            try:
                shutil.copytree(src/'input',inp,ignore=shutil.ignore_patterns('target','.git'))
                for name in ['compatibility.patch','external_fixture_sha256.txt']:
                    if (src/name).exists(): shutil.copy2(src/name,case/name)
                b=inp/'build.rs'
                if b.exists():
                    before=b.read_text(); after=before
                    if 'represented_c_bitcode' in flags:
                        require('/usr/lib/llvm-13/bin/clang' in after and '"-flto=thin"' in after,'Unexpected represented-body build recipe')
                        after=after.replace('/usr/lib/llvm-13/bin/clang','/tmp/rusty-cargo/bin/cc.py').replace(', "-flto=thin"',''); extra.append('represented_body_via_original_wrapper')
                    elif '/usr/lib/llvm-13/bin/clang' in after:
                        after=after.replace('/usr/lib/llvm-13/bin/clang','/usr/lib/llvm-16/bin/clang'); extra.append('native_clang_16')
                    # Direct compiler invocations bypass the CC environment variable.
                    # Keep explicitly native external fixtures native.
                    if 'clang_14_to_13_native' not in flags and 'Command::new("cc")' in after:
                        after=after.replace('Command::new("cc")','Command::new("/tmp/rusty-cargo/bin/cc.py")')
                        extra.append('direct_cc_via_original_wrapper')
                    if after!=before: b.write_text(after); (case/'rusty_build_adapter.patch').write_text(''.join(difflib.unified_diff(before.splitlines(True),after.splitlines(True),fromfile='previous/build.rs',tofile='rusty/build.rs')))
                # Clang 16 rejects the undeclared printf/free in these two inputs.
                # Supply their standard declarations, preserving all statements.
                if n in {'a-code_c_ffi/cstr_cargo_df_ffi','a-code_c_ffi/cstr_expect_uaf_and_ub_ffi'}:
                    c=inp/'src/ffi.c'; before=c.read_text()
                    headers=''.join('#include <'+h+'>\n' for h in ('stdio.h','stdlib.h') if not re.search(r'(?m)^\s*#\s*include\s*[<"]'+re.escape(h)+r'[>"]',before))
                    if headers:
                        after=headers+before; c.write_text(after); extra.append('standard_c_headers')
                        (case/'c_headers_adapter.patch').write_text(''.join(difflib.unified_diff(before.splitlines(True),after.splitlines(True),fromfile='previous/src/ffi.c',tofile='rusty/src/ffi.c')))
                dump(case/'input_sha256.json',{str(p.relative_to(inp)):sha(p) for p in sorted(inp.rglob('*')) if p.is_file()})
                with (case/'container.log').open('w') as log:
                    result=sp.run(['docker','run','--rm','--network','none','--user',f'{os.getuid()}:{os.getgid()}','--cap-drop','ALL','--security-opt','no-new-privileges','-e','REGENERATE_LOCK='+str(int('regenerate_lockfile' in flags)),'-e','ADAPTATIONS='+','.join(flags),'--mount',f'type=bind,src={inp},dst=/input,readonly','--mount',f'type=bind,src={out},dst=/output','--mount',f'type=bind,src={archive},dst=/cache/registry.tar,readonly','--mount',f'type=bind,src={run/"runner.py"},dst=/runner.py,readonly',image,'python3','/runner.py','--inside'],stdout=log,stderr=sp.STDOUT)
                if (out/'result.json').is_file(): row.update(json.loads((out/'result.json').read_text()))
                else: row.update(status='CONTAINER_FAILURE',exit_code=result.returncode)
            except Exception as e: (case/'runner_error.txt').write_text(repr(e)+'\n')
            row.update(test_name=n,wall_seconds=round(time.monotonic()-start,3),adaptations=','.join(flags+extra)); rows.append(row); w.writerow(row); f.flush()
            print(f'[{i}/114] {n} | {row["status"]} | {row["failed_stage"]} | warnings={row["warning_count"]}',flush=True)
    evaluate(run,rows,oracle,ref,ff)
    (base/'metadata/LATEST_CQPL_RUN.txt').write_text(str(run)+'\n')
    print('RESULTS:',run/'results.tsv')

if __name__=='__main__':
    if sys.argv[1:]==['--inside']: inside()
    else: host()
