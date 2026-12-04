from pathlib import Path
import json,subprocess,hashlib
w=Path('work');r=json.load(open(w/'beatprotocol2144_entry_program_native_build.json'))
caseOut=w/'beatprotocol2144_ledger_cases_output.json'
with caseOut.open('w')as f,(w/'beatprotocol2144_ledger_cases_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'ledger-cases'],stdout=f,stderr=log,check=True)
a=json.loads(caseOut.read_text());assert a==json.load(open(w/'beatprotocol2144_ledger_cases.json'))
(w/'beatprotocol2144_ledger_cases_report.json').write_text(json.dumps(dict(status='PASS',cases=len(a),source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/EngineeringTranslation/PositiveProtocolLedger.lean').read_bytes()).hexdigest(),comparison='Original exact_ledger: positive fractions, above-One fractions, singleton/three-carrier sums, empty, zero, negative, integer, Boolean and nonfraction guards.'),indent=2)+'\n');print('PASS',len(a),'exact ledger cases')
