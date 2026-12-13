from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'SolarRadioUnitReleaseEntryEvidence2133_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_unitrelease2133_native.py'],check=True)
subprocess.run(['python3','work/run_unitrelease2133_program.py'],check=True)
r=json.load(open(w/'unitrelease2133_entry_program_native_build.json'));out=w/'unitrelease2133_science_output.json'
with out.open('w')as f, (w/'unitrelease2133_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'unitrelease2133_science_expected.json'));assert a==b
(w/'unitrelease2133_science_report.json').write_text(json.dumps(dict(status='PASS',cases=10,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/AstronomyCosmology/SolarRadioUnitRelease.lean').read_bytes()).hexdigest(),comparison='All original size/share/whole rows and product flags at depths1,2,10,16,32; exact negative/zero guards, original boolean aliases and default10.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
