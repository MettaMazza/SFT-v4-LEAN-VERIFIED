from pathlib import Path
import subprocess,time,json,sys,copy
w=Path('work');report=w/'retrosynthetic2011_program_report.json'
assert json.loads(report.read_text())['status']=='PASS'
actual=next(json.loads(l)for l in(w/'retrosynthetic2011_program_execution.log').read_text().splitlines()if l.startswith('{')and'"registration"'in l)
cid='SFT-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016';validator=(w/'pinned_retrosynthetic2011/claims'/cid/'independent_validator.py').resolve();results=[]
for case in ['original','omitted_candidate','additional_survivor','failed_control']:
 sealed=copy.deepcopy(dict(actual,claim_id=cid,seal_hash='native-retrosynthetic2011'))
 if case=='omitted_candidate':sealed['census']['candidates']=sealed['census']['candidates'][1:]
 if case=='additional_survivor':sealed['decisions'][0]['survives']=True
 if case=='failed_control':sealed['controls'][0]['passed']=False
 f=w/f'retrosynthetic2011_independent_{case}.json';f.write_text(json.dumps(sealed));p=subprocess.run([sys.executable,str(validator),str(f.resolve())],capture_output=True,text=True,check=True);result=json.loads(p.stdout);assert result['passed']==(case=='original');results.append(dict(case=case,result=result))
(w/'retrosynthetic2011_independent_report.json').write_text(json.dumps(dict(status='PASS',cases=results),indent=2)+'\n')
print('PASS original plus three adverse independent cases',flush=True)
