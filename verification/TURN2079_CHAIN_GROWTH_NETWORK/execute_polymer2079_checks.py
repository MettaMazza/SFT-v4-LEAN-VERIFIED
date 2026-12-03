from pathlib import Path
import json,subprocess,sys
w=Path('work');jobs=[]
for kind,out in [('entry','program'),('analysis','analysis'),('custody','custody')]:
 args=[json.load(open(w/'polymer2079_program_manifest.json'))['manifest_hash']]if kind=='entry'else[]
 f=(w/f'polymer2079_{out}_output.json').open('w');log=(w/f'polymer2079_{out}_execute.log').open('w')
 p=subprocess.Popen([sys.executable,f'work/build_polymer2079_{kind}_native.py','--execute',*args],stdout=f,stderr=log)
 jobs.append((kind,p,f,log))
for kind,p,f,log in jobs:assert p.wait()==0,kind;f.close();log.close()
subprocess.run([sys.executable,'work/check_polymer2079_outputs.py'],check=True)
print('PASS all current native comparisons',flush=True)
