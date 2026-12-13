"""Read versioned documents and source metadata without executing archived programs."""
import ast,hashlib,json,re,subprocess as sp,os
from pathlib import Path as P
h=P(__file__).resolve().parent;os.chdir(h.parents[1])
load=lambda p:json.loads(P(p).read_text())
sha=lambda b:hashlib.sha256(b).hexdigest()
pin=load(h.parent/'adverse-review/screen.json')['pin']
git=['git','-C','../ernos-labs-sft-platform']
def g(*a):return sp.check_output(git+list(a),stderr=sp.DEVNULL)
def read(p):return g('show',pin+':'+p)
def obj(p):return json.loads(read(p))
tree=set(g('ls-tree','-r','--name-only',pin).decode().splitlines())
f={r['claim_id']:r for r in obj('census/physics_grand_lock_input_v1.json')['physics_claims']}
rows=load(h/'chain.json');revs=load(h/'v4-revisions.json')
for r,v in zip(rows,revs):
 k=r['id'];base='claims/'+k+'/';a,b,c=r['paths']
 assert v['same'] and v['path']==r['receiptV4']
 reg=obj(a);cert=obj(b)
 r['dependencies']=reg['dependencies'];assert r['dependencies']==f[k]['dependencies']
 r['provenance']=reg.get('provenance_classes')
 r['falsification']=cert.get('falsification_condition')
 r['certificate_execution_field']=cert.get('execution_file')
 r['v4_receipt_sha256']=sha(P(v['path']).read_bytes())
 r['v4_commit']=v['sha']
 r['wrapper_imports']=[n.module for n in ast.walk(ast.parse(read(c))) if isinstance(n,ast.ImportFrom)]
 r['resolution']='Certificate names execution' if cert.get('execution_file') else 'Conventional claim wrapper, checked against its imports and the V4 component receipt. No explicit certificate execution_file.'
 extra=[m.replace('.','/')+'.py' for m in r['wrapper_imports'] if m.startswith('sft.physics.')]
 paths=set(r['paths']+r['source']+extra+[base+'independent_validator.py',base+'empirical_validation.json',r['receipt']])
 alt=base+'certificate.source-manifest-readmission-2026-07-27.json'
 if alt in tree:
  paths.add(alt);rr=obj(alt);r['readmission_changed_keys']=[k for k in set(cert)|set(rr) if cert.get(k)!=rr.get(k)]
 r['v3_files']={p:sha(read(p)) for p in sorted(paths) if p in tree}
 r['revisions']=g('log','--full-history','--format=%H %as %s',pin,'--',*r['v3_files']).decode().splitlines()
 r['module_snapshots']={p:sha(P(p).read_bytes()) for p in r['modules'] if P(p).exists()}
 r['absent_modules']=[p for p in r['modules'] if not P(p).exists()]
 print(k,len(r['dependencies']),len(r['revisions']),len(r['absent_modules']),r.get('readmission_changed_keys'),flush=True)
(h/'chain.json').write_text(json.dumps(rows,indent=2)+'\n')
