from pathlib import Path
import json,copy,sys,subprocess,hashlib
w=Path('work');actual=json.loads((w/'crosssourcevector2171_program_output.json').read_text());expected=json.load(open(w/'crosssourcevector2171_original_program.json'));assert actual==expected,[k for k in expected if actual.get(k)!=expected[k]]
(w/'crosssourcevector2171_program_report.json').write_text(json.dumps(dict(status='PASS',candidate_rows=256,comparison='Every current native Program output field compared directly with pinned V3: registration, census, decisions, closure, controls and unknown ID.'),indent=2)+'\n')
cid='SFT-CHEM-VALIDATION-CROSS-SOURCE-REPRODUCIBILITY-VECTOR-010';validator=(w/'pinned1312/generated/chemistry/valid_001_012_validator_v2.py').resolve();results=[]
for case in ['original','omitted_candidate','additional_survivor','failed_control']:
 sealed=copy.deepcopy(dict(actual,claim_id=cid,seal_hash='native-crosssourcevector2171'))
 if case=='omitted_candidate':sealed['census']['candidates']=sealed['census']['candidates'][1:]
 if case=='additional_survivor':sealed['decisions'][0]['survives']=True
 if case=='failed_control':sealed['controls'][0]['passed']=False
 f=w/f'crosssourcevector2171_native_independent_{case}.json';f.write_text(json.dumps(sealed))
 p=subprocess.run([sys.executable,str(validator),cid,str((w/"pinned1312").resolve()),str(f.resolve())],capture_output=True,text=True);assert p.returncode==(0 if case=="original" else 1);result=json.loads(p.stdout);assert result['passed']==(case=='original');results.append(dict(case=case,exit_code=p.returncode,result=result))
(w/'crosssourcevector2171_native_independent_report.json').write_text(json.dumps(dict(status='PASS',validator_sha256=hashlib.sha256(validator.read_bytes()).hexdigest(),cases=results),indent=2)+'\n');print('PASS all256nativeprogramme records and original independent validator plus3adverses')
