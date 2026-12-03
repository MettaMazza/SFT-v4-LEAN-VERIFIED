from pathlib import Path
import subprocess,time,json
w=Path('work')
while True:
 p=subprocess.run(['ps','-p','95742','-o','command='],capture_output=True,text=True)
 if p.returncode or 'pip install --no-cache-dir --target /Volumes/One Touch/SFT native runtime/raman2025_python' not in p.stdout:break
 time.sleep(3)
with (w/'raman2025_original.log').open('w') as f:
 result=subprocess.run(['python3','work/prepare_raman2025_original.py'],stdout=f,stderr=subprocess.STDOUT)
(w/'raman2025_original_controller_result.json').write_text(json.dumps(dict(returncode=result.returncode),indent=2)+'\n')
raise SystemExit(result.returncode)
