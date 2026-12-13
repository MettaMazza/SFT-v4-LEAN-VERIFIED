from pathlib import Path
import subprocess,time,json,hashlib,sys
w=Path('work');r=w/'turn1064_recovery';receipt=w/'RetrosynthesisEvidence2011_audit.json'
while not receipt.exists():
 p=subprocess.run(['ps','-p','77215','-o','command='],capture_output=True,text=True)
 if 'build_retrosynthetic2011_grammar.py' not in p.stdout:raise RuntimeError('Original grammar builder terminal without audit; inspect its build log, do not duplicate')
 time.sleep(5)
a=json.loads(receipt.read_text());assert a['status']=='PASS' and hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
for script in ['build_retrosynthetic2011_validation.py','audit_retrosynthetic2011_full.py','build_retrosynthetic2011_program_native.py','run_retrosynthetic2011_program.py','check_retrosynthetic2011_independent.py','check_retrosynthetic2011_source_assembly.py','build_retrosynthetic2011_validation_native.py']:
 with (w/(script[:-3]+'.log')).open('w') as f:subprocess.run([sys.executable,str(w/script)],stdout=f,stderr=subprocess.STDOUT,check=True)
 print('PASS',script,flush=True)
with (w/'retrosynthetic2011_validation_execution.log').open('w') as f:subprocess.run([sys.executable,'work/build_retrosynthetic2011_validation_native.py','--execute'],stdout=f,stderr=subprocess.STDOUT,check=True)
outputs=[json.loads(l) for l in (w/'retrosynthetic2011_validation_execution.log').read_text().splitlines() if l.startswith('{')]
analysis=next(x for x in outputs if 'summary' in x);assert analysis.pop('omission')=='ORG-016 complete source comparison changed';assert analysis==json.loads((w/'retrosynthetic2011_analysis_expected.json').read_text())
actual=next(x for x in outputs if 'validated_seal_hash' in x);assert actual==json.loads((w/'retrosynthetic2011_validation_expected.json').read_text())
sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.retrosynthetic_reconstruction_batch_v1 import COMPLETENESS_CERTIFICATE
assert next(x for x in outputs if 'completeness_certificate' in x)['completeness_certificate']==COMPLETENESS_CERTIFICATE
(w/'retrosynthetic2011_validation_output.json').write_text(json.dumps(actual,indent=2)+'\n')
for n,x in [('analysis',dict(status='PASS',targets=7,summary_fields=6,omission_rejected=True)),('validation',dict(status='PASS',all_original_empirical_fields_match=True,full_empirical_replay_passed=actual['passed'],target_rows=7,completeness_certificate_match=True))]:
 (w/f'retrosynthetic2011_{n}_report.json').write_text(json.dumps(x,indent=2)+'\n')
print('PASS full native/original analysis, omission, certificate and empirical comparison',flush=True)
