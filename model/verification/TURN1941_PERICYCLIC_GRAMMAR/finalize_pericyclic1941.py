from pathlib import Path
import subprocess,time,json,sys,copy
w=Path('work');report=w/'pericyclic1941_program_report.json'
while not report.exists():
 p=subprocess.run(['ps','-p','47878','-o','command='],capture_output=True,text=True)
 if 'finish_pericyclic1941.py'not in p.stdout:raise RuntimeError('Programme controller ended without PASS receipt; preserve outputs and inspect finish_pericyclic1941.log')
 time.sleep(5)
assert json.loads(report.read_text())['status']=='PASS'
actual=next(json.loads(l)for l in(w/'pericyclic1941_program_execution.log').read_text().splitlines()if l.startswith('{')and'"registration"'in l)
cid='SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012';validator=(w/'pinned_pericyclic1942/claims'/cid/'independent_validator.py').resolve();results=[]
for case in ['original','omitted_candidate','additional_survivor','failed_control']:
 sealed=copy.deepcopy(dict(actual,claim_id=cid,seal_hash='native-pericyclic1941'))
 if case=='omitted_candidate':sealed['census']['candidates']=sealed['census']['candidates'][1:]
 if case=='additional_survivor':sealed['decisions'][0]['survives']=True
 if case=='failed_control':sealed['controls'][0]['passed']=False
 f=w/f'pericyclic1941_independent_{case}.json';f.write_text(json.dumps(sealed));p=subprocess.run([sys.executable,str(validator),str(f.resolve())],capture_output=True,text=True,check=True);result=json.loads(p.stdout);assert result['passed']==(case=='original');results.append(dict(case=case,result=result))
(w/'pericyclic1941_independent_report.json').write_text(json.dumps(dict(status='PASS',cases=results),indent=2)+'\n')
subprocess.run([sys.executable,'work/record_pericyclic1941_program.py'],check=True)
import shutil
r=w/'turn1064_recovery';d=r/'verification/TURN1941_PERICYCLIC_GRAMMAR'
shutil.copyfile(w/'pericyclic1941_independent_report.json',d/'pericyclic1941_independent_report.json');shutil.copyfile(__file__,d/Path(__file__).name)
print('PASS source-manifest-bound original/native programme and all four independent validator cases; empirical implementation remains',flush=True)
