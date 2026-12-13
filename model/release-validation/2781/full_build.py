"""Build release sources in a fresh directory and retain a per-module result for each pass."""
import collections,hashlib,json,os,re,shutil,subprocess,sys,time
from pathlib import Path
root=Path.cwd();run=Path(__file__).resolve().parent
out=Path.home()/'Library/Caches/sft-final-validation-2781';lib=out/'lib'
for p in (lib,out/'logs',run/'results'):p.mkdir(parents=True,exist_ok=True)
lean=Path(subprocess.check_output(['elan','which','lean'],text=True).strip())
pattern=re.compile(r'^\s*(?:(?:public|meta|private)\s+)*import\s+([^\n]+)',re.M)
def imports(src):
    return [name for group in pattern.findall(src) for name in group.split('--')[0].split() if re.fullmatch(r'[A-Za-z_][\w.]*',name)]
def store(p,v):
    temp=p.with_suffix('.new');temp.write_text(json.dumps(v,indent=2)+'\n');temp.replace(p)
def sha(b):return hashlib.sha256(b).hexdigest()
def resultfile(stage,m):return run/'results'/(stage+'-'+m+'.json')
def build():
    mods={}
    for folder,dirs,files in os.walk(root/'SFT'):
        for n in files:
            if n.endswith('.lean') and not n.startswith('.'):
                p=Path(folder)/n;mods['.'.join(p.relative_to(root).with_suffix('').parts)]=p
    for p in root.glob('*.lean'):
        if not p.name.startswith('.'):mods[p.stem]=p
    deps={}; h={}
    for m,p in mods.items():
        b=p.read_bytes();h[m]=sha(b);deps[m]=sorted({x for x in imports(b.decode()) if x in mods})
    store(run/'module-inventory.json',{m:{'source':str(mods[m].relative_to(root)),'sha256':h[m],'imports':deps[m]} for m in sorted(mods)})
    def schedule(stage):
        done=set();failed=set();active={};children=collections.defaultdict(list);pending={}
        for m in mods:
            r=resultfile(stage,m)
            if r.exists():
                a=json.loads(r.read_bytes())
                if a['source_sha256']==h[m] and a['exit']==0 and (lib/(m.replace('.','/')+'.olean')).exists():done.add(m)
        for m in mods:
            if m in done:continue
            missing=set(deps[m])-done;pending[m]=len(missing)
            for dep in missing:children[dep].append(m)
        ready=collections.deque(sorted(m for m,n in pending.items() if not n))
        print(stage,'modules',len(mods),'ready',len(ready),flush=True)
        try:
            while ready or active:
                ps=subprocess.check_output(['ps','-axo','pid,rss,comm'],text=True)
                rss={int(pid):int(mem)*1024 for pid,mem,cmd in (s.split(None,2) for s in ps.splitlines()[1:]) if Path(cmd).name in ('lean','leanchecker','leanchecker-paranoid')}
                pct=int(re.search(r'System-wide memory free percentage:\s*(\d+)%',subprocess.check_output(['/usr/bin/memory_pressure','-Q'],text=True))[1])
                normal=subprocess.check_output(['sysctl','-n','kern.memorystatus_vm_pressure_level'],text=True).strip()=='1'
                if active and (not normal or pct<25 or sum(rss.values())>192*2**30 or any(rss.get(proc.pid,0)>32*2**30 for proc,f,start in active.values())):raise RuntimeError('resource stop')
                for m,(proc,f,start) in list(active.items()):
                    code=proc.poll()
                    if code is None:continue
                    f.close();del active[m]
                    store(resultfile(stage,m),{'module':m,'source_sha256':h[m],'exit':code,'elapsed_seconds':round(time.monotonic()-start,2),'log':str(out/'logs'/(stage+'-'+m+'.log'))})
                    if code:failed.add(m);print('failure',stage,m,code,flush=True);continue
                    done.add(m)
                    for target in children[m]:
                        pending[target]-=1
                        if not pending[target]:ready.append(target)
                slots=min(5-len(active),6-len(rss),int(((pct-25)*512/100-8)//32)-len(rss)) if normal else 0
                for _ in range(min(max(0,slots),len(ready))):
                    if shutil.disk_usage(out).free<15*2**30: raise RuntimeError('validation storage reserve reached')
                    m=ready.popleft();obj=lib/(m.replace('.','/')+'.olean');obj.parent.mkdir(parents=True,exist_ok=True)
                    args=[lean,'-j1','-M32768','-o',obj,mods[m]] if stage=='normal' else [lean.parent/'leanchecker-paranoid',m]
                    f=(out/'logs'/(stage+'-'+m+'.log')).open('wb')
                    proc=subprocess.Popen(args,cwd=root,env={**os.environ,'LEAN_PATH':str(lib),'LEAN_NUM_THREADS':'1'},stdout=f,stderr=subprocess.STDOUT)
                    active[m]=(proc,f,time.monotonic())
                time.sleep(.4)
        finally:
            for proc,f,_ in active.values():
                if proc.poll() is None:proc.terminate()
            for proc,f,_ in active.values():proc.wait();f.close()
        store(run/(stage+'-summary.json'),dict(total=len(mods),passed=len(done),failed=sorted(failed),unbuilt=sorted(set(mods)-done-failed)))
        return len(done)==len(mods)
    if not schedule('normal'):return 1
    import paranoid
    paranoid.check()
    return 0
if __name__=='__main__':sys.exit(build())
