from pathlib import Path
import subprocess,time,json,hashlib,sys
w=Path('work');r=w/'turn1064_recovery'
def ready(name,module):
 p=w/name
 if not p.exists():return False
 a=json.loads(p.read_text());return a['status']=='PASS'and a['sha256']==hashlib.sha256((r/module).read_bytes()).hexdigest()
while not ready('PolymerMaterialsHandoffEvidence2087_audit.json','SFT/Chemistry/PolymerMaterialsHandoffEvidence.lean'):time.sleep(5)
subprocess.run([sys.executable,'work/build_polymer2087_bindings.py'],check=True)
# Build the two disjoint runners concurrently under the existing shared resource gate.
jobs=[]
for kind in ['entry','custody']:
 f=(w/f'polymer2087_{kind}_native.log').open('w')
 jobs.append((kind,subprocess.Popen([sys.executable,f'work/build_polymer2087_{kind}_native.py'],stdout=f,stderr=subprocess.STDOUT),f))
for kind,p,f in jobs:
 assert p.wait()==0,kind;f.close()
while not (w/'polymer2087_analysis_native_build.json').exists():time.sleep(5)
for kind,out in [('entry','program'),('analysis','analysis'),('custody','custody')]:
 args=[json.load(open(w/'polymer2087_program_manifest.json'))['manifest_hash']]if kind=='entry'else[]
 with(w/f'polymer2087_{out}_output.json').open('w')as f:
  subprocess.run([sys.executable,f'work/build_polymer2087_{kind}_native.py','--execute',*args],stdout=f,check=True)
subprocess.run([sys.executable,'work/check_polymer2087_outputs.py'],check=True)
print('All entry checks PASS; ready for registration',flush=True)
