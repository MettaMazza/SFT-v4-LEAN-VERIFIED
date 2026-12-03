from pathlib import Path
import json,copy,sys,subprocess,hashlib
w=Path('work');p=w/'tesla2090_final_program_output.json';raw=p.read_text()
try:actual=json.loads(raw)
except json.JSONDecodeError:actual=json.loads(raw.splitlines()[0])
expected=json.load(open(w/'tesla2090_final_original_program.json'));assert actual==expected,[k for k in expected if actual.get(k)!=expected[k]];p.write_text(json.dumps(actual,indent=2)+'\n')
(w/'tesla2090_final_program_report.json').write_text(json.dumps(dict(status='PASS',candidate_rows=256,comparison='Complete current native StructuralPhysicsProgram output against original pinned source: registration, census, decisions, closure, controls and unknown-ID behavior'),indent=2)+'\n')
cid='SFT-PHYS-TESLA-LONGITUDINAL-TRANSVERSE-080';root=(w/'pinned1312').resolve();validator=root/'generated/physics/tesla_resonance_family_validator_v2.py';results=[]
for case in ['original','omitted_candidate','additional_survivor','failed_control']:
 sealed=copy.deepcopy(dict(actual,claim_id=cid,seal_hash='native-tesla2090'))
 if case=='omitted_candidate':sealed['census']['candidates']=sealed['census']['candidates'][1:]
 if case=='additional_survivor':sealed['decisions'][0]['survives']=True
 if case=='failed_control':sealed['controls'][0]['passed']=False
 f=w/f'tesla2090_final_native_independent_{case}.json';f.write_text(json.dumps(sealed))
 p=subprocess.run([sys.executable,str(validator),cid,str(root),str(f.resolve())],capture_output=True,text=True);assert p.returncode==(0 if case=='original'else 1),(case,p.stderr);result=json.loads(p.stdout);assert result['passed']==(case=='original'),result;results.append(dict(case=case,exit_code=p.returncode,result=result))
(w/'tesla2090_final_native_independent_report.json').write_text(json.dumps(dict(status='PASS',validator_sha256=hashlib.sha256(validator.read_bytes()).hexdigest(),cases=results),indent=2)+'\n');print('PASS complete256 native programme; original external validator accepts current native output and rejects three adverse variants')
