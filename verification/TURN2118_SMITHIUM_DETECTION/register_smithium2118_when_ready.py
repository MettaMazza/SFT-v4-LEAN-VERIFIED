from pathlib import Path
import subprocess,time,json
w=Path('work');required=['smithium2118_science_report.json','smithium2118_program_report.json','smithium2118_native_independent_report.json','SmithiumJointDetection2118_audit.json','SmithiumJointDetectionEntryGrammar2118_audit.json','SmithiumJointDetectionEntryEvidence2118_audit.json']
while not all((w/p).exists() for p in required):time.sleep(3)
for p in required:assert json.load(open(w/p))['status']=='PASS',p
subprocess.run(['python3','work/register_smithium2118.py'],check=True)
subprocess.run(['python3','work/checkpoint_smithium2118.py'],check=True)
