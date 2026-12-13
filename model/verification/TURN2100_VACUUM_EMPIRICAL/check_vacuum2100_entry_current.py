from pathlib import Path
import subprocess,json,sys
w=Path('work');h=json.load(open(w/'vacuum2100_program_manifest.json'))['manifest_hash']
with(w/'vacuum2100_program_output.json').open('w')as f:subprocess.run([sys.executable,'work/build_vacuum2100_entry_native.py','--execute',h],stdout=f,check=True)
subprocess.run([sys.executable,'work/check_vacuum2100_outputs.py'],check=True)
