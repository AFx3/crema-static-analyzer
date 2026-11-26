#!/usr/bin/env python3
"""Pincer RQ3: evaluate, prepare, verify, replay offline, optionally publish image.
Python 3.9+, Linux/amd64 Docker. No changes to analyzer or original benchmark.
"""
import argparse, csv, hashlib, importlib.util, json, os, re, shutil, subprocess as sp, tarfile, tempfile, time, uuid, sys
from collections import Counter
from pathlib import Path

BASE=Path('/mnt/wsx-storage/af/CQPL8_RQ3_PINCER')
IMAGE='sha256:1b6b3a197a83c2b6649c0ec0667ea98dd5b7b099996042a3c59eb61bae0395f4'
SOURCE='1d8e9f28606442cbb8a06f3d936fa1ce32af205b'
HASHES={'oracle.csv':'6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a','RQ1_REFERENCE.tsv':'8b9205d2371b3c7717f444f675491f60ea5e60847541c113df598ec0273cdc7c','runner.py':'bf2cac28a6b4e07fbfff17907224993bdbdc120f3351e609b513552c2abb4d06'}
ORIGINAL_RESULTS='f69be73b8399bd6107acb51639a7ac4d92f4d9508a8c926ea0215f6647b875c9'
FAMILIES={'a-code_full_rust':('Pure Rust',61),'a-code_c_ffi':('General FFI',15),'a-code_c_to_rust_alloc':('C-to-Rust allocation',16),'a-code_c_ffi_bodyless_gate':('External-call benchmarks',83)}
PROPS=('DF','UAF'); TOOLS=('CQPL','Pincer'); KEYS=('TP','FP','TN','FN'); MET=('Precision','Recall','Accuracy','F1')
DERIVED=['RQ3_CLASSIFICATION.tsv','RQ3_METRICS.csv','RQ3_COVERAGE.tsv','RQ3_DISAGREEMENTS.tsv','RQ3_EXCLUSIONS.tsv','RQ3_PROPERTY_COVERAGE.tsv','RQ3_REPORT.md','RQ3_TABLES.tex']

def need(ok,msg):
    if not ok: raise RuntimeError(msg)
def sha(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for chunk in iter(lambda:f.read(1024*1024),b''): h.update(chunk)
    return h.hexdigest()
def load(p): return json.loads(p.read_text())
def dump(p,o): p.write_text(json.dumps(o,indent=2,sort_keys=True)+'\n')
def read(p,d='\t'):
    with p.open(newline='') as f: return list(csv.DictReader(f,delimiter=d))
def write(p,rows,fields=None,d='\t'):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=fields or list(rows[0]),delimiter=d,lineterminator='\n'); w.writeheader(); w.writerows(rows)
def unique(rows,key):
    m={key(r):r for r in rows}; need(len(m)==len(rows),'Duplicate keys'); return m
def cls(g,p): return 'TP' if g and p else 'FN' if g else 'FP' if p else 'TN'
def ratio(n,d): return 100*n/d if d else 0.0
def norm(r): return {k:str(v) for k,v in r.items() if k!='wall_seconds'}
def runner(run):
    need(sha(run/'runner.py')==HASHES['runner.py'],'Runner hash mismatch')
    s=importlib.util.spec_from_file_location('frozen_pincer_runner',run/'runner.py'); m=importlib.util.module_from_spec(s)
    # Avoid creating __pycache__ inside the immutable artifact.
    exec(compile((run/'runner.py').read_bytes(),str(run/'runner.py'),'exec'),m.__dict__); return m

