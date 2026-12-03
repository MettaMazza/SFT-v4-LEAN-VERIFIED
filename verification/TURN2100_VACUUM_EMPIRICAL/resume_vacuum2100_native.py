from pathlib import Path
import json,hashlib,time,subprocess,sys
w=Path('work');r=w/'turn1064_recovery'
for kind in ['Direct','Validation']:
 p=w/f'vacuum2100_{kind.lower()}_streaming_native_build.json';h=hashlib.sha256((r/f'Vacuum{kind}StreamingProgram2100.lean').read_bytes()).hexdigest()
 while not p.exists()or json.load(open(p)).get('runner_sha256')!=h:time.sleep(3)
subprocess.run([sys.executable,'work/finish_vacuum2100_native.py'],check=True)
