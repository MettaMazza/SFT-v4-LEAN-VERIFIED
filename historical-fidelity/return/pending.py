"""Map and check the outstanding proof groups, one Lean process at a time."""
from contextlib import contextmanager
import argparse,fcntl,hashlib,json,os,re,subprocess,sys,tempfile,time
from pathlib import Path as P
here=P(__file__).resolve().parent
h=here.parent
root=h.parent
sys.path.insert(0,str(h))
import slot
groups={'Regge':'SFT/Physics/HistoricalReggeWindows.lean','Cosmic':'SFT/Physics/HistoricalCosmicRun.lean','Memory':'SFT/Historical/MemoryRegister.lean','Rotation':'SFT/Historical/RotationReturn.lean',
        'Access':'SFT/Historical/TemporalAccess.lean','Intervals':'SFT/Physics/HistoricalIntervals.lean',
        'CKM':'SFT/Physics/HistoricalCKMChecks.lean','Helium':'historical-fidelity/return/HeliumAudit.lean'}
def encode(x):return json.dumps(x,sort_keys=True,separators=(',',':')).encode()
def identity(x):return hashlib.sha256(encode(x)).hexdigest()
def digest(p):
 with p.open('rb') as f:
  s=hashlib.sha256()
  for b in iter(lambda:f.read(1<<20),b''):s.update(b)
  return s.hexdigest()
def check(ok,message):
 if not ok:raise ValueError(message)
def audit(g):return here/(g+'Audit.lean')
def rel(p):return str(p.relative_to(root))
def imports(p):
 names=re.findall(r'(?m)^[ \t]*(?:public[ \t]+)?import[ \t]+(?:all[ \t]+)?([\w.]+)',p.read_text())
 return [root/(n.replace('.','/')+'.lean') for n in names if n.split('.')[0] not in ('Init','Lean','Std','Lake')]
def closure(p):
 seen={}
 def visit(path):
  for dep in imports(path):
   if dep not in seen:
    visit(dep);seen[dep]=digest(dep)
 visit(p)
 return seen
def inventory():
 rows=[];all_names=set();union=set()
 for g,name in groups.items():
  p=root/name;a=audit(g);deps=closure(a);union.update(deps)
  check(p==a or p in deps,name)
  source=p.read_text().splitlines()
  [ns]=[x.split()[1] for x in source if x.startswith('namespace ')]
  lines={ns+'.'+m[1]:i for i,s in enumerate(source,1) if (m:=re.match(r'^theorem\s+([\w\']+)',s))}
  names=[s.split()[-1] for s in a.read_text().splitlines() if s.startswith('#print axioms ')]
  check(len(names)==len(lines) and set(names)==lines.keys() and not all_names.intersection(names),name)
  all_names.update(names)
  rows.append(dict(group=g,source=name,source_sha256=digest(p),audit=rel(a),audit_sha256=digest(a),
    imports=len(deps),import_sha256=identity([(rel(k),v) for k,v in deps.items()]),
    declarations=[dict(name=n,line=lines[n]) for n in names]))
 return dict(toolchain=(root/'lean-toolchain').read_text().strip(),distinct_imports=len(union),
             distinct_declarations=len(all_names),groups=rows)
def verify():
 data=inventory()
 check(data==json.loads((here/'pending.json').read_text()),'Outstanding proof map changed')
 print('Mapped',data['distinct_declarations'],'declarations and',data['distinct_imports'],'distinct imports. Source check only.',flush=True)
 return data

def regular(folder):
 return {p.name:digest(p) for p in folder.iterdir() if p.name!='receipt.json' and p.is_file() and not p.is_symlink()}
def valid(folder,spec):
 try:
  if folder.is_symlink() or (folder/'receipt.json').is_symlink():return False
  r=json.loads((folder/'receipt.json').read_text())
  if r['inputs']!=spec or r['exit']!=0 or r['files']!=regular(folder):return False
  if {p.name for p in folder.iterdir()}!=set(r['files'])|{'receipt.json'}:return False
  if 'output.log' not in r['files']:return False
  if spec['kind']=='audit':
   return (folder/'output.log').read_text().splitlines()==expected(spec)
  obj=folder/(P(spec['source']).stem+'.olean')
  return obj.name in r['files'] and obj.stat().st_size>0
 except (OSError,ValueError,KeyError,TypeError):return False
def expected(spec):return ["'"+n+"' does not depend on any axioms" for n in spec['names']]
def capacity():
 state=slot.sample()
 if not slot.safe(state,extra=1):
  raise SystemExit('Proof withheld by memory guard. Completed checkpoints are retained.')