def references(run,original=False):
    for n,h in HASHES.items(): need(sha(run/n)==h,'Reference hash mismatch: '+n)
    if original: need(sha(run/'results.tsv')==ORIGINAL_RESULTS,'Not the audited original results')
    p=load(run/'provenance.json'); need(p['image_id']==IMAGE and p['source_commit']==SOURCE and p['timeout_seconds_per_stage']==300,'Unexpected configuration')
    o=unique(read(run/'oracle.csv',','),lambda r:r['test_name']); q=unique([r for r in read(run/'RQ1_REFERENCE.tsv') if r['primary']=='true' and r['property'] in PROPS],lambda r:(r['target_id'],r['property']))
    r=unique(read(run/'results.tsv'),lambda r:r['test_name']); names=(run/'cohort.txt').read_text().splitlines()
    need(names==sorted(o)==sorted(r) and len(names)==175 and len(q)==350,'Cohort/reference mismatch')
    need(Counter(n.split('/')[0] for n in names)==Counter({k:v[1] for k,v in FAMILIES.items()}),'Family mismatch')
    for n in names:
        x=r[n]; need(x['family']==n.split('/')[0] and x['status']=='COMPLETED' and x['exit_code']=='0' and x['expected_targets']==x['completed_reports']=='1' and x['diagnostic_review']=='0' and x['lock_policy']=='preserve','Unexpected status: '+n)
        need(all(int(x[k])>=0 for k in ['raw_df','raw_uaf','raw_dp','reported_error_seeds','vulnerable_pointer_seeds']),'Invalid counts')
        need(o[n]['review_status']=='VERIFIED','Unverified oracle')
        for a in PROPS:
            z=q[n,a]; g=int(o[n][a.lower()+'_count'])>0
            need(z['execution_status']=='OK' and z['oracle_positive']==str(g).lower() and z['operational_detection'] in ('true','false') and z['classification']==cls(g,z['operational_detection']=='true'),'CQPL reference mismatch: '+n)
    return p,o,q,r,names

def audit_cases(run,r,names):
    m=runner(run)
    for n in names:
        case=run/'cases'/n; out=case/'output'; x=r[n]; inp=case/'input'
        need(norm(load(out/'result.json'))==norm(x),'Case result mismatch '+n)
        need(not any(p.is_symlink() for p in inp.rglob('*')),'Input symlink requires review '+n)
        before=load(case/'input_sha256.before.json'); resolved=load(case/'input_sha256.resolved.json'); after=load(case/'input_sha256.after.json')
        need(before==resolved==after==m.filesha(inp),'Input hashes differ '+n)
        need(sha(inp/'tests_and_target_repos'/n/'Cargo.lock')==sha(out/'Cargo.lock.resolved'),'Lock differs '+n)
        for stage in ('metadata','analysis'):
            need((out/(stage+'.exit_code.txt')).read_text().strip()=='0' and not load(out/(stage+'.runtime.json'))['timeout'],'Stage failure '+n)
        text=(out/'analysis.stdout.log').read_text(errors='replace'); counts,blocks,trailing=m.inspect_stdout(text)
        need(blocks==load(out/'diagnostic_blocks.json') and len(blocks)==1 and not trailing and not blocks[0]['needs_review'],'Invalid report '+n)
        for k in ('raw_df','raw_uaf','raw_dp'): need(counts[k]==int(x[k]),'Diagnostic mismatch '+n)
        need(sum(blocks[0]['seed_counts'])==int(x['vulnerable_pointer_seeds']) and blocks[0]['reported_error_seeds']==int(x['reported_error_seeds']),'Seed mismatch '+n)
        targets=m.expected_targets(load(out/'metadata.stdout.log')); need(targets==load(out/'expected_targets.json') and len(targets)==1,'Target metadata mismatch '+n)
        stderr=(out/'analysis.stderr.log').read_text(errors='replace'); crate=targets[0]['name'].replace('-','_')
        need('AnalysisContext Initialization Failed' not in stderr and re.search(r'--crate-name\s+'+re.escape(crate)+r'(?:\s|$)',stderr),'Target invocation not evidenced '+n)
    return {'cases_verified':len(names),'typed_diagnostics':'literal DF/UAF; DP excluded','target_check':'one completed report and matching crate invocation per project','semantic_review':'representative source/log audit, not independent defect-location validation'}

