from pathlib import Path
import json,hashlib,time,subprocess,sys
w=Path('work');r=w/'turn1064_recovery';receipt=w/'TeslaBoundedCavityEntryEvidence2088_audit.json'
while not receipt.exists():time.sleep(5)
a=json.load(open(receipt));assert a['status']=='PASS'and a['axiom_dependencies']==[]and a['sha256']==hashlib.sha256((r/a['module']).read_bytes()).hexdigest()
subprocess.run([sys.executable,'work/build_tesla2088_entry_native.py'],check=True)
h=json.load(open(w/'tesla2088_program_manifest.json'))['manifest_hash']
with(w/'tesla2088_program_output.json').open('w')as f:subprocess.run([sys.executable,'work/build_tesla2088_entry_native.py','--execute',h],stdout=f,check=True)
subprocess.run([sys.executable,'work/check_tesla2088_outputs.py'],check=True)
