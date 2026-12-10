import os,sys,re,json,hashlib,subprocess as sp,urllib.request,plistlib,time
from pathlib import Path as P
d=P(__file__).resolve().parent;h=d.parent;os.chdir(h.parent);sys.path.insert(0,str(h));import slot
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
lib=d/'lib';old=h/'closure-run/lib';sources={};objects={}
def visit(p):
 if str(p) in sources:return
 sources[str(p)]=sha(p)
 for n in re.findall(r'(?m)^import (SFT[.\w]+)',p.read_text()):visit(P(n.replace('.','/')+'.lean'))
a=P('SFT/Physics/GrandLockCertificateAssembly.lean');b=a.with_name('GrandLockCertificate.lean');visit(a)
for f in sources:
 p=P(f)
 if p in [a,b]:continue
 o=p.with_suffix('.olean');dest=lib/o;dest.parent.mkdir(parents=True,exist_ok=True)
 if not dest.exists():dest.symlink_to((old/o).resolve(strict=True))
 objects[str(o)]=sha(dest)
receipt=d/'verified.json'
if receipt.exists():
 r=json.loads(receipt.read_bytes());assert r['sources']==sources and r['imports']==objects and all(sha(d/f)==v for f,v in r['outputs'].items());print('Matching successful assembly receipt retained');sys.exit()
service='gui/'+str(os.getuid());label='local.echo.primary-active';plist=P.home()/'Library/LaunchAgents'/(label+'.plist')
restore=False
try:
 if not slot.safe(slot.sample(),1):
  slots=json.load(urllib.request.urlopen('http://127.0.0.1:8080/slots',timeout=2));assert len(slots)==4 and all(x['is_processing'] is False for x in slots)
  pid=re.search(r'pid = (\d+)',sp.check_output(['launchctl','print',service+'/'+label],text=True))[1]
  assert ' '.join(plistlib.loads(plist.read_bytes())['ProgramArguments'])==sp.check_output(['ps','-p',pid,'-o','args='],text=True).strip()
  sp.run(['launchctl','bootout',service+'/'+label],check=True);restore=True
  print('Temporarily unloaded idle service',pid,flush=True)
  for _ in range(90):
   if slot.safe(slot.sample(),1):break
   time.sleep(1)
 assert slot.safe(slot.sample(),1)
 outputs={}
 for p in [b,a]:
  obj=lib/p.with_suffix('.olean');log=d/(p.stem+'.log');assert not obj.is_symlink()
  with log.open('wb') as f:code=slot.main(['-o',obj,p],env=dict(os.environ,LEAN_PATH=str(lib)),stdout=f,stderr=sp.STDOUT)
  print(log.read_text()[:500],flush=True)
  assert code==0 and 'depends on axioms:' not in log.read_text()
  for path in [obj,log]:outputs[str(path.relative_to(d))]=sha(path)
 assert "'SFT.Physics.GrandLockCertificateAssembly.assemble' does not depend on any axioms" in log.read_text().splitlines()
 receipt.write_text(json.dumps(dict(sources=sources,imports=objects,outputs=outputs,prior_certificate=sha(old/b.with_suffix('.olean')),exit=0),indent=2))
finally:
 if restore:sp.run(['launchctl','bootstrap',service,plist],check=True);print('Restored launch service',flush=True)
