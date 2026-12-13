from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'VacuumDivisorPredictionEntryEvidence2155_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_vacuumdivisor2155_native.py'],check=True)
subprocess.run(['python3','work/run_vacuumdivisor2155_program.py'],check=True)
r=json.load(open(w/'vacuumdivisor2155_entry_program_native_build.json'));out=w/'vacuumdivisor2155_science_output.json'
with out.open('w')as f, (w/'vacuumdivisor2155_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'vacuumdivisor2155_ledger.json'));assert a==b
(w/'vacuumdivisor2155_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/CrossBranchSynthesis/VacuumDivisorPrediction.lean').read_bytes()).hexdigest(),comparison='Complete original seven original prime/period/predecessor/divides records and prime/vacuum divisor prediction.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
