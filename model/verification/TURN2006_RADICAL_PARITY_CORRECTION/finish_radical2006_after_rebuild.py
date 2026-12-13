from pathlib import Path
import subprocess,time
w=Path('work')
while True:
 ps=subprocess.check_output(['ps','-axo','command='],text=True)
 if not any('Python' in l and l.rstrip().endswith('work/rebuild_radical2006.py') for l in ps.splitlines()):break
 time.sleep(5)
assert (w/'radical2006_independent_report.json').exists(),'Corrected native programme incomplete; inspect rebuild log'
# Reuse the freshly built objects for the affected imported evidence modules.
p=Path('work/build_radical2004_validation_native.py');t=p.read_text();needle="'radical2004_analysis_native_build.json']:"
if needle in t:t=t.replace(needle,"'radical2004_analysis_native_build.json', 'radical2006_program_native_build.json']:");p.write_text(t)
subprocess.run(['python3','work/build_radical2004_validation_native.py','--link-only'],check=True)
subprocess.run(['python3','work/check_radical2004_validation.py'],check=True)
subprocess.run(['python3','work/finish_radical2006_compiled.py'],check=True)