def evaluate(run,out,original=False):
    p,o,q,r,names=references(run,original); out.mkdir(parents=True,exist_ok=True)
    rows=[]
    for n in names:
        for a in PROPS:
            g=int(o[n][a.lower()+'_count'])>0; x=r[n]; c=q[n,a]['operational_detection']=='true'; b=int(x['raw_'+a.lower()])>0
            for t,v in zip(TOOLS,(c,b)): rows.append(dict(test_name=n,family=x['family'],property=a,tool=t,oracle_positive=int(g),prediction=int(v),classification=cls(g,v)))
    write(out/DERIVED[0],rows)
    metrics=[]; scopes=['ALL','FFI',*FAMILIES]
    for scope in scopes:
        subset=[x for x in rows if scope=='ALL' or x['family']==scope or scope=='FFI' and x['family']!='a-code_full_rust']
        for a in (*PROPS,'Overall'):
            for t in TOOLS:
                c=Counter(x['classification'] for x in subset if x['tool']==t and (a=='Overall' or x['property']==a)); tp,fp,tn,fn=[c[k] for k in KEYS]
                values=[ratio(tp,tp+fp),ratio(tp,tp+fn),ratio(tp+tn,sum(c.values())),ratio(2*tp,2*tp+fp+fn)]
                metrics.append(dict(scope=scope,property=a,tool=t,**{k:c[k] for k in KEYS},**{k:f'{v:.2f}' for k,v in zip(MET,values)}))
    write(out/DERIVED[1],metrics,d=',')
    coverage=[]; pc=[]
    for s in scopes:
        ns=[n for n in names if s=='ALL' or n.split('/')[0]==s or s=='FFI' and not n.startswith('a-code_full_rust/')]
        coverage.append(dict(scope=s,projects=len(ns),CQPL_completed=len(ns),Pincer_completed=len(ns),zero_seeds=sum(int(r[n]['vulnerable_pointer_seeds'])==0 for n in ns)))
        for a in PROPS: pc.append(dict(scope=s,property=a,projects=len(ns),oracle_positive=sum(int(o[n][a.lower()+'_count'])>0 for n in ns),paired_observations=len(ns)))
    write(out/DERIVED[2],coverage); write(out/DERIVED[5],pc)
    disagreements=[]
    for n in names:
        for a in PROPS:
            c=q[n,a]['operational_detection']=='true'; b=int(r[n]['raw_'+a.lower()])>0
            if c!=b: disagreements.append(dict(test_name=n,property=a,oracle_positive=int(int(o[n][a.lower()+'_count'])>0),CQPL=int(c),Pincer=int(b)))
    write(out/DERIVED[3],disagreements,['test_name','property','oracle_positive','CQPL','Pincer']); write(out/DERIVED[4],[],['test_name','status','reason'])
    report=['# RQ3: CQPL vs Pincer','','175/175 completed for both tools; DF and UAF evaluated independently.','Raw labels are binary per project/property; DP is excluded. Zero-denominator precision is reported as 0.00.','No failure imputation; all 350 observations per tool are available.','Metrics are micro-aggregated. FFI results measure behavior on mixed-language inputs, not direct analysis of C bodies.','','| Scope | Property | Tool | TP | FP | TN | FN | Precision | Recall | Accuracy | F1 |','|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|']
    for x in metrics: report.append('| '+' | '.join(str(v) for v in x.values())+' |')
    (out/DERIVED[6]).write_text('\n'.join(report)+'\n')
    def line(x,lead,other,cols):
        vs=[]
        for k in cols:
            v=x[k]; vs.append(r'\textbf{'+str(v)+'}' if k in MET and float(v)>float(other[k]) and (k=='F1' or len(cols)==7) else str(v))
        return lead+' & '+' & '.join(vs)+r' \\'
    idx={(x['scope'],x['property'],x['tool']):x for x in metrics}
    tex=[r'\begin{table}[htbp]',r'\centering',r'\caption{Comparison of CQPL and Pincer on the 175 benchmark projects.}',r'\scriptsize',r'\begin{tabular}{llrrrrrrrr}',r'\toprule',r'Property & Tool & TP & FP & TN & FN & Prec. (\%) & Rec. (\%) & Acc. (\%) & F1 (\%) \\']
    for a in (*PROPS,'Overall'):
        tex.append(r'\midrule')
        for t,u in (TOOLS,TOOLS[::-1]): tex.append(line(idx['ALL',a,t],(a if a!='Overall' else r'\textbf{Overall}')+' & '+t if t=='CQPL' else '& '+t,idx['ALL',a,u],KEYS+MET))
    tex += [r'\bottomrule',r'\end{tabular}',r'\label{tab:rq3-pincer}',r'\end{table}','',r'\begin{table}[htbp]',r'\centering',r'\scriptsize',r'\caption{Micro-aggregated detection performance across the four benchmark families. Precision, recall, and F1-score are expressed as percentages.}',r'\begin{tabular}{lrlrrrrrrr}',r'\toprule',r'Benchmark family & Projects & Tool & TP & FP & TN & FN & Precision & Recall & F1 \\']
    for s,(label,n) in FAMILIES.items():
        tex.append(r'\midrule')
        for t,u in (TOOLS,TOOLS[::-1]): tex.append(line(idx[s,'Overall',t],f'{label} & {n} & {t}' if t=='CQPL' else '& & '+t,idx[s,'Overall',u],KEYS+('Precision','Recall','F1')))
    tex += [r'\bottomrule',r'\end{tabular}',r'\label{tab:rq3_pincer_families}',r'\end{table}']; (out/DERIVED[7]).write_text('\n'.join(tex)+'\n')
    return r,names

