"""Build the actual SFT and Audit import graph in a separate, resumable cache."""
from pathlib import Path as P
import concurrent.futures as futures
import subprocess as sp,os,re,json,hashlib,time,graphlib,shutil,fcntl,sys
import signal,tempfile
import slot

# Refuse before any compiler invocation or cache mutation.
if not slot.safe(slot.sample(), extra=1):
 print('Build withheld: insufficient physical reserve or elevated pressure',file=sys.stderr)
 sys.exit(75)
root=P(__file__).resolve().parents[1]
os.chdir(root)
out=P(os.environ.get('SFT_RESTORE_CACHE',str(P.home()/'Library/Caches/sft-restored-lean')))
out.mkdir(parents=True,exist_ok=True)
lock=(out/'lock').open('a')
lean=sp.check_output(['elan','which','lean'],text=True).strip()
with tempfile.TemporaryFile(mode='w+') as output:
 rc=slot.main(['--version'],stdout=output,expected_binary=P(lean).resolve())
 if rc:sys.exit(rc)
 output.seek(0)
 version=output.read()
 if not version.strip():raise SystemExit('Missing Lean version')
env={**os.environ,'LEAN_PATH':str(out),'LEAN_NUM_THREADS':'1'}
graph={}; hashes={}; todo=['Audit']; sha=lambda b:hashlib.sha256(b).hexdigest()
def path(m,s):return out/(m.replace('.','/')+s)
def source(m):return P(m.replace('.','/')+'.lean')
def readModule(m):
 b=source(m).read_bytes()
 deps=re.findall(r'(?m)^\s*(?:public\s+)?import\s+(?:all\s+)?([\w.]+)',b.decode())
 return m,sha(b),[d for d in deps if d.split('.')[0] not in ('Init','Std','Lean','Lake')]
with futures.ThreadPoolExecutor(max_workers=12) as pool:
 while todo:
  batch=sorted(set(todo)-set(graph));todo=[]
  for m,h,deps in pool.map(readModule,batch):
   hashes[m]=h;graph[m]=deps;todo.extend(deps)
   if len(graph)%1000==0:print('read',len(graph),flush=True)
# Discover the graph while the preceding controller drains. Never launch
# against its cache until it has released the lock and the recovery jobs
# have written their exit receipts.
fcntl.flock(lock,fcntl.LOCK_EX)
# Other targeted recoveries may still be working in this cache. Wait only
# for the affected modules. Their keys are checked normally after exit.
external={}
for row in sp.check_output(['ps','-axo','ppid,command'],text=True).splitlines()[1:]:
 fields=row.strip().split(None,1)
 if len(fields)!=2:continue
 parent,cmd=fields
 if cmd.startswith(lean+' ') and (' -o '+str(out)+'/') in cmd:
  m=cmd.split()[-1].removesuffix('.lean').replace('/','.')
  if m in graph:external[m]=parent
print('independent jobs',external,flush=True)
# A drained job may be reused only with a successful OS exit, a complete
# object, unchanged source since launch and the original pinned invocation.
drained={}
if os.environ.get('SFT_DRAIN_RECEIPT'):
 for row in [r for f in os.environ['SFT_DRAIN_RECEIPT'].split(os.pathsep) for r in json.loads(P(f).read_text()).values()]:
  cmd=row['cmd']
  if row.get('exit_status')!=0:continue
  m=cmd.split()[-1].removesuffix('.lean').replace('/','.')
  if m not in graph or not path(m,'.olean').is_file():continue
  if cmd not in [f"{lean} -j1 -M{limit} -o {path(m,'.olean')} {source(m)}" for limit in (8192,32768)]:continue
  if source(m).stat().st_mtime>path(m,'.log').stat().st_mtime:continue
  drained[m]=True
order=graphlib.TopologicalSorter(graph)
order.prepare()
print('modules',len(graph),version,'one project proof at a time, 32768 MiB each, 192 GiB aggregate, 25% free',flush=True)
pending=[];live={};done={};failed={};last=0;peaks={}
from slot import monitor, safe
gateDir=P.home()/'Library/Caches/sft-restored-lean'
gateDir.mkdir(parents=True,exist_ok=True)
def waitingLanes():
 n=0
 for name in ('small','focused'):
  with (gateDir/(name+'.waiting')).open('a') as f:
   try:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
   except BlockingIOError:n+=1
 return n
def expectedKey(m):
 return sha(json.dumps([version,hashes[m],[done[d] for d in graph[m]]]).encode())
def reuse(m):
 obj=path(m,'.olean');receipt=path(m,'.key')
 if not obj.exists():return False
 key=expectedKey(m)
 if m in drained and not receipt.exists() and all(path(d,'.olean').stat().st_mtime<=path(m,'.log').stat().st_mtime for d in graph[m]):
  receipt.write_text(key)
  print('retained drained completion',m,flush=True)
 if not receipt.exists() or receipt.read_text()!=key:return False
 done[m]=key;order.done(m);return True
cancelled=0
def cancel(number,frame):
 global cancelled
 cancelled=number
