"""Read pinned records only. Do not import or run historical implementations."""
from pathlib import Path as P
import subprocess as sp,hashlib,json,os,re,collections
h=P(__file__).resolve().parent
os.chdir(h.parents[1])
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
git=['git','-C','../ernos-labs-sft-platform']
proc=sp.Popen(git+['cat-file','--batch'],stdin=sp.PIPE,stdout=sp.PIPE,stderr=sp.DEVNULL)
def get(p):
 proc.stdin.write((pin+':'+p+'\n').encode());proc.stdin.flush()
 header=proc.stdout.readline().split()
 if len(header)!=3:raise ValueError(p)
 b=proc.stdout.read(int(header[2]));assert proc.stdout.read(1)==b'\n'
 return b
def sha(b):return 'sha256:'+hashlib.sha256(b).hexdigest()
base='experiments/external_sources/physics/snapshots/'
gbytes=get(base+'physics-grand-lock-empirical-reconciliation-record.json')
assert sha(gbytes)=='sha256:e233cd761aa874893d2c2a4e2b09f071297aee1204d531fce3d93429948177a3'
g=json.loads(gbytes);b=get(g['prelock_input_path']);assert sha(b)==g['prelock_input_sha256']
f=json.loads(b);rows=f['physics_claims']
assert [r for r in rows if r['empirical']]==g['empirical_claims']
tokens=['unfavourable','unfavorable','non-overlap','mismatch','tension','not observed','not directly']
coverage={r['claim_id']:r for r in json.load(open('COVERAGE.json'))['claims']}
out=[];flags=[];mismatch=[]
for r in rows:
 k=r['claim_id'];s=(r['registered_statement']+' '+r['exact_result']).lower()
 hits=[t for t in tokens if t in s]
 assert bool(hits)==r['unfavorable_or_scope_boundary_retained']
 if hits:flags.append(k)
 paths=[(r['certificate_path'],'certificate_sha256'),(r['receipt_path'],'receipt_file_sha256'),('claims/'+k+'/registration.json','registration_sha256')]
 differences=[]
 for path,key in paths:
  try:actual=sha(get(path))
  except ValueError:actual='path absent at pin'
  if actual!=r[key]:differences.append(dict(path=path,frozen=r[key],at_pin=actual))
 if differences:mismatch.append(k)
 out.append(dict(id=k,empirical=r['empirical'],matched=hits,statement=r['registered_statement'],result=r['exact_result'],lean_status=coverage[k]['lean_status'],certificate=r['certificate_path'],receipt=r['receipt_path'],differences=differences))
assert flags==g['unfavorable_or_scope_boundary_ids']
print(len(rows),len(flags),sum(r['empirical'] for r in out if r['matched']),len(mismatch),mismatch[:6])
print(collections.Counter(r['lean_status'] for r in out if r['matched']))
(h/'screen.json').write_text(json.dumps(dict(pin=pin,snapshot=sha(gbytes),keywords=tokens,rows=out),indent=2)+'\n')
proc.stdin.close();proc.wait()
