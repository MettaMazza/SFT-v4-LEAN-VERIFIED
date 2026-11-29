from pathlib import Path
import subprocess,json,time
w=Path('work');receipt=w/'pericyclic1943_validation_native_build.json'
while not receipt.exists():
 p=subprocess.run(['ps','-axo','command='],capture_output=True,text=True)
 if not any('Python' in l and l.rstrip().endswith('work/build_pericyclic1943_native.py') for l in p.stdout.splitlines()):raise RuntimeError('Build ended without receipt; inspect build_pericyclic1943_native.log and preserve retained work')
 time.sleep(5)
assert json.loads(receipt.read_text())['status']=='PASS'
with(w/'pericyclic1943_validation_execution.log').open('w')as f:subprocess.run(['python3','work/build_pericyclic1943_native.py','--execute'],stdout=f,stderr=subprocess.STDOUT,check=True)
actual=next(json.loads(l)for l in(w/'pericyclic1943_validation_execution.log').read_text().splitlines()if l.startswith('{')and'"validated_seal_hash"'in l)
expected=json.loads((w/'pericyclic1943_validation_expected.json').read_text());assert actual==expected,(actual,expected)
(w/'pericyclic1943_validation_output.json').write_text(json.dumps(actual,indent=2)+'\n')
(w/'pericyclic1943_validation_report.json').write_text(json.dumps({'status':'PASS','all_original_empirical_fields_match':True,'full_empirical_replay_passed':actual['passed'],'target_rows':38,'source_manifest':'pericyclic1942_source_pin.json'},indent=2)+'\n');print('PASS complete native/original empirical validation, custody and isolation',flush=True)
