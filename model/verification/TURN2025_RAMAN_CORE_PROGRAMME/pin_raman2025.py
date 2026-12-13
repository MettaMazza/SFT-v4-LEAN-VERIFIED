from pathlib import Path
import ast,subprocess,json,hashlib
root=Path('work/pinned_raman2025');src=root/'sft/chemistry/photoluminescence_family_batch_v1.py';tree=ast.parse(src.read_text());ns={}
for node in tree.body:
 if isinstance(node,ast.Assign) and isinstance(node.targets[0],ast.Name) and node.targets[0].id in ['ANALYSIS_PATH','ANALYSIS_HASH','AUTHORITIES']:
  exec(compile(ast.Module([node],type_ignores=[]),str(src),'exec'),ns)
paths=[p for p,h in ns['AUTHORITIES']]+['claims/SFT-CHEM-RAMAN-TRANSITION-INTENSITY-009/'+s for s in ['execution.py','certificate.json','independent_validator.py']]+['sft/chemistry/photoluminescence_family_batch_v1.py','sft/chemistry/photoluminescence_family_validation_v1.py']
records=[]
for f in dict.fromkeys(paths):
 p=root/f;p.parent.mkdir(parents=True,exist_ok=True)
 data=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show','76f1b34e9e9682989adcbb088797b4ae4ce4fcf1:'+f]);p.write_bytes(data);records.append({'path':f,'sha256':hashlib.sha256(data).hexdigest(),'bytes':len(data)})
for f,h in ns['AUTHORITIES']:assert 'sha256:'+hashlib.sha256((root/f).read_bytes()).hexdigest()==h,f
Path('work/raman2025_source_pin.json').write_text(json.dumps(dict(commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1',files=records),indent=2)+'\n');print('Pinned',len(records),'files')
s=Path('work/prepare_nmrrelaxation2024_grammar.py').read_text().replace('pinned_nmr2019','pinned_raman2025').replace('nmr_family_batch_v1 import RELAXATION_SPEC','photoluminescence_family_batch_v1 import RAMAN_SPEC').replace('STATE_SYMMETRY_SPEC=RELAXATION_SPEC','STATE_SYMMETRY_SPEC=RAMAN_SPEC').replace('nmrrelaxation','raman').replace('NMRRelaxationExchange','RamanTransitionIntensity').replace('2024','2025')
Path('work/prepare_raman2025_grammar.py').write_text(s)
