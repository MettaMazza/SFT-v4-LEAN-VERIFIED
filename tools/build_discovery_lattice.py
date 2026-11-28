"""Build native source callbacks using retained prerequisites; no original program executes."""
from pathlib import Path
import os,subprocess,shutil,sys
r=Path(__file__).resolve().parents[1];b=r/'.lake/build/applications/discovery';s=b/'source';t=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin';env=dict(os.environ,LEAN_PATH=str(s))
if '--fixture-only' not in sys.argv:
 for module in ['LatticePrograms']:
  m='SFT/Applications/Discovery/'+module;dst=s/(m+'.lean');shutil.copyfile(r/(m+'.lean'),dst);c=b/(m.replace('/','_')+'.c');o=c.with_suffix('.o');subprocess.run([str(t/'lean'),'-R',str(s),'-j1','-M8192','-o',str(dst.with_suffix('.olean')),'-c',str(c),str(dst)],env=env,check=True);subprocess.run([str(t/'leanc'),'-O3','-c',str(c),'-o',str(o)],check=True)
name='LatticeCheck1635';shutil.copyfile(r/'verification/APPLICATION_DISCOVERY1635'/(name+'.lean'),s/(name+'.lean'));c=b/(name+'.c');o=c.with_suffix('.o');subprocess.run([str(t/'lean'),'-R',str(s),'-j1','-M8192','-c',str(c),str(s/(name+'.lean'))],env=env,check=True);subprocess.run([str(t/'leanc'),'-O3','-c',str(c),'-o',str(o)],check=True)
objects=[str(b/(m.replace('/','_')+'.o'))for m in ['SFT/Host/Text','SFT/Host/SHA256']+['SFT/Applications/Discovery/'+n for n in ['Core','Explorer','Carry','Source','Display','Reports','PythonRandom','FoundationCallbacks','GravityCallbacks','ElectromagnetismCallbacks','ChargeCallbacks','ParticleCallbacks','SelfModelCallbacks','PhysicsRootCallbacks','RelationsCallbacks','CosmologySectorCallbacks','CorpusRunner','AssemblyCallbacks','UnfoldingCallbacks','ProtocolCallbacks','StructureCallbacks','PeriodChargeCallbacks','NetworkCallbacks','AnchorCallbacks','Magnitude','HierarchyCallbacks','MassCallbacks','LeptonCallbacks','QuarkCallbacks','CompositeCallbacks','PhysicalPrograms','LatticePrograms']]]
subprocess.run([str(t/'leanc'),'-O3','-o',str(b/'lattice_check')]+objects+[str(o)],check=True)
(b/'work').mkdir(exist_ok=True)
with (b/'lattice_check1635.log').open('w')as f:subprocess.run(['/usr/bin/time','-l',str(b/'lattice_check')],stdout=f,check=True,cwd=b)