def image_check(image):
    need(sp.check_output(['docker','image','inspect',image,'--format','{{.Id}}'],text=True).strip()==IMAGE,'Image ID mismatch')
    sp.run(['docker','run','--rm','--network','none',image,'bash','-ec','sha256sum -c /opt/metadata/binaries.sha256; cd /opt/pincer; sha256sum -c /opt/metadata/configuration.sha256'],check=True)
def manifest(root):
    files=sorted(p for p in root.rglob('*') if p.is_file() and p.name!='SHA256SUMS')
    need(not any(p.is_symlink() for p in root.rglob('*')),'Artifact contains symlink; review required')
    (root/'SHA256SUMS').write_text(''.join(f'{sha(p)}  {p.relative_to(root)}\n' for p in files))
def verify(root):
    entries={}
    for line in (root/'SHA256SUMS').read_text().splitlines():
        h,n=line.split('  ',1); p=Path(n); need(not p.is_absolute() and '..' not in p.parts and n not in entries,'Invalid manifest'); entries[n]=h
    need(not any(p.is_symlink() for p in root.rglob('*')),'Unexpected symlink')
    actual={str(p.relative_to(root)) for p in root.rglob('*') if p.is_file() and p.name!='SHA256SUMS'}; need(actual==set(entries),'Manifest file set mismatch')
    for n,h in entries.items(): need(sha(root/n)==h,'Hash mismatch '+n)
    prov,_,_,r,names=references(root,True); audit_cases(root,r,names)
    for n,k in [('Dockerfile','Dockerfile'),('pincer-source.tar.gz','source_archive')]: need(sha(root/'docker'/n)==prov['source_hashes'][k],'Archived build input mismatch '+n)
    with tempfile.TemporaryDirectory() as tmp:
        evaluate(root,Path(tmp),True)
        for n in DERIVED: need((root/n).read_bytes()==(Path(tmp)/n).read_bytes(),'Derived file mismatch '+n)
    print('ARCHIVED ARTIFACT VERIFIED',flush=True)

