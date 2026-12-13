from pathlib import Path
import json,hashlib,subprocess
w=Path('work');a=json.loads((w/'SmithiumSourceTarget2119_audit.json').read_text());assert a['status']=='PASS' and a['axiom_dependencies']==[];assert a['sha256']==hashlib.sha256((w/'turn1064_recovery'/a['module']).read_bytes()).hexdigest()
with(w/'build_smithium2120_target_native_final.log').open('w')as f:subprocess.run(['python3','work/build_smithium2120_target_native.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
r=json.loads((w/'smithium2120_target_program_native_build.json').read_text())
with(w/'smithium2120_target_output.json').open('w')as out,(w/'smithium2120_target_run.log').open('w')as err:subprocess.run(['python3','work/run_lean_guarded.py',r['executable']],stdout=out,stderr=err,check=True)
actual=json.loads((w/'smithium2120_target_output.json').read_text());expected=[dict(name='original_pinned',result=json.loads((w/'smithium2119_original_target_replay.json').read_text()))]+[dict(name=c['name'],result=c['expected'])for c in json.loads((w/'smithium2120_source_cases.json').read_text())];assert actual==expected,[(x,y)for x,y in zip(actual,expected)if x!=y]
(w/'smithium2120_target_report.json').write_text(json.dumps(dict(status='PASS',source_sha256=a['sha256'],original_pinned_result=actual[0],synthetic_downstream_cases=len(actual)-1,axiom_dependencies=[]),indent=2)+'\n');print('PASS original pinned rejection plus14 downstream source cases')
