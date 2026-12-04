from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'AutocatalyticIgnitionEntryEvidence2121_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_ignition2121_native.py'],check=True)
subprocess.run(['python3','work/run_ignition2121_program.py'],check=True)
r=json.load(open(w/'ignition2121_entry_program_native_build.json'));out=w/'ignition2121_science_output.json'
with out.open('w')as f, (w/'ignition2121_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'ignition2121_original_science.json'));assert a==b
(w/'ignition2121_science_report.json').write_text(json.dumps(dict(status='PASS',cases=len(a),source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/Biology/AutocatalyticIgnition.lean').read_bytes()).hexdigest(),comparison='All seven returned fields and exact Fraction normalization, ordered below-boundary range and four conditions; boolean, negative and below-two input guards.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
