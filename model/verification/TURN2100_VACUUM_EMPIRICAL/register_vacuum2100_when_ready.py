from pathlib import Path
import time,json,hashlib,subprocess,sys
w=Path('work');H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for n in ['direct_check','validation_check','program_report','native_independent_report']:
 p=w/f'vacuum2100_{n}.json'
 while not p.exists():time.sleep(3)
 assert json.load(open(p))['status']=='PASS'
a=json.load(open(w/'VacuumFamilyObservationStreaming2100_audit.json'));assert a['status']=='PASS'and a['axiom_dependencies']==[]
(w/'vacuum2100_streaming_execution_check.json').write_text(json.dumps(dict(status='PASS',equivalence_sha256=a['sha256'],outputs={kind:H(w/f'vacuum2100_{kind}_output.json')for kind in ['direct','validation']},build_receipts={kind:H(w/f'vacuum2100_{kind}_streaming_native_build.json')for kind in ['direct','validation']},proofs=['streamHashSame','verifySourcesSame','directSame','validateSame']),indent=2)+'\n')
subprocess.run([sys.executable,'work/register_vacuum2100.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_vacuum2100.py'],check=True)
