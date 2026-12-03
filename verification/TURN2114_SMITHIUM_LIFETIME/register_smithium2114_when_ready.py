from pathlib import Path
import subprocess,time,json
w=Path('work');required=['smithium2114_science_report.json','smithium2114_program_report.json','smithium2114_native_independent_report.json','SmithiumLifetimeBoundary2114_audit.json','SmithiumLifetimeEntryGrammar2114_audit.json','SmithiumLifetimeEntryEvidence2114_audit.json']
while not all((w/p).exists() for p in required):time.sleep(3)
for p in required:assert json.load(open(w/p))['status']=='PASS',p
subprocess.run(['python3','work/register_smithium2114.py'],check=True)
subprocess.run(['python3','work/checkpoint_smithium2114.py'],check=True)
