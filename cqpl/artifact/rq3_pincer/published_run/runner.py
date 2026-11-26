#!/usr/bin/env python3
"""Exploratory Pincer campaign: original source and all 175 CQPL projects.
Python 3.9+, Linux/Docker, non-root. No analyzer or benchmark source edits.
No final confusion matrices: typed diagnostic policy requires review of raw logs.
"""
import argparse, csv, hashlib, json, os, re, shutil, subprocess as sp, time, uuid
from collections import Counter
from datetime import datetime
from pathlib import Path

BASE = Path('/mnt/wsx-storage/af/CQPL8_RQ3_PINCER')
ROOT = Path('/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration')
RQ1 = Path('/mnt/wsx-storage/af/rq1-cqpl8-integrated-validation-20261106/tables/RQ1_CLASSIFICATION.tsv')
COMMIT = '1d8e9f28606442cbb8a06f3d936fa1ce32af205b'
REF = '35f791f21658e1648070abeae67083cd0e23f922'
ORACLE_SHA = '6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a'
RQ1_SHA = '8b9205d2371b3c7717f444f675491f60ea5e60847541c113df598ec0273cdc7c'
FAMILIES = {'a-code_full_rust':61,'a-code_c_ffi':15,'a-code_c_to_rust_alloc':16,'a-code_c_ffi_bodyless_gate':83}
FIXTURE = 'cqpl/fixtures/ene1_external_library'
TAG = 'cqpl-pincer:oopsla2026'
DOCKERFILE = '''FROM debian:12-slim
ARG DEBIAN_FRONTEND=noninteractive
ARG JOBS=4
RUN apt-get update && apt-get install -y --no-install-recommends \\
    build-essential ca-certificates curl git pkg-config libssl-dev clang-14 \\
    llvm-14 cmake python3 time && rm -rf /var/lib/apt/lists/*
ENV RUSTUP_HOME=/opt/rustup CARGO_HOME=/opt/cargo RUSTUP_TOOLCHAIN=nightly-2024-10-11
ENV PATH=/opt/pincer/bin:/opt/cargo/bin:$PATH
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal --default-toolchain none
RUN rustup toolchain install nightly-2024-10-11 --component rust-src --component rustc-dev --component llvm-tools-preview --component rustfmt-preview --component clippy-preview
ENV LD_LIBRARY_PATH=/opt/rustup/toolchains/nightly-2024-10-11-x86_64-unknown-linux-gnu/lib
COPY pincer-source.tar.gz /tmp/pincer-source.tar.gz
RUN tar -xzf /tmp/pincer-source.tar.gz -C /opt
WORKDIR /opt/pincer
RUN sha256sum Cargo.lock > /tmp/lock.sha256 && cargo fetch --locked && cargo build --release --locked --offline --jobs "$JOBS" && sha256sum -c /tmp/lock.sha256
RUN install -d /opt/pincer/bin && install -m 755 target/release/pincer target/release/cargo-pincer /opt/pincer/bin/ && ldd /opt/pincer/bin/pincer && ! ldd /opt/pincer/bin/pincer | grep -q 'not found'
RUN mkdir -p /opt/metadata && rustc -vV > /opt/metadata/rustc.txt && cargo -V > /opt/metadata/cargo.txt && dpkg-query -W > /opt/metadata/packages.tsv && sha256sum /opt/pincer/bin/* > /opt/metadata/binaries.sha256 && sha256sum Cargo.lock config/*.yaml > /opt/metadata/configuration.sha256
WORKDIR /workspace
CMD ["/bin/bash"]
'''
FIELDS = ['test_name','family','status','failed_stage','exit_code','lock_policy','expected_targets','completed_reports','vulnerable_pointer_seeds','raw_df','raw_uaf','raw_dp','reported_error_seeds','diagnostic_review','wall_seconds']

def require(cond, msg):
    if not cond: raise RuntimeError(msg)
