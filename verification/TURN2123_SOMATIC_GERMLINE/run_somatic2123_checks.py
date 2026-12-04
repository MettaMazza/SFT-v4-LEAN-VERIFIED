from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'SomaticGermlineOrbitEntryEvidence2123_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_somatic2123_native.py'],check=True)
subprocess.run(['python3','work/run_somatic2123_program.py'],check=True)
r=json.load(open(w/'somatic2123_entry_program_native_build.json'));out=w/'somatic2123_science_output.json'
with out.open('w')as f, (w/'somatic2123_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'somatic2123_original_science.json'));assert a==b
(w/'somatic2123_science_report.json').write_text(json.dumps(dict(status='PASS',cases=len(a),source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/Biology/SomaticGermlineOrbit.lean').read_bytes()).hexdigest(),comparison='All seven returned fields, exact ordered Fold transient and first-return trace, original positive-power and odd-denominator/Boolean guards.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
