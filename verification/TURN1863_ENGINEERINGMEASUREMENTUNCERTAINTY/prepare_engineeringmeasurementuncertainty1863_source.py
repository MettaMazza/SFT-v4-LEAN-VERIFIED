from pathlib import Path
import json,subprocess,hashlib
w=Path('work');r=w/'turn1064_recovery'
c=json.loads((r/'COVERAGE.json').read_text());by={x['claim_id']:x for x in c['claims']};deps=by['SFT-ENG-MEASUREMENT-UNCERTAINTY-001']["v3_registration"]["dependencies"]
for n in ['prepare_engineeringmeasurementuncertainty1863_original.py','generate_engineeringmeasurementuncertainty1863.py','generate_engineeringmeasurementuncertainty1863_empirical.py','prepare_engineeringmeasurementuncertainty1863_empirical.py']:subprocess.run(['python3',str(w/n)],check=True)
p=w/'engineeringmeasurementuncertainty1863_empirical_input.json';v=json.loads(p.read_text());sealpath='experiments/sealed_predictions/engineering_translation_foundation_complete_pre_source.json';seal=json.loads((w/'v3-runtime500'/sealpath).read_text());files=list(dict.fromkeys([sealpath,*seal['sealed_files'],'experiments/engineering_translation/external_targets.json',v['path']]));rows=[]
for rel in files:
 b=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show','76f1b34e9e9682989adcbb088797b4ae4ce4fcf1:'+rel]);q=w/'pinned1863'/rel;q.parent.mkdir(parents=True,exist_ok=True)
 if q.exists():assert q.read_bytes()==b
 else:q.write_bytes(b)
 rows.append({'path':rel,'sha256':hashlib.sha256(b).hexdigest()})
v['files']=files;p.write_text(json.dumps(v,indent=2)+'\n');(w/'engineeringmeasurementuncertainty1863_empirical_pin.json').write_text(json.dumps(rows,indent=2)+'\n')
(w/'engineeringmeasurementuncertainty1863_source_identity.json').write_text(json.dumps(dict(status='PASS',prerequisites=len(deps),source_commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1',empirical_files=len(files)),indent=2)+'\n')
(w/'engineeringmeasurementuncertainty1863_native').mkdir(exist_ok=True)
print('Original preparation complete; prerequisites',len(deps),'source assembly files',len(files))
