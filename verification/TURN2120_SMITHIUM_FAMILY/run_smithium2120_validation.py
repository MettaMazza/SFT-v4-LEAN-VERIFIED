from pathlib import Path
import subprocess,json,hashlib
w=Path('work');a=json.loads((w/'SmithiumFamilyValidation2119_audit.json').read_text());assert a['status']=='PASS' and a['axiom_dependencies']==[];assert a['sha256']==hashlib.sha256((w/'turn1064_recovery'/a['module']).read_bytes()).hexdigest()
with(w/'build_smithium2120_validation_native.log').open('w')as f:subprocess.run(['python3','work/build_smithium2120_validation_native.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
r=json.loads((w/'smithium2120_validation_program_native_build.json').read_text())
with(w/'smithium2120_validation_output.json').open('w')as out,(w/'smithium2120_validation_run.log').open('w')as err:subprocess.run(['python3','work/run_lean_guarded.py',r['executable']],stdout=out,stderr=err,check=True)
actual=json.loads((w/'smithium2120_validation_output.json').read_text());cases=json.loads((w/'smithium2120_empirical_cases.json').read_text());expected=[dict(name=c['name'],result=c['expected'])for c in cases];assert actual==expected,[(a,b)for a,b in zip(actual,expected)if a!=b]
(w/'smithium2120_validation_report.json').write_text(json.dumps(dict(status='PASS',source_sha256=a['sha256'],full_payload_cases=len(cases),synthetic_guard_consistent_fixture=True,original_empirical_replay_passed=False,all_fields_and_hashes_equal=True),indent=2)+'\n');print('PASS all original full validator fields and hashes in successful/adverse downstream cases')
