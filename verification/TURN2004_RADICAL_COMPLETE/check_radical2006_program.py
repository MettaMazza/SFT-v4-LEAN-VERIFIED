from pathlib import Path
import subprocess,json,time,sys,copy,hashlib
w=Path('work');r=w/'radical2006_program_native_build.json'
while not r.exists():
 ps=subprocess.check_output(['ps','-axo','command='],text=True)
 assert any('Python' in s and s.rstrip().endswith('work/build_radical2006_program_native.py') for s in ps.splitlines()),'Native build terminal; inspect log'
 time.sleep(5)
source=json.loads((w/'radical2004_source_assembly_report.json').read_text())['source_hash']
with (w/'radical2006_program_execution.log').open('w') as f:subprocess.run(['python3','work/build_radical2006_program_native.py','--execute',source],stdout=f,stderr=subprocess.STDOUT,check=True)
actual=next(json.loads(l) for l in (w/'radical2006_program_execution.log').read_text().splitlines() if l.startswith('{') and '"registration"' in l)
expected=json.loads((w/'radical2004_original_program.json').read_text());assert actual==expected
(w/'radical2006_program_report.json').write_text(json.dumps(dict(status='PASS',candidate_rows=256,original_controls=4,all_program_fields_match=True,source_hash_test_argument=source,method='Same preserved driver compiled using source-hash-bound retained objects; complete output equality with pinned original programme',driver_sha256=hashlib.sha256((w/'RadicalNetworkProgram2004.lean').read_bytes()).hexdigest()),indent=2)+'\n');print('PASS compiled programme complete equality',flush=True)
cid='SFT-CHEM-RADICAL-REACTION-NETWORK-013';validator=(w/'pinned_radical2004/claims'/cid/'independent_validator.py').resolve();results=[]
for case in ['original','omitted_candidate','additional_survivor','failed_control']:
 sealed=copy.deepcopy(dict(actual,claim_id=cid,seal_hash='native-radical2006'))
 if case=='omitted_candidate':sealed['census']['candidates']=sealed['census']['candidates'][1:]
 if case=='additional_survivor':sealed['decisions'][0]['survives']=True
 if case=='failed_control':sealed['controls'][0]['passed']=False
 f=w/f'radical2006_independent_{case}.json';f.write_text(json.dumps(sealed));p=subprocess.run([sys.executable,str(validator),str(f.resolve())],capture_output=True,text=True,check=True);result=json.loads(p.stdout);assert result['passed']==(case=='original');results.append(dict(case=case,result=result))
(w/'radical2006_independent_report.json').write_text(json.dumps(dict(status='PASS',cases=results),indent=2)+'\n');print('PASS original independent validator plus three adverse cases',flush=True)
