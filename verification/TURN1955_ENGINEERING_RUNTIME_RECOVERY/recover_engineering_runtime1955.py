from pathlib import Path
import subprocess,json,hashlib,sys
w=Path('work');r=w/'v3-runtime500';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';repo='/Volumes/One Touch/ernos-labs-sft-platform';rows=[]
def fetch(rel):
 b=subprocess.check_output(['git','-C',repo,'show',pin+':'+rel]);p=r/rel
 if p.exists():assert p.read_bytes()==b,rel
 else:p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
 rows.append(dict(path=rel,sha256=hashlib.sha256(b).hexdigest()));return b
seal=json.loads(fetch('experiments/sealed_predictions/engineering_translation_foundation_complete_pre_source.json'))
for rel in seal['sealed_files']:fetch(rel)
t=json.loads(fetch('experiments/engineering_translation/external_targets.json'))
for row in t['targets']:fetch(row['target_record_path'])
(w/'engineering_runtime_recovery1955.json').write_text(json.dumps(dict(status='PASS',pin=pin,files=rows),indent=2)+'\n')
print('Restored/compared',len(rows),'pinned files',flush=True)
