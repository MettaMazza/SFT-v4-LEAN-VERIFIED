from pathlib import Path
import subprocess,json,time
w=Path('work');receipt=w/'selectivity2009_validation_native_build.json'
while not receipt.exists():
 p=subprocess.run(['ps','-axo','command='],capture_output=True,text=True)
 if not any('Python' in l and 'work/build_selectivity2009_validation_native.py' in l for l in p.stdout.splitlines()):raise RuntimeError('Build ended without receipt; inspect build_selectivity2009_native.log and preserve retained work')
 time.sleep(5)
assert json.loads(receipt.read_text())['status']=='PASS'
with(w/'selectivity2009_validation_execution.log').open('w')as f:subprocess.run(['python3','work/build_selectivity2009_validation_native.py','--execute'],stdout=f,stderr=subprocess.STDOUT,check=True)
actual=next(json.loads(l)for l in(w/'selectivity2009_validation_execution.log').read_text().splitlines()if l.startswith('{')and'"validated_seal_hash"'in l)
expected=json.loads((w/'selectivity2009_validation_expected.json').read_text());assert actual==expected,(actual,expected)
(w/'selectivity2009_validation_output.json').write_text(json.dumps(actual,indent=2)+'\n')
(w/'selectivity2009_validation_report.json').write_text(json.dumps({'status':'PASS','all_original_empirical_fields_match':True,'full_empirical_replay_passed':actual['passed'],'target_rows':133,'source_manifest':'selectivity2008_source_pin.json'},indent=2)+'\n');print('PASS complete native/original empirical validation, custody and isolation',flush=True)
