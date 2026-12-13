"""Authenticate the first-parent history of the V3 identity obligation offline."""
import ast,subprocess,zipfile
from pathlib import Path
from git_evidence import entries,object_id
from formal_sources import pin
archive=Path(__file__).with_name('host-history.zip')
introduced='501a0c4ac3c16a7674e0afba8f563e99627f8e92'
path='sft/consciousness_cognitive_science/obligations.py'
def trace(fetch):
 seen=set()
 def get(kind,key):
  b=fetch(kind,key)
  assert object_id(kind,b)==key
  return b
 def locate(commit):
  head=get('commit',commit).split(b'\n\n',1)[0].splitlines()
  tree=head[0].split()[1].decode()
  parent=next(x.split()[1].decode() for x in head if x.startswith(b'parent '))
  for part in path.encode().split(b'/'):
   t=entries(get('tree',tree))
   if part not in t:return parent,None
   tree=t[part][1]
  return parent,tree
 commit=pin;revisions=[];statements=set()
 while True:
  assert commit not in seen
  seen.add(commit)
  parent,blob=locate(commit)
  if not revisions or revisions[-1]!=blob:
   revisions.append(blob)
   t=ast.parse(get('blob',blob))
   [node]=[n for n in ast.walk(t) if isinstance(n,ast.Call) and n.args and isinstance(n.args[0],ast.Constant) and n.args[0].value=='IDENTITY-CONTINUITY']
   statements.add(ast.unparse(node))
  if commit==introduced:break
  commit=parent
 assert locate(parent)[1] is None
 assert len(statements)==1 and 'carrier-lineage-and-invariant' in next(iter(statements))
 return dict(added=commit,parent_without_path=parent,first_parent_commits_with_row=len(seen),versions=revisions,obligation=next(iter(statements)))
def verify():
 with zipfile.ZipFile(archive) as z:
  needed=set()
  def fetch(kind,key):
   needed.add(key);return z.read(key)
  result=trace(fetch)
  assert len(needed)==len(z.namelist()) and needed==set(z.namelist())
  return result
def export(repo):
 with subprocess.Popen(['git','-C',repo,'cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE) as git, zipfile.ZipFile(archive.with_suffix('.tmp'),'w',zipfile.ZIP_DEFLATED) as z:
  cache={}
  def fetch(kind,key):
   if key not in cache:
    git.stdin.write((key+'\n').encode());git.stdin.flush()
    oid,t,n=git.stdout.readline().split()
    assert oid.decode()==key and t.decode()==kind
    cache[key]=git.stdout.read(int(n));assert git.stdout.read(1)==b'\n'
    z.writestr(key,cache[key])
   return cache[key]
  trace(fetch)
 archive.with_suffix('.tmp').replace(archive)
 return verify()
