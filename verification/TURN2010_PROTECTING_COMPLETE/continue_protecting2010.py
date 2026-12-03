from pathlib import Path
import subprocess,time,json,hashlib,sys
w=Path('work');r=w/'turn1064_recovery';receipt=w/'ProtectingGroupEvidence2010_audit.json'
while not receipt.exists():
 p=subprocess.run(['ps','-p','75624','-o','command='],capture_output=True,text=True)
 if 'build_protecting2010_grammar.py' not in p.stdout:raise RuntimeError('Original grammar builder terminal without audit; inspect its build log, do not duplicate')
 time.sleep(5)
a=json.loads(receipt.read_text());assert a['status']=='PASS' and hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
for script in ['build_protecting2010_validation.py','audit_protecting2010_full.py','build_protecting2010_program_native.py','run_protecting2010_program.py','check_protecting2010_independent.py','check_protecting2010_source_assembly.py','build_protecting2010_validation_native.py']:
 with (w/(script[:-3]+'.log')).open('w') as f:subprocess.run([sys.executable,str(w/script)],stdout=f,stderr=subprocess.STDOUT,check=True)
 print('PASS',script,flush=True)
with (w/'protecting2010_validation_execution.log').open('w') as f:subprocess.run([sys.executable,'work/build_protecting2010_validation_native.py','--execute'],stdout=f,stderr=subprocess.STDOUT,check=True)
outputs=[json.loads(l) for l in (w/'protecting2010_validation_execution.log').read_text().splitlines() if l.startswith('{')]
analysis=next(x for x in outputs if 'summary' in x);assert analysis.pop('omission')=='ORG-015 complete source comparison changed';assert analysis==json.loads((w/'protecting2010_analysis_expected.json').read_text())
actual=next(x for x in outputs if 'validated_seal_hash' in x);assert actual==json.loads((w/'protecting2010_validation_expected.json').read_text())
sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.protecting_group_reversible_batch_v1 import COMPLETENESS_CERTIFICATE
assert next(x for x in outputs if 'completeness_certificate' in x)['completeness_certificate']==COMPLETENESS_CERTIFICATE
(w/'protecting2010_validation_output.json').write_text(json.dumps(actual,indent=2)+'\n')
for n,x in [('analysis',dict(status='PASS',targets=5,summary_fields=4,omission_rejected=True)),('validation',dict(status='PASS',all_original_empirical_fields_match=True,full_empirical_replay_passed=actual['passed'],target_rows=5,completeness_certificate_match=True))]:
 (w/f'protecting2010_{n}_report.json').write_text(json.dumps(x,indent=2)+'\n')
print('PASS full native/original analysis, omission, certificate and empirical comparison',flush=True)
