"""Recover only failed or newly introduced modules with completed dependencies.
Run during the old controller drain, before restarting the graph controller.
Each key uses the same source, ordered dependency and toolchain inputs as project-build.py.
"""
import fcntl,os,subprocess as sp,re,hashlib,time,json,sys,concurrent.futures as cf
from pathlib import Path as P
h=P(__file__).resolve().parent;os.chdir(h.parents[1])
out=P.home()/'Library/Caches/sft-restored-lean'
lean=sp.check_output(['elan','which','lean'],text=True).strip()
version=sp.check_output([lean,'--version'],text=True)
sha=lambda b:hashlib.sha256(b).hexdigest()
sys.path.insert(0,str(h.parent))
from slot import monitor, safe, sample
def build(m):
 p=m.replace('.','/');src=P(p+'.lean');obj=out/(p+'.olean');log=obj.with_suffix('.log')
 data=src.read_bytes();deps=re.findall(r'(?m)^\s*(?:public\s+)?import\s+(?:all\s+)?(SFT[\w.]*)',data.decode())
 def keys():return [(out/(d.replace('.','/')+'.key')).read_text() for d in deps]
 deps0=keys();key=sha(json.dumps([version,sha(data),deps0]).encode())
 receipt=obj.with_suffix('.key')
 if obj.exists() and receipt.exists() and receipt.read_text()==key:return
 if not safe(sample(),extra=1):raise RuntimeError('Insufficient reserve for recovery')
 if log.exists():log.rename(log.with_suffix('.before32.'+str(time.time_ns())+'.log'))
 receipt.unlink(missing_ok=True)
 cmd=[lean,'-j1','-M32768','-o',str(obj),str(src)]
 with log.open('w') as f:
  while True:
   with (out/'launch.lock').open('a') as gate:
    fcntl.flock(gate,fcntl.LOCK_EX)
    commands=sp.check_output(['ps','-axo','command'],text=True).splitlines()
    if any(c.endswith(' '+str(src)) and str(obj) in c for c in commands):raise RuntimeError('Already running '+m)
    if safe(sample(),extra=1):
     proc=sp.Popen(cmd,env=dict(os.environ,LEAN_PATH=str(out),LEAN_NUM_THREADS='1'),stdout=f,stderr=sp.STDOUT)
     break
   time.sleep(.5)
  print(m,proc.pid,flush=True);peak=0
  while proc.poll() is None:
   jobs=monitor([proc])[0];rss=jobs.get(proc.pid,0);peak=max(peak,rss)
   if rss>32768*1024 or sum(jobs.values())>192*1024**2:proc.terminate()
   time.sleep(.6)
 result=dict(module=m,pid=proc.pid,exit=proc.returncode,peakKiB=peak,source=sha(data),dependencies=dict(zip(deps,deps0)),key=key,version=version,command=cmd)
 print(m,proc.returncode,peak,flush=True)
 if proc.returncode==0:
  assert src.read_bytes()==data and keys()==deps0 and obj.stat().st_size>0
  result['object']=sha(obj.read_bytes());receipt.write_text(key)
 (h/(m+'.json')).write_text(json.dumps(result,indent=2)+'\n')
 if proc.returncode:raise RuntimeError(m)
def historical():
 for m in ['SFT.Historical.GateTables','SFT.Historical.LoopReturn','SFT.Historical.PhysicsReturn','SFT.Historical']:build(m)
if __name__=='__main__':
 with cf.ThreadPoolExecutor(max_workers=4) as pool:
  fs=[pool.submit(build,m) for m in sys.argv[1:]]+[pool.submit(historical)]
  for f in fs:f.result()
