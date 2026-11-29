from pathlib import Path
import json,subprocess,hashlib
w=Path('work');r=w/'turn1064_recovery'
c=json.loads((r/'COVERAGE.json').read_text());by={x['claim_id']:x for x in c['claims']};deps=by['SFT-SOCIAL-MEDICINE-PUBLIC-HEALTH-HANDOFF-001']["v3_registration"]["dependencies"]
for n in ['prepare_socialmedicinepublichealthhandoff1820_original.py','generate_socialmedicinepublichealthhandoff1820.py','generate_socialmedicinepublichealthhandoff1820_empirical.py','prepare_socialmedicinepublichealthhandoff1820_empirical.py']:subprocess.run(['python3',str(w/n)],check=True)
p=w/'socialmedicinepublichealthhandoff1820_empirical_input.json';v=json.loads(p.read_text());sealpath='experiments/sealed_predictions/social_collective_foundation_complete_pre_source.json';seal=json.loads((w/'v3-runtime500'/sealpath).read_text());files=list(dict.fromkeys([sealpath,*seal['sealed_files'],'experiments/social_collective_systems/external_targets.json',v['path']]));rows=[]
for rel in files:
 b=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show','76f1b34e9e9682989adcbb088797b4ae4ce4fcf1:'+rel]);q=w/'pinned1820'/rel;q.parent.mkdir(parents=True,exist_ok=True)
 if q.exists():assert q.read_bytes()==b
 else:q.write_bytes(b)
 rows.append({'path':rel,'sha256':hashlib.sha256(b).hexdigest()})
v['files']=files;p.write_text(json.dumps(v,indent=2)+'\n');(w/'socialmedicinepublichealthhandoff1820_empirical_pin.json').write_text(json.dumps(rows,indent=2)+'\n')
(w/'socialmedicinepublichealthhandoff1820_source_identity.json').write_text(json.dumps(dict(status='PASS',prerequisites=len(deps),source_commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1',empirical_files=len(files)),indent=2)+'\n')
(w/'socialmedicinepublichealthhandoff1820_native').mkdir(exist_ok=True)
print('Original preparation complete; prerequisites',len(deps),'source assembly files',len(files))
