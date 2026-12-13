"""Check selected paths at every first-parent commit, retaining Git objects for offline use."""
import subprocess,zipfile
from git_evidence import entries,object_id
def walk(start,stop,paths,get,inspect):
 def read(kind,key):
  data=get(kind,key)
  assert object_id(kind,data)==key
  return data
 def locate(commit):
  lines=read('commit',commit).split(b'\n\n',1)[0].splitlines()
  parent=next(x.split()[1].decode() for x in lines if x.startswith(b'parent '))
  result={}
  for path in paths:
   oid=lines[0].split()[1].decode()
   for name in path.encode().split(b'/'):
    tree=entries(read('tree',oid))
    if name not in tree:break
    oid=tree[name][1]
   else:result[path]=oid
  return parent,result
 seen=set();versions={p:[] for p in paths};commit=start
 while True:
  assert commit not in seen
  seen.add(commit)
  parent,found=locate(commit)
  assert set(found)==set(paths)
  for p,oid in found.items():
   if not versions[p] or versions[p][-1]['blob']!=oid:
    versions[p].append(dict(last_commit=commit,blob=oid,content=inspect(p,read('blob',oid))))
   versions[p][-1]['first_commit']=commit
  if commit==stop:break
  commit=parent
 assert not locate(parent)[1]
 return dict(added=stop,parent_without_paths=parent,commits=len(seen),versions=versions)
def verify(path,*args):
 with zipfile.ZipFile(path) as z:
  cache={}
  def get(kind,key):
   if key not in cache:cache[key]=z.read(key)
   return cache[key]
  result=walk(*args[:3],get,args[3])
  assert len(cache)==len(z.namelist()) and set(cache)==set(z.namelist())
  return result
def export(repo,path,*args):
 tmp=path.with_suffix('.partial')
 with subprocess.Popen(['git','-C',repo,'cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE) as git,zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED) as z:
  cache={}
  def get(kind,key):
   if key not in cache:
    git.stdin.write((key+'\n').encode());git.stdin.flush()
    oid,t,n=git.stdout.readline().split()
    assert oid.decode()==key and t.decode()==kind
    cache[key]=git.stdout.read(int(n));assert git.stdout.read(1)==b'\n'
    z.writestr(key,cache[key])
   return cache[key]
  walk(*args[:3],get,args[3])
 verify(tmp,*args)
 tmp.replace(path)
