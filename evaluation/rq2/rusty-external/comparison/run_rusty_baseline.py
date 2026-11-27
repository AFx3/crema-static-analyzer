#!/usr/bin/env python3
"""Replay the existing RUSTY baseline on the fixed 12-case author microbenchmark only."""
import argparse
import csv
import hashlib
import json
import os
import shutil
import subprocess as sp
import time
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ART = HERE.parent
ARCHIVE_SHA = '4a897837d6e0ec61704c715af95568ef4d8f9ef56a25132cebcbe0ed2fa2283b'
RUNNER_SHA = '48d1e7b7e359207a0eb5487fe6b217d0da64319c4d2620516bbb9f30d1afc5ef'
CACHE_SHA = 'd47c65ba444ac589dda48b0f9ba582a31c12a9d1ac366bdb41ec6045fa1f1e30'
IMAGE = 'andreafranceschi/rusty@sha256:7f39aca2893f422902d3846e2b5d2ef69a1f2f4c58173d692a39dfd7c20813b6'
IMAGE_ID = 'sha256:23f030de6f99c7e48726d28e037a43cfb7fc9ae422ad87a9badde45ef5c83df3'
CASES = ('df-01','df-02','df-03','df-04','leak-01','leak-02','np-01','uaf-01','uaf-02','ub-01','ub-02','ub-03')
FIELDS = ('case_id','status','failed_stage','exit_code','wall_seconds','analysis_seconds','warning_count','pred_ml','pred_df','pred_uaf','pred_am','pred_ub','ub_unknown','invalid_free','npd','ffi_count','selected_defs')


def require(ok, message):
    if not ok:
        raise RuntimeError(message)


def sha(p):
    h = hashlib.sha256()
    with p.open('rb') as f:
        for block in iter(lambda: f.read(1024*1024), b''):
            h.update(block)
    return h.hexdigest()


def bsha(b):
    return hashlib.sha256(b).hexdigest()


