from pin import *
import re,collections
r=root/'milestone1750/review'
groups=collections.defaultdict(list)
for p in tree:
 if re.fullmatch(r'claims/[^/]+/certificate[^/]*\.json',p):groups[p.split('/')[1]].append(p)
lookup={}
for f in d.glob('*.json'):
 if re.fullmatch(r'(crys|micro|phase|mech|therm|elec|magsc|opt|class|soft|bio|nano|surf|degr|proc|comp|ext|sust|matvalid|mathand)\d{3}',f.stem):
  h=read(f);lookup[h['id']]=f
hashes={}
def digest(p):
 if p not in hashes:hashes[p]=sha(raw(p))
 return hashes[p]
cases=[]
for row in read(r/'translation-order.json')['entries']:
 n=row['position'];cid=row['claim'];dest=r/f'{n}-runtime.json'
 if n<1691:
  src=lookup[cid];h=read(src);family=src.stem[:-3];number=src.stem[-3:]
  extras=read(r/src.name)['runtime_paths'] if family=='matvalid' else []
 else:
  h=read(r/f'{n}-source.json');family='math';number=cid[-3:];extras=read(dest)['runtime_paths']
 paths=[x['path'] for x in h['manifest']]
 extras=extras+['census/claims.json',h['validator']]
 for dep in row['dependencies']:extras.extend(sorted(groups[dep]))
 known=set(paths)
 extras=list(dict.fromkeys(p for p in extras if p not in known))
 # Bind the exact inventory, including alternative certificates, independently of the sealed manifest.
 package=[dict(path=p,content_hash=digest(p)) for p in extras]
 runtime=dict(id=cid,manifest=h['manifest'],runtime_paths=extras,validator_hash=digest(h['validator']),manifest_hash=identity(h['manifest']),runtime_inventory=package)
 if not dest.exists() or read(dest)!=runtime:
  tmp=dest.with_suffix('.pending');tmp.write_text(dump(runtime));tmp.replace(dest)
 args=[family,number,h['execution'],identity(package),identity(extras)]
 cases.append(' | '+json.dumps(cid)+' => pure ⟨'+','.join(json.dumps(x) for x in args)+'⟩')
 print(n,len(extras),flush=True)
(r/'inventory_cases.txt').write_text('\n'.join(cases)+'\n')
