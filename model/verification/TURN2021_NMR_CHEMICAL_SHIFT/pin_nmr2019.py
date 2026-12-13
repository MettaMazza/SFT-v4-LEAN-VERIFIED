from pathlib import Path
import ast,subprocess,json,hashlib
w=Path('work');stage=w/'pinned_nmr2019';repo='/Volumes/One Touch/ernos-labs-sft-platform';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';records={};ids=['SFT-CHEM-NMR-CHEMICAL-SHIFT-006']
def fetch(rel):
 if rel in records:return stage/rel
 b=subprocess.check_output(['git','-C',repo,'show',pin+':'+rel]);p=stage/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);records[rel]=dict(path=rel,sha256=hashlib.sha256(b).hexdigest());return p
p=fetch('sft/chemistry/nmr_family_batch_v1.py');env={}
for n in ast.parse(p.read_text()).body:
 if isinstance(n,ast.Assign)and len(n.targets)==1 and isinstance(n.targets[0],ast.Name):
  try:env[n.targets[0].id]=eval(compile(ast.Expression(n.value),'source','eval'),{'__builtins__':{}},env)
  except (NameError,TypeError,KeyError,AttributeError):pass
for rel,h in env['AUTHORITIES']:
 p=fetch(rel);assert 'sha256:'+hashlib.sha256(p.read_bytes()).hexdigest()==h,rel
fixed=['sft/chemistry/nmr_family_batch_v1.py','sft/chemistry/nmr_family_validation_v1.py','sft/chemistry/generated_law.py','sft/chemistry/generated_observational_law.py','sft/physics/generated_empirical_law.py']+[p for p,h in env['AUTHORITIES']]
for p in fixed:fetch(p)
entries={}
for cid in ids:
 for name in ['execution.py','certificate.json','independent_validator.py']:fetch('claims/'+cid+'/'+name)
 entries[cid]=list(dict.fromkeys(fixed+['claims/'+cid+'/execution.py']))
analysis=json.loads((stage/env['ANALYSIS_PATH']).read_text())
# All original NMR snapshots are included in the AUTHORITIES pin above.
for rel in ['census','receipts/engine/model_admitted']:
 p=stage/rel
 if not p.exists():p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to((w/'v3-runtime500'/rel).resolve(),target_is_directory=True)
(w/'nmr2019_source_pin.json').write_text(json.dumps(dict(commit=pin,entry_execution_files=entries,files=list(records.values())),indent=2)+'\n');print('Pinned',len(records),'files for NMR chemical shift and original sources')
