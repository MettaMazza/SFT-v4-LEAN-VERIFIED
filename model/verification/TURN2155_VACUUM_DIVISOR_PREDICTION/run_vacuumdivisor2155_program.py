from pathlib import Path
import subprocess,json,time,hashlib
w=Path('work');p=w/'vacuumdivisor2155_entry_program_native_build.json'
while not p.exists():time.sleep(3)
r=json.loads(p.read_text());assert r['status']=='PASS';assert hashlib.sha256(Path(r['executable']).read_bytes()).hexdigest()==r['executable_sha256']
source=json.load(open(w/'vacuumdivisor2155_original_program.json'))['registration']['source_hash']
with(w/'vacuumdivisor2155_program_output.json').open('w') as out,(w/'vacuumdivisor2155_program_run.log').open('w') as log:
 subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],source],stdout=out,stderr=log,check=True)
subprocess.run(['python3','work/check_vacuumdivisor2155_program.py'],check=True)