def prepare(base,run,dest):
    need(not dest.exists(),'Destination already exists'); p,o,q,r,names=references(run,True); validation=audit_cases(run,r,names); image_check(IMAGE)
    dest.mkdir(parents=True); pub=dest/'published_run'; pub.mkdir()
    for n in ['cohort.txt','oracle.csv','RQ1_REFERENCE.tsv','runner.py','provenance.json','results.tsv','STATUS_SUMMARY.json','SEMANTIC_DIAGNOSTIC_AUDIT.txt']: shutil.copy2(run/n,pub/n)
    shutil.copytree(run/'cases',pub/'cases'); (pub/'docker').mkdir(); (pub/'logs').mkdir()
    for n,k in [('Dockerfile','Dockerfile'),('pincer-source.tar.gz','source_archive')]:
        src=base/'docker'/n; need(sha(src)==p['source_hashes'][k],'Build input changed'); shutil.copy2(src,pub/'docker'/n)
    for n in ['SOURCE_AUDIT.txt','docker_build.log','DOCKER_VALIDATION.txt']: shutil.copy2(base/'logs'/n,pub/'logs'/n)
    shutil.copy2(__file__,dest/'publish_pincer_rq3.py'); evaluate(pub,pub,True); dump(pub/'RQ3_VALIDATION.json',validation)
    # Archive registry/git only, never CARGO_HOME credentials or config.
    cache=run/'cargo-cache'; need((cache/'registry').is_dir(),'Missing original registry cache')
    with tarfile.open(dest/'cargo-cache.tar.gz','w:gz',dereference=True) as tar:
        for n in ('registry','git'):
            src=cache/n
            if not src.exists(): continue
            need(not any(x.is_symlink() for x in [src,*src.rglob('*')]),'Cache symlink requires review')
            tar.add(src,arcname=n)
    (pub/'CARGO_CACHE_SHA256.txt').write_text(sha(dest/'cargo-cache.tar.gz')+'\n'); (dest/'DOCKER_IMAGE_ID.txt').write_text(IMAGE+'\n')
    (dest/'README.md').write_text('''# RQ3: Pincer (OOPSLA 2026)\n\n175 projects, DF/UAF separately. All 175 completed. See published_run/RQ3_REPORT.md and RQ3_TABLES.tex.\n\nOriginal Pincer commit: '''+SOURCE+'''\n\nPaper: https://doi.org/10.1145/3798266\n\nOriginal source and configuration are unchanged. The experimental image is pinned by its local ID; after registry publication use DOCKERHUB_IMAGE.txt.\n\nVerify: `python3 publish_pincer_rq3.py verify --artifact .`\n\nReplay: `python3 publish_pincer_rq3.py replay --artifact . --output /tmp/pincer-replay --image "$(cat DOCKER_IMAGE_ID.txt)"`\n\nFor an external replay, pull the immutable registry reference and supply it with --image. Supply the original dependency cache via --cache if stored separately. The cache checksum is mandatory. Both metadata and analysis run offline on archived locked inputs. CQPL reference predictions are reused.\n\nThe comparison is project-property based; diagnostic lines are not distinct defects. DF and UAF are not merged. DP, ML and AM are excluded. FFI results are not evidence of direct C-body analysis.\n\nNo independent-host replay or redistribution authorization is implied. Check source and dependency licenses and review logs before publication. Do not add the dependency cache archive to Git without checking size and redistribution rights.\n''')
    manifest(pub); verify(pub); print('PREPARED',dest,flush=True)

