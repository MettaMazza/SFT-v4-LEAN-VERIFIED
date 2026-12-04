from pathlib import Path
import subprocess,json,time,hashlib
w=Path('work');p=w/'electrovector2167_entry_program_native_build.json'
while not p.exists():time.sleep(3)
r=json.loads(p.read_text());assert r['status']=='PASS';assert hashlib.sha256(Path(r['executable']).read_bytes()).hexdigest()==r['executable_sha256']
source=json.load(open(w/'electrovector2167_original_program.json'))['registration']['source_hash']
with(w/'electrovector2167_program_output.json').open('w') as out,(w/'electrovector2167_program_run.log').open('w') as log:
 subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],source],stdout=out,stderr=log,check=True)
subprocess.run(['python3','work/check_electrovector2167_program.py'],check=True)
