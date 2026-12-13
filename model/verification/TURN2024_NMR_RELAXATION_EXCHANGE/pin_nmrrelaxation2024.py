from pathlib import Path
import json,hashlib,subprocess
w=Path('work');stage=w/'pinned_nmr2019';p=json.loads((w/'nmr2019_source_pin.json').read_text());cid='SFT-CHEM-NMR-RELAXATION-EXCHANGE-008';records={x['path']:x for x in p['files']}
for rel,row in records.items():assert hashlib.sha256((stage/rel).read_bytes()).hexdigest()==row['sha256']
for name in ['execution.py','certificate.json','independent_validator.py']:
 rel=f'claims/{cid}/{name}';b=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',p['commit']+':'+rel]);f=stage/rel;f.parent.mkdir(parents=True,exist_ok=True);f.write_bytes(b);records[rel]=dict(path=rel,sha256=hashlib.sha256(b).hexdigest())
fixed=next(iter(p['entry_execution_files'].values()));files=[f for f in fixed if not f.startswith('claims/')]+[f'claims/{cid}/execution.py'];p.update(entry_execution_files={cid:files},files=list(records.values()));(w/'nmrrelaxation2024_source_pin.json').write_text(json.dumps(p,indent=2)+'\n');print('Pinned coupling execution and original records; shared source hashes unchanged')
