"""Build native source callbacks using retained prerequisites; no original program executes."""
from pathlib import Path
import os,subprocess,shutil,sys
r=Path(__file__).resolve().parents[1];b=r/'.lake/build/applications/discovery';s=b/'source';t=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin';env=dict(os.environ,LEAN_PATH=str(s))
if '--fixture-only' not in sys.argv:
 m='SFT/Applications/Discovery/PhysicsRegistry';dst=s/(m+'.lean');shutil.copyfile(r/(m+'.lean'),dst);c=b/(m.replace('/','_')+'.c');o=c.with_suffix('.o');subprocess.run([str(t/'lean'),'-R',str(s),'-j1','-M8192','-o',str(dst.with_suffix('.olean')),'-c',str(c),str(dst)],env=env,check=True);subprocess.run([str(t/'leanc'),'-O3','-c',str(c),'-o',str(o)],check=True)
name='PhysicsRegistryCheck1629';shutil.copyfile(r/'verification/APPLICATION_DISCOVERY1629'/(name+'.lean'),s/(name+'.lean'));c=b/(name+'.c');o=c.with_suffix('.o');subprocess.run([str(t/'lean'),'-R',str(s),'-j1','-M8192','-c',str(c),str(s/(name+'.lean'))],env=env,check=True);subprocess.run([str(t/'leanc'),'-O3','-c',str(c),'-o',str(o)],check=True)
objects=[str(b/(m.replace('/','_')+'.o'))for m in ['SFT/Host/Text','SFT/Host/SHA256']+['SFT/Applications/Discovery/'+n for n in ['Core','Explorer','Carry','Source','Display','Reports','PythonRandom','FoundationCallbacks','CorpusRunner','FoundationRegistry','PhysicsRootCallbacks','GravityCallbacks','ElectromagnetismCallbacks','ChargeCallbacks','ParticleCallbacks','SelfModelCallbacks','RelationsCallbacks','CosmologySectorCallbacks','AssemblyCallbacks','UnfoldingCallbacks','ProtocolCallbacks','StructureCallbacks','LifeAstroCallbacks','CosmoOpticsCallbacks','QuantumFieldCallbacks','NuclearCallbacks','ChemistryCallbacks','AtomicCallbacks','MaterialCallbacks','ThermalCallbacks','FrontierCallbacks','PeriodChargeCallbacks','NetworkCallbacks','AnchorCallbacks','Magnitude','HierarchyCallbacks','PhysicsRegistry']]]
subprocess.run([str(t/'leanc'),'-O3','-o',str(b/'physics_registry_check')]+objects+[str(o)],check=True)
(b/'work').mkdir(exist_ok=True)
with (b/'physics_registry_check1629.log').open('w')as f:subprocess.run(['/usr/bin/time','-l',str(b/'physics_registry_check')],stdout=f,check=True,cwd=b)
