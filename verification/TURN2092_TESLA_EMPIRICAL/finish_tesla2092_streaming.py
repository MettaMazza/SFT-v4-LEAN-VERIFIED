from pathlib import Path
import json,subprocess,sys,time,hashlib
w=Path('work');H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for kind in ['direct','validation']:
 receipt=w/f'tesla2092_{kind}_streaming_native_build.json'
 while not receipt.exists():time.sleep(2)
 assert json.load(open(receipt))['status']=='PASS'
# Run two independent comparisons concurrently under the common resource gate.
children=[]
for kind in ['direct','validation']:
 out=(w/f'tesla2092_{kind}_streaming_output.json').open('w')
 child=subprocess.Popen([sys.executable,f'work/build_tesla2092_{kind}_streaming_native.py','--execute'],stdout=out)
 children.append((kind,child,out))
for kind,child,out in children:
 assert child.wait()==0,kind
 out.close()
 python='work/nuchem1108_env/bin/python' if kind=='direct' else sys.executable
 subprocess.run([python,f'work/check_tesla2092_{kind}.py',f'work/tesla2092_{kind}_streaming_output.json'],check=True)
a=json.load(open(w/'TeslaFamilyObservationStreaming2092_audit.json'));assert a['status']=='PASS' and a['axiom_dependencies']==[]
(w/'tesla2092_streaming_execution_check.json').write_text(json.dumps(dict(status='PASS',equivalence_sha256=a['sha256'],outputs={kind:H(w/f'tesla2092_{kind}_streaming_output.json') for kind in ['direct','validation']},build_receipts={kind:H(w/f'tesla2092_{kind}_streaming_native_build.json')for kind in ['direct','validation']},preserved_original_jobs=[11458,11851],proofs=['streamHashSame','verifySourcesSame','directSame','validateSame']),indent=2)+'\n')
subprocess.run([sys.executable,'work/register_tesla2092.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_tesla2092.py'],check=True)
print('PASS equivalent native comparisons, registration and frozen checkpoint',flush=True)