def dump(p, obj):
    p.write_text(json.dumps(obj, indent=2, sort_keys=True)+'\n')


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--repository', type=Path, required=True)
    ap.add_argument('--archive', type=Path, required=True)
    ap.add_argument('--cache', type=Path, required=True)
    ap.add_argument('--out', type=Path)
    ap.add_argument('--check-only', action='store_true')
    a = ap.parse_args()
    root, archive, cache = (p.resolve() for p in (a.repository,a.archive,a.cache))
    ref = root/'cqpl/artifact/rq3_rusty/published_run/runner.py'
    require(os.getuid()!=0, 'Use the same non-root Docker user as the historical campaign')
    require(sha(archive)==ARCHIVE_SHA,'Original archive hash differs')
    require(sha(ref)==RUNNER_SHA,'Historical RUSTY runner hash differs from archived reference')
    require(sha(cache)==CACHE_SHA,'Historical Cargo registry cache hash differs')
    require((root/'cqpl/artifact/rq3_rusty/DOCKERHUB_IMAGE.txt').read_text().strip()==IMAGE,'Image digest reference differs')
    ident = sp.check_output(['docker','image','inspect',IMAGE,'--format','{{.Id}}'],text=True).strip()
    require(ident==IMAGE_ID,'Pinned RUSTY image ID differs')
    with (ART/'metadata/RUSTY_MICROBENCH_MANIFEST.tsv').open(newline='') as f:
        rows = list(csv.DictReader(f, delimiter='\t'))
    manifest = {r['case_id']:r for r in rows}
    require(len(rows)==12 and set(manifest)==set(CASES),'Unexpected cohort')
    sources={}
    with zipfile.ZipFile(archive) as z:
        for c in CASES:
            m=manifest[c]
            for name,key in [('rs.rs','rust'),('c.c','c')]:
                path=f'rusty-master/tests/{c}/{name}'
                require(m[key+'_path']==path,'Unexpected archive path')
                require(z.namelist().count(path)==1,'Duplicate or missing archive member')
                raw=z.read(path)
                require(bsha(raw)==m[key+'_sha256'],'Source hash mismatch: '+path)
                sources[c,name]=raw
    require(len(sources)==24,'Source inventory differs')
    print('PASS: original archive, 24 source hashes, historical runner, cache, pinned image',flush=True)
    if a.check_only:
        require(a.out is None,'--check-only takes no output')
        return
    require(a.out is not None,'--out required')
    out=a.out.resolve()
    require(not out.exists() and not out.is_relative_to(root),'Output must be new and outside repository')
    out.mkdir(parents=True)
    runner=out/'runner.py'
    shutil.copy2(ref,runner)
    # Use the same old Cargo lock format and cc version as the historical baseline.
    # No author source changes, no CQPL harness in the RUSTY input.
    lock=(HERE/'Cargo.lock.rusty').read_bytes()
    toml=(HERE/'Cargo.toml.rusty').read_bytes()
    build=(HERE/'build.rs.rusty').read_bytes()
    input_records=[]
    for c in CASES:
        case=out/'cases'/c
        inp=case/'input'
        (inp/'src').mkdir(parents=True)
        (case/'output').mkdir()
        for name,raw in [('Cargo.toml',toml),('Cargo.lock',lock),('build.rs',build),('src/rs.rs',sources[c,'rs.rs']),('src/c.c',sources[c,'c.c'])]:
            (inp/name).write_bytes(raw)
            input_records.append({'case_id':c,'relative_path':name,'sha256':bsha(raw)})
    dump(out/'INPUT_SHA256SUMS.json',input_records)
    dump(out/'PROVENANCE.json',{'image':IMAGE,'image_id':ident,'runner_sha256':sha(runner),'cache_sha256':sha(cache),'archive_sha256':sha(archive),'cases':list(CASES),'input_manifest_sha256':sha(ART/'metadata/RUSTY_MICROBENCH_MANIFEST.tsv'),'build_policy':'Library target; historical Cargo lock v3 and cc=1.0.72; original Rust/C source bytes; no CQPL C-root harness; same historical RUSTY IR frontend, FFI extraction and diagnostic normalization.','coverage_policy':'COMPLETED plus all four predictions known for paired project-level comparison; no source-level reachability certification by RUSTY runner.'})
    results=[]
    with (out/'RESULTS.tsv').open('x',newline='') as f:
        writer=csv.DictWriter(f, fieldnames=FIELDS, delimiter='\t')
        writer.writeheader()
        for i,c in enumerate(CASES,1):
            case=out/'cases'/c; inp=case/'input'; output=case/'output'
            require(not any(',' in str(p) for p in (inp,output,cache,runner)), 'Docker bind path contains comma')
            cmd=['docker','run','--rm','--network','none','--user',f'{os.getuid()}:{os.getgid()}',
                 '--cap-drop','ALL','--security-opt','no-new-privileges',
                 '-e','REGENERATE_LOCK=0','-e','ADAPTATIONS=',
                 '--mount',f'type=bind,src={inp},dst=/input,readonly',
                 '--mount',f'type=bind,src={output},dst=/output',
                 '--mount',f'type=bind,src={cache},dst=/cache/registry.tar,readonly',
                 '--mount',f'type=bind,src={runner},dst=/runner.py,readonly',
                 IMAGE_ID,'python3','/runner.py','--inside']
            dump(case/'container_command.json',cmd)
            start=time.monotonic()
            with (case/'container.log').open('w') as log:
                rc=sp.run(cmd,stdout=log,stderr=sp.STDOUT).returncode
            row={k:'' for k in FIELDS}
            raw=output/'result.json'
            if rc==0 and raw.is_file():
                try:
                    obj=json.loads(raw.read_text())
                    row.update({k:obj.get(k,'') for k in FIELDS})
                    require(bool(row['status']),'Empty status')
                    if row['status']=='COMPLETED':
                        require(str(row['exit_code'])=='0','Completed but nonzero exit')
                        require((output/'analysis.exit_code.txt').read_text().strip()=='0','Analysis exit code differs')
                        require((output/'Cargo.lock.before').read_bytes()==lock==(output/'Cargo.lock.after').read_bytes(),'Baseline lockfile changed')
                        require((output/'warnings.txt').is_file(),'Raw warning file missing')
                        require(len((output/'warnings.txt').read_text().splitlines())==int(row['warning_count']),'Warning count mismatch')
                        for k in ('pred_ml','pred_df','pred_uaf','pred_am'):
                            require(str(row[k]) in ('0','1','') and (k=='pred_am' or str(row[k]) in ('0','1')),'Invalid prediction')
                except Exception as e:
                    (case/'validation_error.txt').write_text(repr(e)+'\n')
                    row={k:'' for k in FIELDS}; row.update(status='EVIDENCE_INVALID',failed_stage='validation')
            else:
                row.update(status='CONTAINER_FAILURE',failed_stage='container',exit_code=rc)
            if row['status']!='COMPLETED':
                for k in ('pred_ml','pred_df','pred_uaf','pred_am'):
                    row[k]=''
            row.update(case_id=c,wall_seconds=round(time.monotonic()-start,3))
            writer.writerow(row); f.flush(); results.append(row)
            print(f'[{i}/12] {c}: {row["status"]}',flush=True)
    for r in input_records:
        require(sha(out/'cases'/r['case_id']/'input'/r['relative_path'])==r['sha256'],'Input changed during baseline')
    require(sha(archive)==ARCHIVE_SHA and sha(cache)==CACHE_SHA and sha(runner)==RUNNER_SHA,'Pinned input drift')
    complete=[r['case_id'] for r in results if r['status']=='COMPLETED']
    classified=[r['case_id'] for r in results if r['status']=='COMPLETED' and all(str(r[k]) in ('0','1') for k in ('pred_ml','pred_df','pred_uaf','pred_am'))]
    dump(out/'SUMMARY.json',{'attempted_cases':len(results),'completed_cases':complete,'fully_classified_cases':classified,'input_integrity':'PASS','status_counts':{s:sum(r['status']==s for r in results) for s in sorted({r['status'] for r in results})}})
    print('RUSTY BASELINE ATTEMPTS COMPLETE:',out,flush=True)


if __name__=='__main__':
    main()
