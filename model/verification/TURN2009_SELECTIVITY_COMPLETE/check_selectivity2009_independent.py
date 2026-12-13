from pathlib import Path
import subprocess,time,json,sys,copy
w=Path('work');report=w/'selectivity2009_program_report.json'
assert json.loads(report.read_text())['status']=='PASS'
actual=next(json.loads(l)for l in(w/'selectivity2009_program_execution.log').read_text().splitlines()if l.startswith('{')and'"registration"'in l)
cid='SFT-CHEM-SELECTIVITY-COMPLETE-DISTRIBUTION-014';validator=(w/'pinned_selectivity2008/claims'/cid/'independent_validator.py').resolve();results=[]
for case in ['original','omitted_candidate','additional_survivor','failed_control']:
 sealed=copy.deepcopy(dict(actual,claim_id=cid,seal_hash='native-selectivity2009'))
 if case=='omitted_candidate':sealed['census']['candidates']=sealed['census']['candidates'][1:]
 if case=='additional_survivor':sealed['decisions'][0]['survives']=True
 if case=='failed_control':sealed['controls'][0]['passed']=False
 f=w/f'selectivity2009_independent_{case}.json';f.write_text(json.dumps(sealed));p=subprocess.run([sys.executable,str(validator),str(f.resolve())],capture_output=True,text=True,check=True);result=json.loads(p.stdout);assert result['passed']==(case=='original');results.append(dict(case=case,result=result))
(w/'selectivity2009_independent_report.json').write_text(json.dumps(dict(status='PASS',cases=results),indent=2)+'\n')
print('PASS original plus three adverse independent cases',flush=True)
