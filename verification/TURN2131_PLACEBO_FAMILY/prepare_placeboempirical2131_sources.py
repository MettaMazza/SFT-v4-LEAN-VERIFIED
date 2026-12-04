from pathlib import Path
import sys,subprocess,json,hashlib
w=Path('work');stage=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.medicine;sft.medicine.__path__=[str(stage/'sft/medicine')]+list(sft.medicine.__path__)
import sft.medicine.placebo_nocebo_external_v1 as source
from sft.engine.canonical import canonical_value
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';rows={}
def stage_file(rel):
 raw=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+rel]);p=stage/rel;p.parent.mkdir(parents=True,exist_ok=True)
 if p.exists():assert p.read_bytes()==raw,rel
 else:p.write_bytes(raw)
 rows[rel]=dict(path=rel,file=str(p),bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest());return raw
registries=[]
for relative in source.OBSERVATION_FILES:
 rel=source.ROOT_DIR+'/'+relative;raw=stage_file(rel);data=json.loads(raw);iraw=stage_file(data['target_identity_registration_path'])
 for row in data['documents']:stage_file(row['snapshot_path'])
 registries.append(dict(path=rel,raw=raw.decode(),identity_path=data['target_identity_registration_path'],identity_raw=iraw.decode()))
for rel in [source.external_registration_record()['preseal_exclusion'],*source.external_registration_record()['retry_receipts']]:stage_file(rel)
try:target={'ok':canonical_value(source.source_target(stage))}
except Exception as e:target={'exception':type(e).__name__,'error':str(e)}
for name,value in [('source_files',list(rows.values())),('registries',registries),('original_target',target),('registration_expected',canonical_value(source.external_registration_record())),('prediction_program_expected',source.prediction_program_document())]:(w/f'placeboempirical2131_{name}.json').write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n')
print('Pinned',len(rows),'files',sum(x['bytes']for x in rows.values()),'bytes; original result',target)
