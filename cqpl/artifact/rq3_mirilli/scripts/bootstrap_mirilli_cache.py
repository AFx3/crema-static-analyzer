#!/usr/bin/env python3
"""Prepare a fresh cache from the original image, then fetch locked dependencies only.
This helper does not run benchmark programs. Network is permitted only for Cargo fetch.
"""
import argparse,csv,hashlib,os,shutil,subprocess as sp,tempfile
from pathlib import Path
import run_mirilli_all175_v2 as runner

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root',type=Path,required=True)
    p.add_argument('--base',type=Path,required=True)
    p.add_argument('--workspace',type=Path,required=True)
    a=p.parse_args(); a.root=a.root.resolve(); a.base=a.base.resolve(); a.workspace=a.workspace.resolve()
    runner.require(os.getuid()!=0,'Run as normal Docker-enabled user')
    runner.require(os.path.ismount(a.workspace),'Workspace must be a mounted filesystem')
    oracle=a.root/'cqpl/artifact/RQ1_ORACLE_175.csv'
    runner.require(runner.sha(oracle)==runner.ORACLE_SHA,'Frozen oracle mismatch')
    tracked=['tests_and_target_repos','cqpl/artifact/RQ1_ORACLE_175.csv',runner.FIXTURE]
    runner.require(not runner.git(a.root,'diff','--name-only',runner.REF,'HEAD','--',*tracked) and not runner.git(a.root,'status','--porcelain','--',*tracked),'Frozen benchmark changed')
    runner.require(sp.check_output(['docker','image','inspect',runner.IMAGE,'--format','{{.Id}}'],text=True).strip()==runner.IMAGE,'Wrong image')
    meta=a.base/'metadata'; meta.mkdir(parents=True,exist_ok=True)
    pointer=meta/'SMOKE_V2_WORKSPACE.txt'
    runner.require(not pointer.exists(),'Use a new --base for fresh-cache bootstrap; existing cache pointer will not be overwritten')
    cache=Path(tempfile.mkdtemp(prefix='mirilli-cache-',dir=a.workspace))
    for sub in ('cargo-home','cache','tmp'): (cache/sub).mkdir()
    logs=a.base/'cache_bootstrap'; logs.mkdir(exist_ok=False)
    print('CACHE:',cache,flush=True)
    cmd=['docker','run','--rm','--pull','never','--network','none','--user','0:0','--cap-drop','ALL','--cap-add','DAC_OVERRIDE','--security-opt','no-new-privileges','--mount',f'type=bind,source={cache},target=/work','--env','CARGO_HOME=/work/cargo-home','--env','XDG_CACHE_HOME=/work/cache','--env','TMPDIR=/work/tmp','--env','CARGO_NET_OFFLINE=true','--workdir','/work','--entrypoint','/bin/bash',runner.IMAGE,'-ec','test -d /root/.cargo/registry; cp -a /root/.cargo/registry /work/cargo-home/; timeout -k 10s 600s cargo +mirilli miri setup']
    with (logs/'sysroot.log').open('wb') as f: sp.run(cmd,stdout=f,stderr=sp.STDOUT,check=True,timeout=900)
    names=sorted(r['test_name'] for r in csv.DictReader(oracle.open()))
    runner.require(len(names)==len(set(names))==175,'Wrong oracle cohort')
    campaign=runner.Campaign(a,logs,cache)
    for i,n in enumerate(names,1):
        runner.require(shutil.disk_usage('/').free>=3*runner.GIB and shutil.disk_usage(a.workspace).free>=5*runner.GIB and shutil.disk_usage(a.base).free>=2*runner.GIB,'Storage guard')
        work=Path(tempfile.mkdtemp(prefix='case-',dir=a.workspace)); rel='tests_and_target_repos/'+n; out=logs/n; out.mkdir(parents=True)
        try:
            runner.archive(a.root,[rel,runner.FIXTURE],work); expected=runner.snapshot(work)
            rc=campaign.invoke(work,rel,out,'fetch_offline',['cargo','+mirilli','fetch','--locked','--offline'],limit=600)
            if rc: rc=campaign.invoke(work,rel,out,'fetch_network',['cargo','+mirilli','fetch','--locked'],network='bridge',limit=600)
            runner.require(rc==0 and runner.verify(work,expected),f'Locked fetch failed or input changed: {n}')
            print(f'[{i}/175] {n}: FETCH OK',flush=True)
        finally: campaign.cleanup(work,out)
    runner.require((cache/'cache/miri').is_dir(),'Missing sysroot cache')
    (meta/'DOCKER_IMAGE_ID.txt').write_text(runner.IMAGE+'\n'); pointer.write_text(str(cache)+'\n')
    print('CACHE READY:',cache)
if __name__=='__main__': main()
