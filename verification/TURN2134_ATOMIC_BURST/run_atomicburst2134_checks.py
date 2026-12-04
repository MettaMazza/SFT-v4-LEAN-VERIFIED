from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'AtomicBurstEntryEvidence2134_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_atomicburst2134_native.py'],check=True)
subprocess.run(['python3','work/run_atomicburst2134_program.py'],check=True)
r=json.load(open(w/'atomicburst2134_entry_program_native_build.json'));out=w/'atomicburst2134_science_output.json'
with out.open('w')as f, (w/'atomicburst2134_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'atomicburst2134_ledger.json'));assert a==b
(w/'atomicburst2134_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/AstronomyCosmology/AtomicBurst.lean').read_bytes()).hexdigest(),comparison='Complete original five-field atomicburst lock, both basins/images, normalized lock, partition and one-Fold step count.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
