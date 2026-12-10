import os,sys,json,re,hashlib,collections,fcntl
from pathlib import Path as P
d=P(__file__).resolve().parent;h=d.parent;root=h.parent;os.chdir(root);sys.path.insert(0,str(h))
import slot
lock=open(d/'lock','a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_bytes())
groups=collections.defaultdict(list)
for r in read(h/'closure-evidence/evidence.json')['queries']:groups[P(r['source'])].append(r['name'])
lib=d/'lib';lib.mkdir(exist_ok=True)
env=dict(os.environ,LEAN_PATH=str(lib))
cache=read(h/'cache-inspection.json')['rows']
done={};errors=[]
def run(tag,args,spec,names=[]):
 receipt=d/(tag+'.json');log=d/(tag+'.log')
 if receipt.exists():
  old=read(receipt)
  if old['inputs']==spec and old['log']==sha(log) and all(sha(P(k))==v for k,v in old['objects'].items()):return sha(receipt)
 if log.exists():log.rename(d/(tag+'.previous'+str(log.stat().st_mtime_ns)))
 print('Checking',tag,flush=True)
 with log.open('wb') as f:code=slot.main(args,cwd=root,env=env,stdout=f,stderr=-2)
 if code==75:raise SystemExit('guard stop')
 lines=log.read_text().splitlines()
 if code or any("'"+n+"' does not depend on any axioms" not in lines for n in names):raise ValueError(tag+' '+str(code))
 objects={str(args[1]):sha(P(args[1]))} if args[0]=='-o' else {}
 receipt.write_text(json.dumps(dict(inputs=spec,exit=code,log=sha(log),objects=objects,names=names),indent=2))
 return sha(receipt)
def deps(p):
 if p.name=='GrandAudit.lean':return {n:module(n) for n in ['SFT.Physics.GrandLockCertificate','SFT.Physics.GrandLockProbe']}
 return {n:module(n) for n in re.findall(r'(?m)^\s*(?:public\s+)?import\s+(?:all\s+)?(SFT\.[\w.]+)',p.read_text())}
def module(n):
 if n in done:
  if done[n] is None:raise ValueError('dependency '+n)
  return done[n]
 done[n]=None
 p=P(n.replace('.','/')+'.lean');obj=p.with_suffix('.olean');out=lib/obj;out.parent.mkdir(parents=True,exist_ok=True)
 spec=dict(source=sha(p),deps=deps(p));c=cache.get(n,{})
 old=slot.CACHE/obj;lake=root/'.lake/build/lib/lean'/obj
 reuse=None
 if c.get('source')==spec['source'] and not c['issues'] and old.exists() and sha(old)==c['object_sha256_at_inspection']:reuse=old
 elif p not in groups and lake.exists() and not (d/(n+'.json')).exists() and not ('Historical' in n or 'Restored' in n) :reuse=lake
 if n in ('SFT.Physics.GrandLockCertificate','SFT.Physics.GrandLockCertificateAssembly'):
  fixed=h/'assembly';proof=read(fixed/'verified.json')
  if any(sha(P(f))!=v for f,v in proof['sources'].items()):raise ValueError('Assembly source changed. Check the affected dependency before reuse.')
  reuse=fixed/'lib'/obj
  if sha(reuse)!=proof['outputs'][str(reuse.relative_to(fixed))]:raise ValueError('Assembly object changed')
 if reuse:
  reuse=reuse.resolve()
  if out.is_symlink() and out.resolve()!=reuse:out.unlink()
  if out.exists() and not out.is_symlink() and not (d/(n+".json")).exists():out.rename(out.with_suffix(".interrupted"))
  if not out.exists():out.symlink_to(reuse)
  assert out.resolve()==reuse,(out,reuse,out.resolve())
  spec.update(imported=str(reuse),object=sha(out))
  done[n]=hashlib.sha256(json.dumps(spec).encode()).hexdigest()
  imports[n]=spec
 else:
  if out.is_symlink():out.unlink()
  done[n]=run(n,['-o',out,p],spec)
 return done[n]
imports={}
for p,names in groups.items():
 tag='audit-'+p.stem
 try:
  if p.parts[0]=='SFT':
   n='.'.join(p.with_suffix('').parts);keys={n:module(n)};body='import '+n+'\n'
  else:
   keys=deps(p);body='\n'.join(l for l in p.read_text().splitlines() if not l.startswith('#print axioms '))+'\n'
  if p.name=='GrandAudit.lean':
   body=''.join('import '+n+'\n' for n in keys)+'set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000\nnamespace SFT.Physics.GrandReview'+body.split('namespace SFT.Physics.GrandReview')[1]
  src=d/(tag+'.lean');src.write_text(body+'\n'+''.join('#print axioms '+n+'\n' for n in names))
  run(tag,[src],dict(source=sha(p),driver=sha(src),deps=keys),names)
 except ValueError as e:print('FAILED',p,e,flush=True);errors.append(str(e))
 finally:(d/'imports.json').write_text(json.dumps(imports))
print('Failures',errors,flush=True)
sys.exit(bool(errors))
