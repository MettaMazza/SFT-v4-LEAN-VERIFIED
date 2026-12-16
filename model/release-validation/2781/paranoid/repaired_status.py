import hashlib,json,os,subprocess,sys
from pathlib import Path as P
W=P.cwd()
B=P(os.environ['B'])
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
expected={n:(int(c),h) for n,c,h in (r.split() for r in P('matched').read_text().splitlines())}
assert len(expected)==20281 and set(expected)==set(P('inventory').read_text().split())
assert sum(c for c,h in expected.values())==827399
tools=['lake','lean4lean','nanoda_bin','leanchecker-paranoid','con-leche','con-ron']
digests={k:sha(B/k) for k in tools}
def validate(d):
 h=(d/'accepted').read_text()
 assert len(h)==64 and int(h,16)>0,d
 f=d/'model.ndjson'
 if f.exists():assert h==sha(f),d
 assert (d/'lake.log').read_text().splitlines()[-1]=='Uses no axioms',d
 cfg=json.loads((d/'nanoda.json').read_text())
 assert cfg['export_file_path']==str(f) and cfg['permitted_axioms']==[] and cfg['unpermitted_axiom_hard_error'] and cfg['num_threads']==1,d
 for k in tools:
  a,b,args=json.loads((d/(k+'.ok')).read_text())
  assert a==h and b==digests[k] and args[0]==k and args[-1]==str(d/'nanoda.json' if k=='nanoda_bin' else f) and '--trusted' not in args,(d,k)
 scope=[]
 for row in (d/'scope').read_text().splitlines():
  n,c=row.split()
  assert int(c)==expected[n][0],(d,n)
  scope.append(n)
 assert scope and len(set(scope))==len(scope),d
 return scope,h
def audit(save=False):
 subprocess.run([sys.executable,'-B','float-repair/verify.py'],check=True,stdout=subprocess.DEVNULL)
 assert 'trial3 unchanged=17 totalAliases=0 libraryProofs=3 delta=1 axioms=0' in P('float-repair/verify.log').read_text()
 records={}
 repaired=0
 selections=sorted(W.glob('[0-9]*/accepted'))+sorted(W.glob('supplement/*/accepted'))+[W/'float-repair/trial3/accepted']
 for p in selections:
  d=p.parent
  names,h=validate(d)
  for n in names:
   assert n not in records,(n,d,records.get(n))
   records[n]=[str(d.relative_to(W)),h,*expected[n]]
   repaired+=int(d.parent!=W)
 if save:
  tmp=P('handover')/('index.'+str(os.getpid()))
  tmp.write_text(json.dumps(records,sort_keys=True,indent=1))
  tmp.replace('handover/coverage.json')
 print('Verified',len(records),'of',len(expected),'including',repaired,'isolated repairs;',len(records)-repaired,'ordinary modules;',sum(expected[n][0] for n in records),'normal declarations',flush=True)
 return records
if __name__=='__main__':audit(True)
