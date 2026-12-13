from pathlib import Path
import subprocess,time,json
w=Path('work');required=['smithium2115_science_report.json','smithium2115_program_report.json','smithium2115_native_independent_report.json','SmithiumIonLadder2115_audit.json','SmithiumIonEntryGrammar2115_audit.json','SmithiumIonEntryEvidence2115_audit.json']
while not all((w/p).exists() for p in required):time.sleep(3)
for p in required:assert json.load(open(w/p))['status']=='PASS',p
subprocess.run(['python3','work/register_smithium2115.py'],check=True)
subprocess.run(['python3','work/checkpoint_smithium2115.py'],check=True)
