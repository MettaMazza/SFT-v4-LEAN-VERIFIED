"""Build each native entry, audit its declarations and verify every emitted record."""
from pathlib import Path as P
import os,sys,json,subprocess as sp,hashlib,time
os.chdir(P(__file__).resolve().parents[1])
h=P('historical-fidelity')
out=P('.lake/build/lib/lean')
env={**os.environ,'LEAN_PATH':str(out)}
def digest(b):return hashlib.sha256(b).hexdigest()
def identity(x):return 'sha256:'+digest(json.dumps(x,sort_keys=True,separators=(',',':')).encode())
def lean(*args):
 r=sp.run([sys.executable,str(h/'slot.py'),*map(str,args)],env=env,stdout=sp.PIPE)
 if r.returncode:
  sys.stderr.buffer.write(r.stdout)
  r.check_returncode()
 return r.stdout
pin=json.loads((h/'provenance.json').read_text())['commit']
def get(p):return json.loads(sp.check_output(['git','-C','../ernos-labs-sft-platform','show',pin+':'+p]))
specs=json.loads((h/'vocabulary.json').read_text())
names=['Physics/VacuumRecurrenceWork','Physics/VacuumRecurrenceBoundary','EngineeringTranslation/VacuumRecurrenceProtocol']
for name,s in zip(names,specs):
 base=name.split('/')[1]
 if sys.argv[1:] and base not in sys.argv[1:]:continue
 files=[]
 for suffix in ['Witnesses','Grammar','Controls','Evidence']:
  src=P('SFT/'+name+'Entry'+suffix+'.lean')
  obj=out/src.with_suffix('.olean')
  files.append(src)
  if suffix=='Grammar' and os.environ.get('REUSE_CHECKED_GRAMMAR')=='1':
   assert obj.exists() and obj.stat().st_mtime>=src.stat().st_mtime
  else:
   print(lean('-o',obj,src).decode(),flush=True)
 audit=h/(base+'Audit.lean');driver=h/(base+'Program.lean')
 files.extend([audit,driver])
 log=lean(audit).decode()
 expected=["'"+x.split()[-1]+"' does not depend on any axioms" for x in audit.read_text().splitlines()[1:]]
 assert log.splitlines()==expected and len(expected)==len(set(expected)),log
 (h/(base+'.axioms')).write_text(log)
 print(base,len(expected),'clean declarations',flush=True)
 data=json.loads(lean('--run',driver,s['source']))
 k=s['id'];folder='claims/'+k+'/'
 assert data.pop('unknown_id')=='StopIteration'
 census=get(folder+'candidate_census.json');assert census.pop('claim_id')==k
 decisions=get(folder+'elimination_receipt.json');assert decisions.pop('claim_id')==k
 controls=get(folder+'controls.json');assert controls.pop('claim_id')==k
 assert data['census']==census and len(census['candidates'])==256
 assert data['decisions']==decisions['decisions'] and data['closure']==decisions['closure']
 assert data['controls']==controls['controls'] and all(t['passed'] for t in data['controls'])
 assert sum(t['survives'] for t in data['decisions'])==1
 assert data['registration']['claim_id']==k and data['registration']['dependencies']==s['dependencies']
 cert=get(folder+'certificate.json')
 seal=identity(dict(engine_id='sft-v3-single-admission-engine/1',**data))
 assert seal==cert['derivation_seal_hash'],(seal,cert['derivation_seal_hash'])
 receipt=dict(claim=k,commit=pin,seal=seal,clean_declarations=len(expected),candidates=256,controls=len(data['controls']),files={str(f):digest(f.read_bytes()) for f in files})
 (h/(base+'.verified.json')).write_text(json.dumps(receipt,indent=2)+'\n')
 print(k,seal,flush=True)
