from pathlib import Path
import json,time,subprocess,hashlib,sys
w=Path('work');r=w/'turn1064_recovery'
while not (w/'TeslaCommonModes2090_audit.json').exists():time.sleep(5)
a=json.load(open(w/'TeslaCommonModes2090_audit.json'));assert a['status']=='PASS' and a['sha256']==hashlib.sha256((r/a['module']).read_bytes()).hexdigest()
subprocess.run([sys.executable,'work/run_tesla2090_cases.py'],check=True)
while not (w/'tesla2090_program_manifest.json').exists():time.sleep(5)
for f in ['prepare_tesla2090_entry.py','build_tesla2090_entry.py','prepare_tesla2090_native.py','finish_tesla2090_checks.py']:
 subprocess.run([sys.executable,'work/'+f],check=True)
print('PASS Tesla080 checks; registration required',flush=True)
