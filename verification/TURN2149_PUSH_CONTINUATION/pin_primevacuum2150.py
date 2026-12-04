from pathlib import Path
import subprocess,json,hashlib
w=Path('work');stage=w/'pinned1312';repo='/Volumes/One Touch/ernos-labs-sft-platform';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';cid='SFT-SYNTH-PRIME-VACUUM-ORBIT-IDENTITY-001';saved=[]
def get(f):
 b=subprocess.check_output(['git','-C',repo,'show',pin+':'+f]);p=stage/f;p.parent.mkdir(parents=True,exist_ok=True)
 if p.exists():assert p.read_bytes()==b,f
 else:p.write_bytes(b)
 saved.append(dict(path=f,bytes=len(b),sha256=hashlib.sha256(b).hexdigest()));return b
census=json.loads(get('census/claims.json'));frozen=json.loads(get('census/cross_branch_synthesis_prior_input_v1.json'));registration=json.loads(get('claims/'+cid+'/registration.json'));selected=[]
for dep in registration['dependencies']:
 get('claims/'+dep+'/registration.json');row=next(x for x in census['claims']if x['claim_id']==dep);files=subprocess.check_output(['git','-C',repo,'ls-tree','-r','--name-only',pin,'claims/'+dep],text=True).splitlines();matches=[]
 for f in files:
  if Path(f).name.startswith('certificate')and f.endswith('.json'):
   doc=json.loads(get(f))
   if doc.get('engine_receipt_hash')==row['receipt_hash']:matches.append(f)
 assert len(matches)==1,(dep,matches);selected.append(dict(claim_id=dep,certificate=matches[0],receipt_hash=row['receipt_hash']))
for f in ['sft/synthesis/prior_identity_laws_v1.py','sft/synthesis/prior_identity_execution_v1.py','generated/synthesis/prior_identity_validator_v1.py','claims/'+cid+'/certificate.json','claims/'+cid+'/execution.py']:get(f)
body=dict(frozen);identity=body.pop('input_identity');actual='sha256:'+hashlib.sha256(json.dumps(body,sort_keys=True,separators=(',',':')).encode()).hexdigest();assert actual==identity
(w/'primevacuum2150_source_pin.json').write_text(json.dumps(dict(status='PASS',source_commit=pin,claim_id=cid,selected_current_certificates=selected,frozen_input_identity=identity,frozen_claim_count=frozen['claim_count'],source_files=saved,scope='Source preparation only; no new Lean completion claimed'),indent=2)+'\n')
print(json.dumps(dict(frozen_claim_count=frozen['claim_count'],selected_current_certificates=selected,pinned_files=len(saved),frozen_bytes=next(x['bytes']for x in saved if x['path'].endswith('cross_branch_synthesis_prior_input_v1.json'))),indent=2))
