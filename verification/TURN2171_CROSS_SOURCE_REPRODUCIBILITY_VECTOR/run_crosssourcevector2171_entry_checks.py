from pathlib import Path
import subprocess,time,json,hashlib
w=Path('work');r=w/'turn1064_recovery';p=w/'CrossSourceReproducibilityValidationVectorEntryEvidence2171_audit.json'
while not p.exists():time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS' and a['axiom_dependencies']==[]
assert hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
subprocess.run(['python3','work/build_crosssourcevector2171_native.py'],check=True)
subprocess.run(['python3','work/run_crosssourcevector2171_program.py'],check=True)
print('Entry programme and independent validator complete; original full empirical comparison remains pending.',flush=True)
