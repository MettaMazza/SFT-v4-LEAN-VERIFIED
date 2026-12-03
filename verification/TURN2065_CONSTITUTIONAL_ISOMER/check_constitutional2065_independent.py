from pathlib import Path
import json,copy,subprocess,sys,hashlib
w=Path('work');cid='SFT-CHEM-CONSTITUTIONAL-ISOMER-ENUMERATION-004';validator=(w/'pinned1312/claims'/cid/'independent_validator.py').resolve();actual=json.loads((w/'constitutional2065_program_output.json').read_text());cases=[]
for case in ['original','omitted_candidate','additional_survivor','failed_control']:
 sealed=copy.deepcopy(dict(actual,claim_id=cid,seal_hash='native-constitutional2065'))
 if case=='omitted_candidate':sealed['census']['candidates']=sealed['census']['candidates'][1:]
 if case=='additional_survivor':sealed['decisions'][0]['survives']=True
 if case=='failed_control':sealed['controls'][0]['passed']=False
 f=w/('constitutional2065_native_independent_'+case+'.json');f.write_text(json.dumps(sealed))
 p=subprocess.run([sys.executable,str(validator),str(f.resolve())],capture_output=True,text=True,check=True);result=json.loads(p.stdout);assert result['passed']==(case=='original')
 cases.append(dict(case=case,result=result))
(w/'constitutional2065_native_independent_report.json').write_text(json.dumps(dict(status='PASS',input='Current native programme compared exactly to retained pinned original output',validator_sha256=hashlib.sha256(validator.read_bytes()).hexdigest(),cases=cases),indent=2)+'\n')
print('PASS original independent validator: original accepted, three adverse cases rejected')
