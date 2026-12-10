"""Read the interrupted project's cache. Never launch Lean or write cache files."""
import collections,functools,hashlib,json,re,sys
from pathlib import Path
here=Path(__file__).resolve().parent
root=here.parent
cache=Path.home()/'Library/Caches/sft-restored-lean'
version=json.loads((here/'return/SFT.Historical.LoopReturn.json').read_bytes())['version']
rev=re.search(r'commit ([a-f0-9]{40})',version)[1].encode()
number=version.split('version ')[1].split(',')[0].encode()
def sha(b):return hashlib.sha256(b).hexdigest()
def digest(f):
 h=hashlib.sha256()
 with f.open('rb') as s:
  for b in iter(lambda:s.read(262144),b''):h.update(b)
 return h.hexdigest()
rows={}
@functools.lru_cache(None)
def inspect(m):
 path=Path(m.replace('.','/'))
 src=root/path.with_suffix('.lean')
 obj=cache/path.with_suffix('.olean')
 key=cache/path.with_suffix('.key')
 row=rows[m]={}
 problems=row['issues']=[]
 if not src.exists():
  problems.append('missing source')
  return None
 b=src.read_bytes()
 deps=[x for x in re.findall(r'(?m)^\s*(?:public\s+)?import\s+(?:all\s+)?([\w.]+)',b.decode()) if x.split('.')[0] not in ('Init','Std','Lean','Lake')]
 keys=[inspect(x) for x in deps]
 row['source']=sha(b)
 expected=sha(json.dumps([version,sha(b),keys]).encode())
 if None in keys:problems.append('unconfirmed dependency')
 if not key.is_file():problems.append('missing key')
 elif key.read_text()!=expected:problems.append('key differs')
 else:row['key']=expected
 if not obj.is_file():problems.append('missing object')
 else:
  with obj.open('rb') as f:head=f.read(80)
  if not (head.startswith(b'olean') and number in head and rev in head):problems.append('unexpected header')
  row['object_sha256_at_inspection']=digest(obj)
 return None if problems else expected
if __name__=='__main__':
 for p in sorted((cache/'SFT').rglob('*')):
  if p.suffix in ('.olean','.key'):inspect('.'.join(p.relative_to(cache).with_suffix('').parts))
 progress=json.loads((cache/'progress.json').read_bytes())
 result=dict(scope='Current source and dependency keys, saved toolchain identifier and object headers only. Object digests were taken after interruption. No kernel replay or prior object digest comparison.',version=version,last_recorded_count=progress['verified'],matching=sum(not x['issues'] for x in rows.values()),issues=collections.Counter(i for x in rows.values() for i in x['issues']),unconfirmed=sorted(m for m,x in rows.items() if x['issues']),rows=rows)
 json.dump(result,sys.stdout,indent=1)
