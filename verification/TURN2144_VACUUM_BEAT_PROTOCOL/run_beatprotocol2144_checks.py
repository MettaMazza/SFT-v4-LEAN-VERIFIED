from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'VacuumBeatProtocolEntryEvidence2144_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_beatprotocol2144_native.py'],check=True)
subprocess.run(['python3','work/run_beatprotocol2144_program.py'],check=True)
r=json.load(open(w/'beatprotocol2144_entry_program_native_build.json'));out=w/'beatprotocol2144_science_output.json'
with out.open('w')as f, (w/'beatprotocol2144_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'beatprotocol2144_ledger.json'));assert a==b
(w/'beatprotocol2144_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/EngineeringTranslation/VacuumBeatProtocol.lean').read_bytes()).hexdigest(),comparison='Complete original five-field period-two beatprotocol: states, images, partition, balance and One membership.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)

caseOut=w/'beatprotocol2144_ledger_cases_output.json'
with caseOut.open('w')as f,(w/'beatprotocol2144_ledger_cases_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'ledger-cases'],stdout=f,stderr=log,check=True)
a=json.loads(caseOut.read_text());assert a==json.load(open(w/'beatprotocol2144_ledger_cases.json'))
(w/'beatprotocol2144_ledger_cases_report.json').write_text(json.dumps(dict(status='PASS',cases=len(a),source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/EngineeringTranslation/PositiveProtocolLedger.lean').read_bytes()).hexdigest(),comparison='Original exact_ledger: positive fractions, above-One fractions, singleton/three-carrier sums, empty, zero, negative, integer, Boolean and nonfraction guards.'),indent=2)+'\n');print('PASS',len(a),'exact ledger cases')
