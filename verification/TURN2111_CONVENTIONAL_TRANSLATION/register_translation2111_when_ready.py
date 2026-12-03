from pathlib import Path
import subprocess,time,json
w=Path('work');required=['translation2111_science_report.json','translation2111_program_report.json','translation2111_native_independent_report.json','ConventionalTranslation2111_audit.json','ConventionalTranslationGrammar2111_audit.json','ConventionalTranslationEvidence2111_audit.json']
while not all((w/p).exists() for p in required):time.sleep(3)
for p in required:assert json.load(open(w/p))['status']=='PASS',p
subprocess.run(['python3','work/register_translation2111.py'],check=True)
subprocess.run(['python3','work/checkpoint_translation2111.py'],check=True)
