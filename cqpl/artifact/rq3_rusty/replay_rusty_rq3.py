#!/usr/bin/env python3
"""Replay the frozen RUSTY campaign from the archived adapted inputs.
Requires Python 3.9+, Linux Docker, and the published image by digest.
No dependency on the original repository layout or experiment host.
"""
import argparse
import csv
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import subprocess as sp
import sys
import time

sys.dont_write_bytecode = True
DERIVED = ('RQ3_CLASSIFICATION.tsv', 'RQ3_METRICS.csv', 'RQ3_COVERAGE.tsv',
           'RQ3_EXCLUSIONS.tsv', 'RQ3_DISAGREEMENTS.tsv', 'RQ3_PROPERTY_COVERAGE.tsv')
TIMING = {'wall_seconds', 'analysis_seconds'}

def require(ok, message):
    if not ok:
        raise RuntimeError(message)

def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

def read(path, sep='\t'):
    with path.open(newline='') as f:
        return list(csv.DictReader(f, delimiter=sep))

def jsonfile(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')

def compare(a, b):
    aa, bb = read(a/'results.tsv'), read(b/'results.tsv')
    x, y = ({r['test_name']: r for r in rows} for rows in (aa, bb))
    require(len(aa)==len(bb)==len(x)==len(y)==114 and set(x)==set(y), 'Cohort mismatch')
    require(set(aa[0])==set(bb[0]), 'Results schema mismatch')
    changes = [dict(project=n, field=k, reference=x[n][k], replay=y[n][k])
               for n in sorted(x) for k in x[n] if k not in TIMING and x[n][k]!=y[n][k]]
    files = {n: (a/n).read_bytes()==(b/n).read_bytes() for n in DERIVED}
    return dict(reference=a.name, replay=b.name, projects=len(x),
                stable_fields=sorted(set(aa[0])-TIMING), ignored_timing_fields=sorted(TIMING),
                differences=changes, derived_files_identical=files,
                consistent=not changes and all(files.values()))

def replay(a, out, image, cache):
    require(not out.exists(), 'Output already exists')
    require(not out.is_relative_to(a), 'Output must be outside the frozen artifact')
    require(os.getuid()!=0, 'Run as a non-root user, as in the original experiment')
    pub = load('publisher', a/'publish_rusty_rq3.py')
    require((a/'SHA256SUMS').read_text()==pub.manifest(a), 'Frozen artifact manifest mismatch')
    require((a/'cases').is_dir(), 'Full artifact with per-case inputs required')
    pub.validate(a, evidence=True)
    runner = load('runner', a/'runner.py')
    prov = json.loads((a/'provenance.json').read_text())
    require(re.fullmatch(r'[^\s@]+@sha256:[0-9a-f]{64}', image), 'Use the published repository@sha256 digest')
    sp.run(['docker','pull',image], check=True)
    image_id = sp.check_output(['docker','image','inspect',image,'--format','{{.Id}}'], text=True).strip()
    require(image_id==prov['rusty_image'], 'Published image differs from original image ID')
    out.mkdir(parents=True)
    if cache is None:
        cache = out/'registry.tar'
        sp.run(['docker','pull',prov['cache_image']], check=True)
        with cache.open('wb') as f:
            sp.run(['docker','run','--rm','--network','none','--entrypoint','/bin/bash',
                    prov['cache_image'],'-c','tar -C /root/.cargo -cf - registry'],stdout=f,check=True)
    require(cache.is_file() and pub.sha(cache)==prov['cache_sha256'],
            'Cargo registry archive SHA-256 differs; supply the original archive using --cache')
    for n in ('cohort.txt','oracle.csv','RQ1_REFERENCE.tsv','FFICHECKER_REFERENCE.tsv','runner.py'):
        shutil.copy2(a/n,out/n)
    jsonfile(out/'provenance.json', dict(prov, replay_image=image, replay_source=a.name))
    ff = {r['test_name']:r for r in read(a/'FFICHECKER_REFERENCE.tsv')}
    oracle = {r['test_name']:r for r in read(a/'oracle.csv',',')}
    refs = {(r['target_id'],'AM' if r['property']=='ALLOC_MISMATCH' else r['property']):r
            for r in read(a/'RQ1_REFERENCE.tsv')}
    original = {r['test_name']:r for r in read(a/'results.tsv')}
    targets = (a/'cohort.txt').read_text().splitlines()
    rows=[]
    with (out/'results.tsv').open('w',newline='') as f:
        writer=csv.DictWriter(f,fieldnames=runner.FIELDS,delimiter='\t'); writer.writeheader()
        for i,n in enumerate(targets,1):
            src=a/'cases'/n; case=out/'cases'/n; case.mkdir(parents=True)
            inp=case/'input'; output=case/'output'; output.mkdir()
            shutil.copytree(src/'input',inp)
            for p in src.iterdir():
                if p.is_file() and (p.suffix=='.patch' or p.name in ('input_sha256.json','external_fixture_sha256.txt')):
                    shutil.copy2(p,case/p.name)
            flags=ff[n]['adaptations'].split(',') if ff[n]['adaptations'] else []
            start=time.monotonic()
            with (case/'container.log').open('w') as log:
                cmd=['docker','run','--rm','--network','none','--user',f'{os.getuid()}:{os.getgid()}',
                     '--cap-drop','ALL','--security-opt','no-new-privileges',
                     '-e','REGENERATE_LOCK='+str(int('regenerate_lockfile' in flags)),
                     '-e','ADAPTATIONS='+','.join(flags),
                     '--mount',f'type=bind,src={inp},dst=/input,readonly',
                     '--mount',f'type=bind,src={output},dst=/output',
                     '--mount',f'type=bind,src={cache},dst=/cache/registry.tar,readonly',
                     '--mount',f'type=bind,src={out/"runner.py"},dst=/runner.py,readonly',
                     image_id,'python3','/runner.py','--inside']
                proc=sp.run(cmd,stdout=log,stderr=sp.STDOUT)
            require(proc.returncode==0 and (output/'result.json').is_file(),
                    'Container/runner infrastructure failure: '+n+'; inspect '+str(case/'container.log'))
            row={k:'' for k in runner.FIELDS}
            row.update(json.loads((output/'result.json').read_text()))
            row.update(test_name=n,wall_seconds=round(time.monotonic()-start,3),adaptations=original[n]['adaptations'])
            writer.writerow(row); f.flush(); rows.append(row)
            print(f'[{i}/114] {n}: {row["status"]}',flush=True)
    runner.evaluate(out,rows,oracle,refs,ff)
    data=pub.validate(out,evidence=True)
    pub.report(out,data,True,out.name)
    result=compare(a,out)
    jsonfile(out/'REPLICATION_CHECK.json',result)
    print(json.dumps(result,indent=2))
    require(result['consistent'],'Replay differs from the frozen results; see REPLICATION_CHECK.json')

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--artifact',type=Path,required=True)
    ap.add_argument('--compare',type=Path,help='Compare two existing campaign/artifact directories; no Docker')
    ap.add_argument('--report',type=Path,help='Write comparison JSON (must not already exist)')
    ap.add_argument('--image',help='Pinned Docker Hub repository@sha256 digest')
    ap.add_argument('--output',type=Path)
    ap.add_argument('--cache',type=Path,help='Original registry.tar, optional')
    args=ap.parse_args(); a=args.artifact.resolve()
    if args.compare:
        if args.output or args.image or args.cache: ap.error('--compare is read-only; do not use replay options')
        result=compare(a,args.compare.resolve())
        if args.report:
            require(not args.report.exists(),'Comparison report already exists')
            require(not args.report.resolve().is_relative_to(a) and not args.report.resolve().is_relative_to(args.compare.resolve()),'Report must be outside both source artifacts')
            jsonfile(args.report,result)
        print(json.dumps(result,indent=2))
        return 0 if result['consistent'] else 1
    if not args.image or not args.output or args.report: ap.error('Replay requires --image and --output')
    replay(a,args.output.resolve(),args.image,args.cache.resolve() if args.cache else None)
    return 0

if __name__=='__main__':
    sys.exit(main())
