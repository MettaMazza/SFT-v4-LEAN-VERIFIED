from pathlib import Path
import os,re,shutil,subprocess
r=Path('work/turn1064_recovery').resolve();b=r/'.lake/build/applications/discovery';s=b/'source';t=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin';env=dict(os.environ,LEAN_PATH=str(s))
name='USDECheck1640';dst=s/(name+'.lean');shutil.copyfile('work/'+name+'.lean',dst);c=b/(name+'.c');o=c.with_suffix('.o');subprocess.run([str(t/'lean'),'-R',str(s),'-j1','-M8192','-c',str(c),str(dst)],env=env,check=True);subprocess.run([str(t/'leanc'),'-O3','-c',str(c),'-o',str(o)],check=True)
mods=[];seen=set()
def visit(n):
 if n in seen:return
 seen.add(n)
 for dep in re.findall(r'^import\s+(SFT\.[A-Za-z0-9_.]+)',(r/(n.replace('.','/')+'.lean')).read_text(),re.M):visit(dep)
 mods.append(n)
visit('SFT.Applications.Discovery.USDECLI')
subprocess.run([str(t/'leanc'),'-O3','-o',str(b/'usde_check1640')]+[str(b/(n.replace('.','_')+'.o'))for n in mods]+[str(o)],check=True)
with Path('work/usde_check1640.log').open('w')as f:subprocess.run(['/usr/bin/time','-l',str(b/'usde_check1640')],stdout=f,check=True,env=dict(os.environ,SFT_PARTICLE_DATA=str(r/'reference/applications/particle-v0.26.2/src/particle/data')))
