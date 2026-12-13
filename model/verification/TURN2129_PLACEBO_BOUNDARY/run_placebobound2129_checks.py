from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'PlaceboAvailableStateEntryEvidence2129_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_placebobound2129_native.py'],check=True)
subprocess.run(['python3','work/run_placebobound2129_program.py'],check=True)
r=json.load(open(w/'placebobound2129_entry_program_native_build.json'));out=w/'placebobound2129_science_output.json'
with out.open('w')as f, (w/'placebobound2129_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'placebobound2129_ledger.json'));assert a==b
(w/'placebobound2129_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/Medicine/PlaceboAvailableState.lean').read_bytes()).hexdigest(),comparison='Complete original six-field state/route record, both ordered route lists, state-set preservation and original absent-state controls.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
