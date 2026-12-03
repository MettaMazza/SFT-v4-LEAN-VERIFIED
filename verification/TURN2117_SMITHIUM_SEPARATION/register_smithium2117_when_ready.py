from pathlib import Path
import subprocess,time,json
w=Path('work');required=['smithium2117_science_report.json','smithium2117_program_report.json','smithium2117_native_independent_report.json','SmithiumSeparation2117_audit.json','SmithiumSeparationEntryGrammar2117_audit.json','SmithiumSeparationEntryEvidence2117_audit.json']
while not all((w/p).exists() for p in required):time.sleep(3)
for p in required:assert json.load(open(w/p))['status']=='PASS',p
subprocess.run(['python3','work/register_smithium2117.py'],check=True)
subprocess.run(['python3','work/checkpoint_smithium2117.py'],check=True)
