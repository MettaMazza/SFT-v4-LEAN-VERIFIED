from pathlib import Path
import subprocess,time,json,hashlib
w=Path('work');r=w/'turn1064_recovery'
while True:
 command=subprocess.run(['ps','-p','32575','-o','command='],capture_output=True,text=True).stdout
 if 'prepare_terminalassembly2161_program.py' not in command:break
 time.sleep(3)
a=json.loads((w/'RootTracedTerminalAssembly2161_audit.json').read_text());assert a['status']=='PASS' and a['axiom_dependencies']==[]
assert hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
assert len(json.loads((w/'terminalassembly2161_program_manifest.json').read_text())['artifacts'])==27
for script in ['prepare_terminalassembly2161_entry.py','build_terminalassembly2161_entry.py','run_terminalassembly2161_checks.py']:
 subprocess.run(['python3',str(w/script)],check=True)
