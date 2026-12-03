from pathlib import Path
import subprocess,time,json
w=Path('work');required=['smithium2112_science_report.json','smithium2112_program_report.json','smithium2112_native_independent_report.json','SmithiumSynthesisConservation2112_audit.json','SmithiumSynthesisEntryGrammar2112_audit.json','SmithiumSynthesisEntryEvidence2112_audit.json']
while not all((w/p).exists() for p in required):time.sleep(3)
for p in required:assert json.load(open(w/p))['status']=='PASS',p
subprocess.run(['python3','work/register_smithium2112.py'],check=True)
subprocess.run(['python3','work/checkpoint_smithium2112.py'],check=True)
