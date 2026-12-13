from pathlib import Path
import subprocess,time,json
w=Path('work');required=['smithium2113_science_report.json','smithium2113_program_report.json','smithium2113_native_independent_report.json','SmithiumDecayLedger2113_audit.json','SmithiumDecayEntryGrammar2113_audit.json','SmithiumDecayEntryEvidence2113_audit.json']
while not all((w/p).exists() for p in required):time.sleep(3)
for p in required:assert json.load(open(w/p))['status']=='PASS',p
subprocess.run(['python3','work/register_smithium2113.py'],check=True)
subprocess.run(['python3','work/checkpoint_smithium2113.py'],check=True)
