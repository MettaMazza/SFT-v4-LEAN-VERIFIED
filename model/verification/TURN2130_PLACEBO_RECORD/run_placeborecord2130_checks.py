from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'PlaceboClinicalRecordEntryEvidence2130_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_placeborecord2130_native.py'],check=True)
subprocess.run(['python3','work/run_placeborecord2130_program.py'],check=True)
r=json.load(open(w/'placeborecord2130_entry_program_native_build.json'));out=w/'placeborecord2130_science_output.json'
with out.open('w')as f, (w/'placeborecord2130_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'placeborecord2130_ledger.json'));assert a==b
(w/'placeborecord2130_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/Medicine/PlaceboClinicalRecord.lean').read_bytes()).hexdigest(),comparison='Complete original five-field clinical record:8 fields,28 ordered distinct pairs, objective requirements and original outcome flags.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
