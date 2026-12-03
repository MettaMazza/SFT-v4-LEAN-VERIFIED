from pathlib import Path
import subprocess,json,time,sys
w=Path('work')
required=[w/f'infraredline2030_{s}_report.json' for s in ['analysis','empirical','experiment']]
while not all(p.exists()for p in required):
 ps=subprocess.run(['ps','-p','2209','-o','command='],text=True,capture_output=True)
 if ps.returncode or 'check_infraredline2030_full.py' not in ps.stdout:
  if all(p.exists()for p in required):break
  raise RuntimeError('Full comparison is terminal without all PASS reports; inspect its exact output, do not restart it automatically')
 time.sleep(10)
for p in required:assert json.loads(p.read_text())['status']=='PASS',p
subprocess.run([sys.executable,'work/register_infraredline2030.py'],check=True)
subprocess.run([sys.executable,'work/finish_infraredline2030_checkpoint.py'],check=True)
print('Infrared registered and checkpoint frozen; publish checkpoint2030 with parent2d50a26630f190cc3a07d8b047cf5cc1a53817df, then recorded nextdependency',flush=True)
