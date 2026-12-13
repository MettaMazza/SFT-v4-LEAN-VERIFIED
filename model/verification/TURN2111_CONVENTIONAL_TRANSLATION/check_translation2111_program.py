from pathlib import Path
import json,copy,sys,subprocess,hashlib
w=Path('work');actual=json.loads((w/'translation2111_program_output.json').read_text());expected=json.load(open(w/'translation2111_original_program.json'));assert actual==expected,[k for k in expected if actual.get(k)!=expected[k]]
(w/'translation2111_program_report.json').write_text(json.dumps(dict(status='PASS',candidate_rows=256,comparison='Every current native GeneratedComputationProgram output field compared directly with pinned V3: registration, census, decisions, closure, controls and unknown ID.'),indent=2)+'\n')
cid='SFT-COMP-CPLX-CONVENTIONAL-TRANSLATION-003';validator=(w/'pinned1312/claims'/cid/'independent_validator.py').resolve();results=[]
for case in ['original','omitted_candidate','additional_survivor','failed_control']:
 sealed=copy.deepcopy(dict(actual,claim_id=cid,seal_hash='native-translation2111'))
 if case=='omitted_candidate':sealed['census']['candidates']=sealed['census']['candidates'][1:]
 if case=='additional_survivor':sealed['decisions'][0]['survives']=True
 if case=='failed_control':sealed['controls'][0]['passed']=False
 f=w/f'translation2111_native_independent_{case}.json';f.write_text(json.dumps(sealed))
 p=subprocess.run([sys.executable,str(validator),str(f.resolve())],capture_output=True,text=True,check=True);result=json.loads(p.stdout);assert result['passed']==(case=='original');results.append(dict(case=case,exit_code=p.returncode,result=result))
(w/'translation2111_native_independent_report.json').write_text(json.dumps(dict(status='PASS',validator_sha256=hashlib.sha256(validator.read_bytes()).hexdigest(),cases=results),indent=2)+'\n');print('PASS all256nativeprogramme records and original independent validator plus3adverses')