def sha(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
    return h.hexdigest()
def dump(p, x): p.write_text(json.dumps(x,indent=2,sort_keys=True)+'\n')
def git(root,*args): return sp.check_output(['git','-C',str(root),*args],text=True).strip()
def archive(root, paths, dest):
    # All paths originate from the frozen, trusted benchmark repository.
    with sp.Popen(['git','-C',str(root),'archive','HEAD','--',*paths],stdout=sp.PIPE) as proc:
        try: sp.run(['tar','-xf','-','-C',str(dest)],stdin=proc.stdout,check=True)
        finally: proc.stdout.close()
        require(proc.wait()==0,'git archive failed: '+str(paths))
def filesha(root):
    return {str(p.relative_to(root)):sha(p) for p in sorted(root.rglob('*')) if p.is_file() and not p.is_symlink()}
def stage(cmd, name, out, timeout, container=None):
    dump(out/(name+'.command.json'),cmd)
    start=time.monotonic(); expired=False
    with (out/(name+'.stdout.log')).open('wb') as stdout,(out/(name+'.stderr.log')).open('wb') as stderr:
        try: rc=sp.run(cmd,stdout=stdout,stderr=stderr,timeout=timeout).returncode
        except sp.TimeoutExpired:
            expired=True; rc=124
            if container: sp.run(['docker','rm','-f',container],stdout=sp.DEVNULL,stderr=sp.DEVNULL)
        except KeyboardInterrupt:
            if container: sp.run(['docker','rm','-f',container],stdout=sp.DEVNULL,stderr=sp.DEVNULL)
            raise
    (out/(name+'.exit_code.txt')).write_text(str(rc)+'\n')
    dump(out/(name+'.runtime.json'),{'seconds':time.monotonic()-start,'timeout':expired})
    return rc,expired

def setup_image(base,src,jobs):
    docker=base/'docker'; metadata=base/'metadata'; log=base/'logs'
    archive_path=docker/'pincer-source.tar.gz'
    with archive_path.open('wb') as f:
        with sp.Popen(['git','-C',str(src),'archive','--format=tar','--prefix=pincer/',COMMIT],stdout=sp.PIPE) as p:
            try: sp.run(['gzip','-n'],stdin=p.stdout,stdout=f,check=True)
            finally: p.stdout.close()
            require(p.wait()==0,'Source archive failed')
    (docker/'Dockerfile').write_text(DOCKERFILE)
    source_hashes={'source_archive':sha(archive_path),'Dockerfile':sha(docker/'Dockerfile')}
    for f in [src/'Cargo.lock',src/'Cargo.toml',src/'rust-toolchain.toml',*sorted((src/'config').glob('*.yaml'))]: source_hashes[str(f.relative_to(src))]=sha(f)
    dump(metadata/'SOURCE_SHA256.json',source_hashes)
    # Record source files relevant to diagnostics, wrappers, and FFI handling.
    with (log/'SOURCE_AUDIT.txt').open('w') as f:
        for rel in ['README.md','Cargo.toml','rust-toolchain.toml','config/builtins.yaml','config/vuln_ptrs.yaml','src/bin/cargo-pincer.rs','src/bin/pincer.rs','src/tsa/analyses/memory_safety_analysis/mod.rs','src/tsa/analyses/memory_safety_analysis/null_state_transition.rs']:
            p=src/rel
            if p.is_file(): f.write('\n===== '+rel+' =====\n'+p.read_text(errors='replace')+'\n')
        f.write('\n===== SUBMODULES =====\n'+git(src,'submodule','status')+'\n')
        f.write('\n===== LICENSE FILES =====\n'+'\n'.join(str(p.relative_to(src)) for p in src.glob('*LICENSE*'))+'\n')
    pointer=metadata/'DOCKER_IMAGE_ID.txt'; fingerprint=metadata/'DOCKER_BUILD_INPUTS.json'
    if pointer.is_file() and fingerprint.is_file():
        require(json.loads(fingerprint.read_text())==source_hashes,'Existing image inputs differ; do not silently reuse')
        image=pointer.read_text().strip()
        require(sp.check_output(['docker','image','inspect',image,'--format','{{.Id}}'],text=True).strip()==image,'Frozen image unavailable')
    else:
        print('Building original Pincer image with locked dependencies',flush=True)
        with (log/'docker_build.log').open('w') as f:
            p=sp.Popen(['docker','build','--platform','linux/amd64','--progress=plain','--build-arg',f'JOBS={jobs}','-t',TAG,str(docker)],stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
            for line in p.stdout: print(line,end='',flush=True); f.write(line); f.flush()
            require(p.wait()==0,'Pincer Docker build failed; inspect docker_build.log')
        image=sp.check_output(['docker','image','inspect',TAG,'--format','{{.Id}}'],text=True).strip()
        pointer.write_text(image+'\n'); dump(fingerprint,source_hashes)
    command=['docker','run','--rm','--network','none',image,'bash','-ec','rustc -vV; cargo -V; sha256sum -c /opt/metadata/binaries.sha256; cd /opt/pincer; sha256sum -c /opt/metadata/configuration.sha256; cargo pincer --help']
    with (log/'DOCKER_VALIDATION.txt').open('wb') as f: sp.run(command,stdout=f,stderr=sp.STDOUT,check=True)
    return image,source_hashes

ANSI=re.compile(r'\x1b\[[0-?]*[ -/]*[@-~]')
LABELS={'Double Free detected':'raw_df','Use-After-Free detected':'raw_uaf','Dangling pointer detected':'raw_dp'}
REPORT=re.compile(r'^(?:No bug detected\.|(\d+) Bug\(s\) detected\.)$')
END=re.compile(r'^Analysis time: [0-9.eE+-]+ seconds$')
SEEDS=re.compile(r'^Number of vulnerable pointers: (\d+)$')
def inspect_stdout(text):
    lines=[ANSI.sub('',s).strip() for s in text.splitlines()]
    counts=Counter(); blocks=[]; block=[]
    for s in lines:
        if s in LABELS: counts[LABELS[s]]+=1
        block.append(s)
        if END.fullmatch(s):
            reports=[REPORT.fullmatch(x) for x in block if REPORT.fullmatch(x)]
            seeds=[int(SEEDS.fullmatch(x)[1]) for x in block if SEEDS.fullmatch(x)]
            nerr=sum(int(x[1] or 0) for x in reports)
            typed=sum(x in LABELS for x in block)
            error_lines=sum(bool(re.match(r'^Error seed #\d+:',x)) for x in block)
            blocks.append({'report_count':len(reports),'seed_counts':seeds,'reported_error_seeds':nerr,'typed_records':typed,'error_seed_lines':error_lines,
                           'needs_review':len(reports)!=1 or len(seeds)!=1 or error_lines!=nerr or bool(nerr)!=bool(typed)})
            block=[]
    trailing=any(x in LABELS or REPORT.fullmatch(x) or SEEDS.fullmatch(x) for x in block)
    return counts,blocks,trailing

def expected_targets(meta):
    root=(meta.get('resolve') or {}).get('root'); ids={root} if root else set(meta['workspace_members'])
    return [{'package':p['name'],'name':t['name'],'kind':t['kind'][0]} for p in meta['packages'] if p['id'] in ids for t in p['targets'] if t['kind'][0] in ('bin','lib','dylib','rlib','staticlib','cdylib')]

def one(root,run,cache,image,name,timeout):
    case=run/'cases'/name; case.mkdir(parents=True); inp=case/'input'; inp.mkdir(); out=case/'output'; out.mkdir()
    row=dict.fromkeys(FIELDS,''); row.update(test_name=name,family=name.split('/')[0]); start=time.monotonic()
    def finish(status,failed='',rc=''):
        row.update(status=status,failed_stage=failed,exit_code=rc,wall_seconds=f'{time.monotonic()-start:.3f}')
        dump(out/'result.json',row); return row
    rel='tests_and_target_repos/'+name; project=inp/rel
    try: archive(root,[rel,FIXTURE],inp)
    except (RuntimeError,sp.CalledProcessError) as e:
        (out/'input_error.txt').write_text(str(e)); return finish('INPUT_FAILURE','snapshot')
    if not (project/'Cargo.toml').is_file(): return finish('INPUT_FAILURE','manifest')
    dump(case/'input_sha256.before.json',filesha(inp))
    original_lock=project/'Cargo.lock'
    before=sha(original_lock) if original_lock.is_file() else None
    row['lock_policy']='preserve' if before else 'generate_if_absent'
    def invoke(label,args,network='none'):
        cname='cqpl-pincer-'+uuid.uuid4().hex[:20]
        cmd=['docker','run','--rm','--name',cname,'--network',network,'--cap-drop','ALL','--security-opt','no-new-privileges',
             '--user',f'{os.getuid()}:{os.getgid()}','--mount',f'type=bind,src={inp},dst=/workspace','--mount',f'type=bind,src={cache},dst=/cache',
             '--workdir','/workspace/'+rel,'-e','HOME=/tmp','-e','CARGO_HOME=/cache','-e','CARGO_TARGET_DIR=/tmp/pincer-target','-e','CARGO_TERM_COLOR=never','-e','NO_COLOR=1','-e','PINCER_LOG=error','-e','CARGO_NET_OFFLINE='+('true' if network=='none' else 'false'),image,*args]
        return stage(cmd,label,out,timeout,cname)
    # Fetch only: no project build scripts executed with network enabled.
    if before is None:
        rc,to=invoke('lock',['cargo','generate-lockfile'],'bridge')
        if rc: return finish('TIMEOUT' if to else 'DEPENDENCY_FAILURE','lock',rc)
    rc,to=invoke('fetch',['cargo','fetch','--locked'],'bridge')
    if rc: return finish('TIMEOUT' if to else 'DEPENDENCY_FAILURE','fetch',rc)
    if not original_lock.is_file() or (before and sha(original_lock)!=before): return finish('INPUT_CHANGED','lock')
    locked=sha(original_lock); shutil.copy2(original_lock,out/'Cargo.lock.resolved')
    dump(case/'input_sha256.resolved.json',filesha(inp))
    rc,to=invoke('metadata',['cargo','metadata','--format-version','1','--locked','--offline'])
    if rc: return finish('TIMEOUT' if to else 'DEPENDENCY_FAILURE','metadata',rc)
    targets=expected_targets(json.loads((out/'metadata.stdout.log').read_text())); dump(out/'expected_targets.json',targets)
    row['expected_targets']=len(targets)
    if not targets: return finish('NO_SUPPORTED_TARGET','metadata',0)
    rc,to=invoke('analysis',['cargo','pincer','--locked','--offline','--jobs','2'])
    counts,blocks,trailing=inspect_stdout((out/'analysis.stdout.log').read_text(errors='replace'))
    row.update({k:counts[k] for k in LABELS.values()})
    row.update(completed_reports=len(blocks),vulnerable_pointer_seeds=sum(sum(b['seed_counts']) for b in blocks),reported_error_seeds=sum(b['reported_error_seeds'] for b in blocks),diagnostic_review=int(trailing or any(b['needs_review'] for b in blocks)))
    dump(out/'diagnostic_blocks.json',blocks)
    after=filesha(inp); dump(case/'input_sha256.after.json',after)
    if not original_lock.is_file() or sha(original_lock)!=locked or after!=json.loads((case/'input_sha256.resolved.json').read_text()): return finish('INPUT_CHANGED','analysis',rc)
    if rc: return finish('TIMEOUT' if to else 'EXECUTION_FAILURE','analysis',rc)
    if len(blocks)!=len(targets) or any(b['report_count']!=1 or len(b['seed_counts'])!=1 for b in blocks) or 'AnalysisContext Initialization Failed' in (out/'analysis.stderr.log').read_text(errors='replace'):
        return finish('REVIEW_COMPLETION','analysis',rc)
    return finish('REVIEW_DIAGNOSTICS' if row['diagnostic_review'] else 'COMPLETED','',rc)

def main():
    p=argparse.ArgumentParser(description=__doc__); p.add_argument('--base',type=Path,default=BASE); p.add_argument('--root',type=Path,default=ROOT); p.add_argument('--rq1',type=Path,default=RQ1); p.add_argument('--jobs',type=int,default=4); p.add_argument('--timeout',type=int,default=300); p.add_argument('--build-only',action='store_true'); a=p.parse_args()
    base=a.base.resolve(); root=a.root.resolve(); rq1=a.rq1.resolve(); src=base/'artifact/pincer'; oracle=root/'cqpl/artifact/RQ1_ORACLE_175.csv'
    require(os.getuid()!=0,'Run as non-root with Docker access'); require(a.jobs>0 and a.timeout>0,'Invalid limits')
    for d in ['docker','metadata','logs','runs','scripts']: (base/d).mkdir(parents=True,exist_ok=True)
    require(git(src,'rev-parse','HEAD')==COMMIT and not git(src,'status','--porcelain'),'Pincer source differs from frozen commit')
    require(sha(oracle)==ORACLE_SHA and sha(rq1)==RQ1_SHA,'Oracle or RQ1 reference changed')
    paths=['tests_and_target_repos','cqpl/artifact/RQ1_ORACLE_175.csv',FIXTURE]
    require(not git(root,'diff','--name-only',REF,'HEAD','--',*paths) and not git(root,'status','--porcelain','--',*paths),'Benchmark inputs differ from frozen reference')
    with oracle.open(newline='') as f: rows=list(csv.DictReader(f))
    names=sorted(r['test_name'] for r in rows)
    require(len(names)==len(set(names))==175 and Counter(n.split('/')[0] for n in names)==Counter(FAMILIES),'Unexpected oracle cohort')
    require(all(not Path(n).is_absolute() and '..' not in Path(n).parts for n in names),'Unsafe project path')
    sp.run(['docker','info'],stdout=sp.DEVNULL,check=True)
    image,hashes=setup_image(base,src,a.jobs)
    print('IMAGE:',image,flush=True)
    if a.build_only: return
    run=base/'runs'/(datetime.now().strftime('%Y%m%d_%H%M%S_%f')+'_all175_raw'); run.mkdir(); cache=run/'cargo-cache'; cache.mkdir()
    (run/'cohort.txt').write_text('\n'.join(names)+'\n'); shutil.copy2(oracle,run/'oracle.csv'); shutil.copy2(rq1,run/'RQ1_REFERENCE.tsv'); shutil.copy2(__file__,run/'runner.py')
    dump(run/'provenance.json',{'source_commit':COMMIT,'cqpl_commit':git(root,'rev-parse','HEAD'),'reference_commit':REF,'source_hashes':hashes,'oracle_sha256':ORACLE_SHA,'rq1_sha256':RQ1_SHA,'image_id':image,'runner_sha256':sha(run/'runner.py'),'timeout_seconds_per_stage':a.timeout,'cohort':FAMILIES,'policy':'unmodified Git snapshots; original lock preserved or generated only if absent; network only for dependency retrieval; original default Pincer rules; raw diagnostic counts pending semantic review'})
    print('RUN:',run,flush=True); results=[]
    with (run/'results.tsv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=FIELDS,delimiter='\t'); w.writeheader(); f.flush()
        for i,name in enumerate(names,1):
            row=one(root,run,cache,image,name,a.timeout); results.append(row); w.writerow(row); f.flush()
            print(f'[{i}/175] {name}: {row["status"]} DF={row["raw_df"]} UAF={row["raw_uaf"]} DP={row["raw_dp"]}',flush=True)
    summary={s:dict(Counter(r['status'] for r in results if s=='ALL' or r['family']==s)) for s in ['ALL',*FAMILIES]}
    dump(run/'STATUS_SUMMARY.json',summary); (base/'metadata/LATEST_RUN.txt').write_text(str(run)+'\n'); print(json.dumps(summary,indent=2)); print('RESULTS:',run/'results.tsv')
if __name__=='__main__': main()
