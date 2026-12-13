"""Build the original discovery_max application in Lean; never run V2/V3 programs."""
from pathlib import Path
import os,re,subprocess,shutil
root=Path(__file__).resolve().parents[1]
build=root/'.lake/build/applications/discovery'
stage=build/'source'
toolchain=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin'
env=dict(os.environ,LEAN_PATH=str(stage))
modules=[];seen=set()
def visit(name):
 if name in seen:return
 seen.add(name)
 source=root/(name.replace('.','/')+'.lean')
 for dep in re.findall(r'^import\s+(SFT\.[A-Za-z0-9_.]+)',source.read_text(),re.M):visit(dep)
 modules.append(name)
visit('SFT.Applications.Discovery.MaxMain')
objects=[]
for name in modules:
 relative=name.replace('.','/')+'.lean'
 source=root/relative;dest=stage/relative;dest.parent.mkdir(parents=True,exist_ok=True)
 shutil.copyfile(source,dest)
 c=build/(name.replace('.','_')+'.c');obj=c.with_suffix('.o')
 subprocess.run([str(toolchain/'lean'),'-R',str(stage),'-j1','-M8192','-o',str(dest.with_suffix('.olean')),'-c',str(c),str(dest)],env=env,check=True)
 subprocess.run([str(toolchain/'leanc'),'-O3','-c',str(c),'-o',str(obj)],check=True)
 objects.append(str(obj))
 print('BUILT',name,flush=True)
subprocess.run([str(toolchain/'leanc'),'-O3','-o',str(build/'discovery_max')]+objects,check=True)
print('BUILT',build/'discovery_max',flush=True)
