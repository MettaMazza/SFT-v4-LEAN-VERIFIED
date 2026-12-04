from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'PreferentialFlowEntryEvidence2138_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_flow2138_native.py'],check=True)
subprocess.run(['python3','work/run_flow2138_program.py'],check=True)
r=json.load(open(w/'flow2138_entry_program_native_build.json'));out=w/'flow2138_science_output.json'
with out.open('w')as f, (w/'flow2138_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'flow2138_science_expected.json'));assert a==b
(w/'flow2138_science_report.json').write_text(json.dumps(dict(status='PASS',cases=10,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/SocialCollectiveSystems/PreferentialFlow.lean').read_bytes()).hexdigest(),comparison='All original complementary-share rows and conservation/order flags at depths1,2,7,16,32; original empty negative/zero outputs, boolean aliases and default7.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
