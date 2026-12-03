from pathlib import Path
import json,time,subprocess,hashlib,sys
w=Path('work');r=w/'turn1064_recovery'
while not (w/'TeslaResonantTransfer2091_audit.json').exists():time.sleep(5)
a=json.load(open(w/'TeslaResonantTransfer2091_audit.json'));assert a['status']=='PASS' and a['sha256']==hashlib.sha256((r/a['module']).read_bytes()).hexdigest()
while not (w/'tesla2091_cases_check.json').exists():time.sleep(5)
assert json.load(open(w/'tesla2091_cases_check.json'))['status']=='PASS'
while not (w/'tesla2091_program_manifest.json').exists():time.sleep(5)
for f in ['prepare_tesla2091_entry.py','build_tesla2091_entry.py','prepare_tesla2091_native.py','finish_tesla2091_checks.py']:
 subprocess.run([sys.executable,'work/'+f],check=True)
print('PASS Tesla081 checks; registration required',flush=True)