for sig in (signal.SIGTERM,signal.SIGINT,signal.SIGHUP):
 signal.signal(sig,cancel)
try:
 while order.is_active():
  if cancelled:sys.exit(128+cancelled)
  for m,(proc,log,key) in list(live.items()):
   rc=proc.poll()
   if rc is None:continue
   log.close();del live[m]
   with (out/'job-history.jsonl').open('a') as stream:
    stream.write(json.dumps(dict(module=m,pid=proc.pid,exit=rc,peakKiB=peaks.pop(m,0),key=key,ended=time.time()))+'\n')
   if rc or sha(source(m).read_bytes())!=hashes[m]:
    failed[m]=rc or 'source changed';print('FAILED',m,failed[m],flush=True);continue
   path(m,'.key').write_text(key);done[m]=key;order.done(m)
  ready=order.get_ready()
  while ready:
   for m in ready:
    if not reuse(m):pending.append(m)
   ready=order.get_ready()
  state=monitor([proc for proc,_,_ in live.values()])
  jobs,available,total,_=state
  free=100*available//total
  if external:
   owners={r.strip().split(None,1)[0] for r in sp.check_output(['ps','-axo','pid,command'],text=True).splitlines()[1:] if 'recover.py' in r or 'early32.py' in r}
   external={m:p for m,p in external.items() if p in owners and not path(m,'.key').exists()}
  pending.sort(key=lambda m: m in ('SFT.Mathematics.DynamicsGrammar','SFT.Mathematics.GeometryGrammar','SFT.Historical','SFT.Historical.LoopBound'))
  for m,(proc,_,_) in live.items():
   peaks[m]=max(peaks.get(m,0),jobs.get(proc.pid,0))
   if proc.poll() is None and (proc.pid not in jobs or jobs[proc.pid]>slot.LIMIT):
    print('Resource stop: proof missing from sample or over RSS limit',file=sys.stderr)
    sys.exit(75)
  slots=1 if not live and safe(state,extra=1) else 0
  if pending and not live and not slots and not jobs:
   raise SystemExit('Build withheld: insufficient physical reserve or elevated pressure')
  while pending and slots>0:
   idx=next((i for i in range(len(pending)-1,-1,-1) if pending[i] not in external),None)
   if idx is None:break
   m=pending.pop(idx)
   if reuse(m):continue
   key=expectedKey(m)
   obj=path(m,'.olean');obj.parent.mkdir(parents=True,exist_ok=True)
   with (gateDir/'launch.lock').open('a') as gate:
    fcntl.flock(gate,fcntl.LOCK_EX)
    current=monitor([child for child,_,_ in live.values()])
    if not safe(current,extra=1+waitingLanes()):
     pending.append(m);break
    if cancelled:sys.exit(128+cancelled)
    path(m,'.key').unlink(missing_ok=True)
    previous=path(m,'.log')
    if previous.exists():previous.rename(path(m,'.prior-'+str(time.time_ns())+'.log'))
    log=previous.open('w')
    proc=sp.Popen([lean,'-j1','-M32768','-o',str(obj),str(source(m))],env=env,stdout=log,stderr=sp.STDOUT)
   live[m]=(proc,log,key);slots-=1
  if time.time()-last>15:
   state=dict(timestamp=time.time(),modules=len(graph),verified=len(done),failed=failed,active={m:p.pid for m,(p,_,_) in live.items()},allLeanJobs=len(jobs),rssMiB=sum(jobs.values())//1024,freePercent=free)
   (out/'progress.tmp').write_text(json.dumps(state,indent=2)+'\n')
   (out/'progress.tmp').replace(out/'progress.json')
   last=time.time();print(len(done),'built',len(pending),'ready',len(live),'running',len(failed),'failed',sum(jobs.values())//1024,'MiB',free,'% free',flush=True)
  if not live and not pending and failed:
   ready=order.get_ready()
   if not ready:break
   pending.extend(ready)
  if live or pending:time.sleep(.5)
finally:
 for child,stream,_ in live.values():
  slot.stop_owned(child)
  stream.close()
if cancelled:sys.exit(128+cancelled)
print('finished',len(done),len(graph),failed,flush=True)
if failed or len(done)!=len(graph):sys.exit(1)
with futures.ThreadPoolExecutor(max_workers=12) as pool:
 changed=[m for m,h,_ in pool.map(readModule,graph) if h!=hashes[m]]
if changed:raise SystemExit('Sources changed, rerun for '+str(changed))
log=path('Audit','.log').read_text()
expected=re.findall(r'(?m)^#print axioms (\S+)',source('Audit').read_text())
actual=set(re.findall(r"(?m)^'([^']+)' does not depend on any axioms$",log))
missing=set(expected)-actual
if missing:raise SystemExit('Missing clean axiom results '+str(sorted(missing)[:20]))
(root/'historical-fidelity/project-build.json').write_text(json.dumps(dict(version=version,modules=len(done),audit=len(expected),unique=len(actual),root=done['Audit'],log_sha256=sha(log.encode())),indent=2)+'\n')
