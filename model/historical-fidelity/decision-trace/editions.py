from pathlib import Path as P
import json,hashlib,zipfile,os,collections
h=P(__file__).resolve().parent;os.chdir(h.parents[1])
rows=json.loads((h/'chain.json').read_text())
expected={k:v for r in rows for k,v in r['module_snapshots'].items()}
expected.update({r['receiptV4']:r['v4_receipt_sha256'] for r in rows})
out={}
for name in ['0.6','0.6-review']:
 with zipfile.ZipFile(P('../SFT v4 publication bundles')/name/'SFT_FULL_SOURCE_AND_EVIDENCE.zip') as z:
  lookup={};print(name,z.namelist()[:2],flush=True)
  for p in z.namelist():
   for prefix in ['SFT/','verification/']:
    i=p.find(prefix)
    if i>=0 and p[i:] in expected:lookup.setdefault(p[i:],[]).append(p)
  results={}
  for k,v in expected.items():
   paths=lookup.get(k,[])
   results[k]='absent' if not paths else ('same' if all(hashlib.sha256(z.read(p)).hexdigest()==v for p in paths) else 'different')
  out[name]=results;print(collections.Counter(results.values()),flush=True)
(h/'editions.json').write_text(json.dumps(out,indent=2)+'\n')
