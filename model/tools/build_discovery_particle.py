from pathlib import Path
import os,re,shutil,subprocess,sys
r=Path(__file__).resolve().parents[1];b=r/'.lake/build/applications/discovery';s=b/'source';t=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin';env=dict(os.environ,LEAN_PATH=str(s))
if '--fixture-only'not in sys.argv:
 m='SFT/Applications/Discovery/ParticleData';dst=s/(m+'.lean');shutil.copyfile(r/(m+'.lean'),dst);c=b/(m.replace('/','_')+'.c');o=c.with_suffix('.o');subprocess.run([str(t/'lean'),'-R',str(s),'-j1','-M8192','-o',str(dst.with_suffix('.olean')),'-c',str(c),str(dst)],env=env,check=True);subprocess.run([str(t/'leanc'),'-O3','-c',str(c),'-o',str(o)],check=True)
name='ParticleCheck1639';dst=s/(name+'.lean');shutil.copyfile(r/'verification/APPLICATION_DISCOVERY1639'/(name+'.lean'),dst);c=b/(name+'.c');o=c.with_suffix('.o');subprocess.run([str(t/'lean'),'-R',str(s),'-j1','-M8192','-c',str(c),str(dst)],env=env,check=True);subprocess.run([str(t/'leanc'),'-O3','-c',str(c),'-o',str(o)],check=True)
mods=[];seen=set()
def visit(n):
 if n in seen:return
 seen.add(n)
 for dep in re.findall(r'^import\s+(SFT\.[A-Za-z0-9_.]+)',(r/(n.replace('.','/')+'.lean')).read_text(),re.M):visit(dep)
 mods.append(n)
visit('SFT.Applications.Discovery.ParticleData');visit('SFT.Applications.Discovery.FloatText')
subprocess.run([str(t/'leanc'),'-O3','-o',str(b/'particle_check1639')]+[str(b/(n.replace('.','_')+'.o'))for n in mods]+[str(o)],check=True)
(b/'work').mkdir(exist_ok=True)
with (b/'particle_check1639.log').open('w')as f:subprocess.run(['/usr/bin/time','-l',str(b/'particle_check1639')],stdout=f,check=True,cwd=b,env=dict(os.environ,SFT_PARTICLE_DATA=str(r/"reference/applications/particle-v0.26.2/src/particle/data")))