def replay(artifact,output,image,cachefile):
    pub=artifact/'published_run'; verify(pub); image_check(image); need(os.getuid()!=0,'Run as non-root'); need(not output.exists(),'Output exists'); need(sha(cachefile)==(pub/'CARGO_CACHE_SHA256.txt').read_text().strip(),'Cache hash mismatch')
    p,o,q,old,names=references(pub,True); m=runner(pub); output.mkdir(parents=True); cache=output/'cargo-cache'; cache.mkdir()
    with tarfile.open(cachefile) as t:
        for x in t.getmembers():
            path=Path(x.name); need(not path.is_absolute() and '..' not in path.parts and path.parts and path.parts[0] in ('registry','git') and (x.isfile() or x.isdir()),'Unsafe cache member')
        t.extractall(cache)
    for n in ['cohort.txt','oracle.csv','RQ1_REFERENCE.tsv','runner.py','provenance.json']: shutil.copy2(pub/n,output/n)
    rows=[]
    for i,n in enumerate(names,1):
        start=time.monotonic(); case=output/'cases'/n; case.mkdir(parents=True); inp=case/'input'; out=case/'output'; out.mkdir(); shutil.copytree(pub/'cases'/n/'input',inp)
        before=m.filesha(inp); row=dict(old[n]); rel='tests_and_target_repos/'+n
        def invoke(label,args):
            cname='cqpl-pincer-replay-'+uuid.uuid4().hex[:20]
            cmd=['docker','run','--rm','--name',cname,'--network','none','--cap-drop','ALL','--security-opt','no-new-privileges','--user',f'{os.getuid()}:{os.getgid()}','--mount',f'type=bind,src={inp},dst=/workspace','--mount',f'type=bind,src={cache},dst=/cache','--workdir','/workspace/'+rel,'-e','HOME=/tmp','-e','CARGO_HOME=/cache','-e','CARGO_TARGET_DIR=/tmp/pincer-target','-e','CARGO_TERM_COLOR=never','-e','NO_COLOR=1','-e','PINCER_LOG=error','-e','CARGO_NET_OFFLINE=true',image,*args]
            return m.stage(cmd,label,out,300,cname)
        # Never substitute original predictions for a failed replay.
        row.update({k:'' for k in ('raw_df','raw_uaf','raw_dp','vulnerable_pointer_seeds','completed_reports','reported_error_seeds','diagnostic_review','expected_targets')})
        rc,to=invoke('metadata',['cargo','metadata','--format-version','1','--locked','--offline']); status='TIMEOUT' if to else 'DEPENDENCY_FAILURE' if rc else 'COMPLETED'; failed='metadata' if rc else ''
        if not rc:
            targets=m.expected_targets(load(out/'metadata.stdout.log')); dump(out/'expected_targets.json',targets); row['expected_targets']=str(len(targets))
            rc,to=invoke('analysis',['cargo','pincer','--locked','--offline','--jobs','2']); counts,blocks,trailing=m.inspect_stdout((out/'analysis.stdout.log').read_text(errors='replace')); dump(out/'diagnostic_blocks.json',blocks)
            row.update({k:str(counts[k]) for k in ('raw_df','raw_uaf','raw_dp')}); row.update(completed_reports=str(len(blocks)),vulnerable_pointer_seeds=str(sum(sum(b['seed_counts']) for b in blocks)),reported_error_seeds=str(sum(b['reported_error_seeds'] for b in blocks)),diagnostic_review=str(int(trailing or any(b['needs_review'] for b in blocks))))
            status='TIMEOUT' if to else 'EXECUTION_FAILURE' if rc else 'REVIEW_COMPLETION' if len(blocks)!=len(targets) or len(targets)!=1 or 'AnalysisContext Initialization Failed' in (out/'analysis.stderr.log').read_text(errors='replace') else 'REVIEW_DIAGNOSTICS' if row['diagnostic_review']!='0' else 'COMPLETED'; failed='analysis' if status!='COMPLETED' else ''
        after=m.filesha(inp)
        if after!=before: status='INPUT_CHANGED'; failed='analysis'
        for label,value in [('before',before),('resolved',before),('after',after)]: dump(case/f'input_sha256.{label}.json',value)
        shutil.copy2(inp/rel/'Cargo.lock',out/'Cargo.lock.resolved'); row.update(status=status,failed_stage=failed,exit_code=str(rc),wall_seconds=f'{time.monotonic()-start:.3f}'); dump(out/'result.json',row); rows.append(row); write(output/'results.tsv',rows,m.FIELDS)
        print(f'[{i}/175] {n}: {status} DF={row["raw_df"]} UAF={row["raw_uaf"]}',flush=True)
    differences=[{'test_name':x['test_name'],'fields':{k:[norm(old[x['test_name']]).get(k),v] for k,v in norm(x).items() if norm(old[x['test_name']]).get(k)!=v}} for x in rows if norm(x)!=norm(old[x['test_name']])]
    check={'projects':len(rows),'differences':differences,'consistent':not differences}; dump(output/'REPLICATION_CHECK.json',check); need(not differences,'Replay differs; see REPLICATION_CHECK.json')
    audit_cases(output,{x['test_name']:x for x in rows},names); evaluate(output,output)
    for n in DERIVED: need((output/n).read_bytes()==(pub/n).read_bytes(),'Derived output differs '+n)
    print('PORTABLE REPLAY VERIFIED',flush=True)