@contextmanager
def session(temp,toolchain):
 # A fresh import directory exposes only this run's verified dependency graph.
 capacity()
 cache=slot.CACHE/'pending-v1';cache.mkdir(parents=True,exist_ok=True)
 with (cache/'lock').open('a') as lock:
  fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
  capacity()
  binary=P(subprocess.check_output(['elan','which','lean'],text=True,cwd=root).strip()).resolve()
  env=dict(os.environ,LEAN_PATH=temp,LEAN_NUM_THREADS='1',SFT_SMALL_CHECK='0')
  with tempfile.TemporaryFile() as version_log:
   code=slot.main(['--version'],cwd=root,env=env,expected_binary=binary,stdout=version_log)
   check(code==0,'Toolchain check stopped with exit '+str(code))
   version_log.seek(0);version=version_log.read().decode().strip()
  check('version '+toolchain.split(':v')[-1]+',' in version,'Wrong Lean toolchain: '+version)
  compiler=dict(version=version,binary=digest(binary),path=str(binary),flags=['-j1','-M32768'])
  keys={};results=[]
  def process(p,names=None):
   if not names and p in keys:return
   deps=[keys[d] for d in imports(p)]
   spec=dict(kind='audit' if names else 'module',source=rel(p),sha256=digest(p),compiler=compiler,dependencies=deps,names=names)
   key=identity(spec);folder=cache/key
   if not valid(folder,spec):
    capacity()
    stage=P(tempfile.mkdtemp(prefix='attempt-',dir=cache))
    args=[] if names else ['-o',str(stage/p.with_suffix('.olean').name)]
    print('Checking',rel(p),flush=True)
    with (stage/'output.log').open('wb') as log:
     code=slot.main([*args,rel(p)],cwd=root,env=env,expected_binary=binary,stdout=log,stderr=subprocess.STDOUT)
    if code==75:raise SystemExit('Resource stop. Earlier checkpoints retained. See '+str(stage))
    check(code==0,'Check stopped with exit '+str(code)+'. See '+str(stage/'output.log'))
    check(digest(p)==spec['sha256'],'Source changed during check')
    receipt=dict(inputs=spec,exit=code,files=regular(stage),completed_ns=time.time_ns())
    (stage/'receipt.json').write_bytes(encode(receipt))
    check(valid(stage,spec),'Incomplete object or unexpected axiom output. See '+str(stage))
    if folder.exists():folder.rename(cache/('superseded-'+key+'-'+str(time.time_ns())))
    stage.rename(folder)
   receipt=digest(folder/'receipt.json')
   if names:
    results.append(dict(audit=rel(p),key=key,receipt=receipt,names=names))
    print('Verified receipt for',len(names),'declarations in',p.name,flush=True)
    return (folder/'output.log').read_bytes()
   else:
    dest=P(temp)/p.parent.relative_to(root);dest.mkdir(parents=True,exist_ok=True)
    for f in folder.glob(p.stem+'.*'):(dest/f.name).symlink_to(f)
    keys[p]=[key,receipt]
  def finish(scope,extra=None):
   check(digest(binary)==compiler['binary'],'Compiler changed during review')
   for key,receipt in [*keys.values(),*[(r['key'],r['receipt']) for r in results]]:
    folder=cache/key
    check(digest(folder/'receipt.json')==receipt,'Changed receipt')
    spec=json.loads((folder/'receipt.json').read_text())['inputs']
    check(identity(spec)==key and valid(folder,spec) and digest(root/spec['source'])==spec['sha256'],'Changed checkpoint')
   final=cache/('verified-'+str(time.time_ns())+'.json')
   payload=dict(scope=scope,audits=results,imports=len(keys),compiler=compiler,
                module_receipts={rel(p):v for p,v in keys.items()},details=extra or {})
   stage=final.with_suffix('.partial')
   stage.write_bytes(encode(payload));stage.rename(final)
   print(final)
   return final
  yield process,finish,binary

def run(selected,data,refresh=None):
 with tempfile.TemporaryDirectory() as temp,session(temp,data['toolchain']) as (process,finish,_):
  for row in data['groups']:
   if row['group'] not in selected:continue
   p=root/row['audit']
   for dep in closure(p):process(dep)
   process(p,[x['name'] for x in row['declarations']])
  check((refresh or inventory)()==data,'Inputs changed during review')
  finish('named axiom checks only',dict(groups=sorted(selected),inventory=identity(data)))
if __name__=='__main__':
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--check',nargs='+',choices=[*groups,'all'],help='Run selected Lean groups under the macOS guard. Without this option only inspect source.')
 args=parser.parse_args()
 data=verify()
 if args.check:run(set(groups) if 'all' in args.check else set(args.check),data)
