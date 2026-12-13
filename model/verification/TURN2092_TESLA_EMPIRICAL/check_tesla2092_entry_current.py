from pathlib import Path
import subprocess,json,sys
w=Path('work');h=json.load(open(w/'tesla2092_program_manifest.json'))['manifest_hash']
with(w/'tesla2092_program_output.json').open('w')as f:subprocess.run([sys.executable,'work/build_tesla2092_entry_native.py','--execute',h],stdout=f,check=True)
subprocess.run([sys.executable,'work/check_tesla2092_outputs.py'],check=True)
