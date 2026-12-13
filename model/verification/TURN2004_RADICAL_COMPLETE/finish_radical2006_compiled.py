from pathlib import Path
import subprocess,time,json,shutil,hashlib,datetime
w=Path('work');r=w/'turn1064_recovery'
while not (w/'radical2006_independent_report.json').exists():
 processes=subprocess.check_output(['ps','-axo','command='],text=True)
 assert any('Python' in l and l.rstrip().endswith('work/check_radical2006_program.py') for l in processes.splitlines()),'Compiled comparison terminal; inspect retained outputs'
 time.sleep(5)
reports=['radical2004_full_audit_report.json','radical2006_program_report.json','radical2006_independent_report.json','radical2004_analysis_report.json','radical2004_validation_report.json','radical2004_source_assembly_report.json']
for n in reports:assert json.loads((w/n).read_text())['status']=='PASS',n
d=r/'verification/TURN2004_RADICAL_COMPLETE';d.mkdir(exist_ok=True)
files=reports+['radical2004_source_pin.json','RadicalFullAudit2004.lean','radical2004_full_audit.log','radical2006_program_execution.log','radical2004_original_program.json','radical2004_analysis_expected.json','radical2004_analysis_execution.log','radical2004_validation_expected.json','radical2004_validation_output.json','radical2004_validation_execution.log','check_radical2006_program.py','finalize_radical2004_program.py','prepare_radical2004_analysis.py','RadicalNetworkAnalysis2004.lean','build_radical2004_native.py','check_radical2004_analysis.py','prepare_radical2004_validation.py','RadicalNetworkValidation2004.lean','build_radical2004_validation_native.py','check_radical2004_validation.py','register_radical2006_compiled.py','radical2004_paper_section.txt','pin_radical2004.py','check_radical2004_source_assembly.py','audit_radical2004_full.py']
for n in files:shutil.copyfile(w/n,d/n)
subprocess.run(['python3','work/register_radical2006_compiled.py'],check=True)
print('Radical registered; push completion checkpoint next',flush=True)
