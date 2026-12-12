from pathlib import Path as P
import hashlib,json
d=P('SFT/MathematicsTranslation');m=P('milestone2500')
def put(p,t):
 if p.exists(): assert p.read_text()==t
 else:p.write_text(t)
old='information-science-sem-observer-v1';new='classical-computation-formx-observer-v1'
s=(d/'FormalComputationExternal.lean').read_text()
assert s.count(old)==1
put(d/'FormalMachineExternal.lean',s.replace(old,new).replace('FormalComputationExternal','FormalMachineExternal'))
s=(d/'FormalMachineExecution.lean').read_text().replace('FormalComputationExternal','FormalMachineExternal').replace('FormalMachineExecution','FormalMachineBoundExecution')
put(d/'FormalMachineBoundExecution.lean',s)
for i in range(2251,2259):
 name='FormalComputation'+str(i-2236).zfill(3)+'Native'
 s=(d/(name+'.lean')).read_text().replace('namespace SFT.', 'import SFT.MathematicsTranslation.FormalMachineBoundExecution\nnamespace SFT.',1).replace(name,name+'Bound').replace('FormalMachineExecution.beginExecution','FormalMachineBoundExecution.beginExecution')
 put(d/(name+'Bound.lean'),s)
from compile_new import module
for tag in ['FormalMachineExternal','FormalMachineBoundExecution']+[f'FormalComputation{n:03}NativeBound' for n in range(15,23)]:
 module('SFT.MathematicsTranslation.'+tag)
def read(p):return json.loads(p.read_bytes())
def save(p,v):
 tmp=p.with_suffix('.stage');tmp.write_text(json.dumps(v,indent=2,ensure_ascii=False)+'\n');tmp.replace(p)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
cov=read(P('COVERAGE.json'));items=[]
for i in range(2251,2259):
 p=m/f'{i}.json';r=read(p);cid=r['claim']
 pin=P('milestone1500/pinned');emp=read(pin/'claims'/cid/'empirical_validation.json')
 digest='sha256:'+hashlib.sha256(json.dumps([new,cid],separators=(',',':')).encode()).hexdigest()
 assert digest==emp['isolation_certificate']['comparison_implementation_identity_hash']
 mod=f'FormalComputation{i-2236:03}NativeBound'
 r.update(native_entrypoint='SFT.MathematicsTranslation.'+mod+'.beginExecution',observer_identity=new,comparison_implementation_identity_hash=digest)
 row=next(x for x in cov['claims'] if x['claim_id']==cid)
 for tag in ['FormalMachineExternal','FormalMachineBoundExecution',mod]:
  q=P('milestone1500/checks')/(tag+'.json');receipt=read(q);assert receipt['exit']==0
  r['compiled'][str(q)]=sha(q);src=receipt['spec']['src']
  if src not in row['lean_modules']:row['lean_modules'].append(src)
 save(p,r);items.append([i,cid,digest,mod])
save(P('COVERAGE.json'),cov)
save(m/'review/formx-observer-correction.json',items)
p=P('ZENODO_PAPER_DRAFT.txt');s=p.read_text()
for i,cid,digest,mod in items:
 anchor=f'milestone2500/review/{i}-lineage.json\n';marker='Current native execution: SFT.MathematicsTranslation.'+mod+'.beginExecution'
 if marker not in s:
  assert s.count(anchor)==1
  s=s.replace(anchor,anchor+'\n'+marker+'. The isolation certificate binds the ordered pair of classical-computation-formx-observer-v1 and the claim identifier. Its canonical SHA-256 identity agrees with the retained V3 certificate ('+digest+').\n')
tmp=p.with_suffix('.observer-stage');tmp.write_text(s);tmp.replace(p)
with P('TIMELINE.txt').open('a') as f:f.write('\nCorrected native FORMX observer identity for 2251–2258. All eight canonical comparison hashes agree with retained V3 isolation certificates. Earlier edition used the same inherited observer literal. Dependency cursor 2259.\n')