def publish_image(artifact,tag,confirmed):
    need(confirmed,'Redistribution rights must be reviewed and explicitly confirmed'); verify(artifact/'published_run'); image_check(IMAGE)
    sp.run(['docker','tag',IMAGE,tag],check=True)
    with (artifact/'docker_push.log').open('w') as log:
        with sp.Popen(['docker','push',tag],stdout=sp.PIPE,stderr=sp.STDOUT,text=True) as proc:
            for line in proc.stdout: print(line,end='',flush=True); log.write(line); log.flush()
            need(proc.wait()==0,'Docker push failed')
    ds=re.findall(r'digest: (sha256:[a-f0-9]{64})',(artifact/'docker_push.log').read_text()); need(bool(ds),'Missing registry digest'); repo=tag.rsplit(':',1)[0]; pin=repo+'@'+ds[-1]; sp.run(['docker','pull',pin],check=True); image_check(pin)
    with tempfile.TemporaryDirectory() as cfg: sp.run(['docker','--config',cfg,'manifest','inspect',pin],stdout=sp.DEVNULL,check=True)
    (artifact/'DOCKERHUB_IMAGE.txt').write_text(pin+'\n'); print('PUBLIC IMAGE VERIFIED',pin)

def main():
    a=argparse.ArgumentParser(description=__doc__); a.add_argument('mode',choices=['evaluate','prepare','verify','replay','publish-image']); a.add_argument('--base',type=Path,default=BASE); a.add_argument('--run',type=Path); a.add_argument('--artifact',type=Path); a.add_argument('--output',type=Path); a.add_argument('--image',default=IMAGE); a.add_argument('--cache',type=Path); a.add_argument('--tag',default='andreafranceschi/pincer:oopsla2026'); a.add_argument('--confirm-redistribution',action='store_true'); x=a.parse_args()
    root=(x.artifact or x.base/'RQ3_PINCER_ARTIFACT').resolve()
    if x.mode in ('evaluate','prepare'):
        run=(x.run or Path((x.base/'metadata/LATEST_RUN.txt').read_text().strip())).resolve()
        if x.mode=='evaluate': need(x.output is not None,'--output required'); evaluate(run,x.output.resolve(),True)
        else: prepare(x.base.resolve(),run,root)
    elif x.mode=='verify':
        verify(root/'published_run')
        cache=x.cache or root/'cargo-cache.tar.gz'
        if cache.exists(): need(sha(cache)==(root/'published_run/CARGO_CACHE_SHA256.txt').read_text().strip(),'Cache hash mismatch'); print('CACHE VERIFIED')
        else: print('CACHE NOT PRESENT: archived results verified; cache needed for replay')
    elif x.mode=='replay': need(x.output is not None,'--output required'); replay(root,x.output.resolve(),x.image,(x.cache or root/'cargo-cache.tar.gz').resolve())
    else: publish_image(root,x.tag,x.confirm_redistribution)
if __name__=='__main__': main()
