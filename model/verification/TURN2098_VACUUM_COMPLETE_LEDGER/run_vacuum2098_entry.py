from pathlib import Path
import time,json,subprocess,sys,hashlib
w=Path('work');r=w/'turn1064_recovery'
for suffix in ['Witnesses','Grammar','Controls','Evidence']:
 p=w/f'VacuumCompleteLedgerEntry{suffix}2098_audit.json'
 while not p.exists():time.sleep(3)
 a=json.loads(p.read_text());assert a['status']=='PASS'and a['axiom_dependencies']==[]
 assert hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
subprocess.run([sys.executable,'work/build_vacuum2098_entry_native.py'],check=True)
with (w/'vacuum2098_program_output.json').open('w')as f:subprocess.run([sys.executable,'work/build_vacuum2098_entry_native.py','--execute',json.load(open(w/'vacuum2098_program_manifest.json'))['manifest_hash']],stdout=f,check=True)
subprocess.run([sys.executable,'work/check_vacuum2098_outputs.py'],check=True)
print('PASS current256-alternative native entry and original independent validator; core domain comparisons still required',flush=True)
