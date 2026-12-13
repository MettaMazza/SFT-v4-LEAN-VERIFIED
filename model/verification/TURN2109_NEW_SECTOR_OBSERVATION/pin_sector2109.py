from pathlib import Path
import ast,subprocess,json,hashlib
w=Path('work');root=w/'pinned1312';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';src=root/'sft/physics/new_sector_complete_family_empirical_v1.py';tree=ast.parse(src.read_text());values={}
for n in tree.body:
 if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name):
  try:values[n.targets[0].id]=ast.literal_eval(n.value)
  except (ValueError,TypeError):pass
  if n.targets[0].id=='SPEC':deps=ast.literal_eval(next(k.value for k in n.value.keywords if k.arg=='dependencies'))
files=['sft/physics/new_sector_complete_family_empirical_v1.py','sft/physics/new_sector_complete_family_empirical_validation_v1.py','sft/physics/new_sector_complete_family_empirical_execution_v1.py','sft/physics/generated_empirical_law.py','sft/physics/new_sector_complete_family_law_v1.py','sft/physics/sector_inventory_validation_v1.py','sft/physics/dark_smithion_lfv_validation_v1.py',values['SOURCE_PATH'],values['PREREGISTRATION_PATH'],'experiments/physics/'+values['EXPERIMENT_ID']+'/registration.json',*[f for f,h in values['SOURCE_FILES']],'claims/'+values['CLAIM_ID']+'/execution.py',*[f'claims/{d}/{kind}.json'for d in deps for kind in ['registration','certificate']]]
expected=dict(values['SOURCE_FILES']);expected.update({values['SOURCE_PATH']:values['SOURCE_HASH'],values['PREREGISTRATION_PATH']:values['PREREGISTRATION_HASH']});rows=[]
for f in files:
 b=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f]);p=root/f;p.parent.mkdir(parents=True,exist_ok=True)
 if p.exists():assert p.read_bytes()==b,f
 else:p.write_bytes(b)
 h='sha256:'+hashlib.sha256(b).hexdigest()
 if f in expected:assert h==expected[f],f
 rows.append(dict(path=f,bytes=len(b),sha256=h));print('PIN',f,len(b),flush=True)
(w/'sector2109_source_pin.json').write_text(json.dumps(dict(status='PASS',source_commit=pin,files=rows,dependencies=deps,source_path=values['SOURCE_PATH']),indent=2)+'\n')
print('PASS',len(rows),'files',sum(x['bytes']for x in rows),'bytes',flush=True)
