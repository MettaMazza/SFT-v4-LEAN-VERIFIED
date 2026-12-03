from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');r=w/'turn1064_recovery';old_pid=51893
# Wait only for the identified existing builder/executor, preserving its work.
while True:
 p=subprocess.run(['ps','-p',str(old_pid),'-o','command='],capture_output=True,text=True)
 if p.returncode!=0 or 'build_property2072_native.py' not in p.stdout:break
 time.sleep(2)
# The parent shell executes the source-bound native runner after the builder.
while not (w/'property2072_cases_output.json').exists() or not (w/'property2072_cases_run.log').exists():time.sleep(2)
while True:
 try:
  actual=json.loads((w/'property2072_cases_output.json').read_text());break
 except json.JSONDecodeError:
  running=subprocess.check_output(['ps','-axo','command'],text=True)
  if '/Volumes/One Touch/SFT native runtime/PropertyProgram2072' not in running:raise
  time.sleep(2)
expected=json.loads((w/'property2072_cases_expected.json').read_text());assert actual==expected
print('Original compiled traversal matches all1111source vectors; retained output',flush=True)
source=r/'SFT/Chemistry/SymbolicPropertyConnectivity.lean';(w/'SymbolicPropertyConnectivity2072_before_explicit_fix.lean').write_bytes(source.read_bytes())
fix=w/'SymbolicPropertyConnectivity2072_explicit_fix.lean';log=(w/'property2072_connectivity_fix_audit5.log').read_text();assert '"exit": 0'in log and log.count('does not depend on any axioms')==19 and 'depends on axioms:'not in log
source.write_bytes(fix.read_bytes())
subprocess.run(['python3','work/build_property2072_connectivity.py'],check=True)
# Runner source is unchanged; reuse its already-generated C and every hash-bound object.
subprocess.run(['python3','work/build_property2072_native.py','--link-only'],check=True)
with (w/'property2072_cases_output.json').open('w')as f,(w/'property2072_cases_final_run.log').open('w')as e:subprocess.run(['python3','work/build_property2072_native.py','--execute'],stdout=f,stderr=e,check=True)
assert json.loads((w/'property2072_cases_output.json').read_text())==expected
(w/'property2072_cases_report.json').write_text(json.dumps(dict(status='PASS',cases=1111,exact_original_output=True,source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),explicit_well_founded_equations=True),indent=2)+'\n')
print('PASS final source-bound1111native property vectors, empty-axiom explicit recursion',flush=True)
