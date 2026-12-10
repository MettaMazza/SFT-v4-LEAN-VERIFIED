"""Keep the actual certificate conclusion beside the shorter catalogue wording."""
from pathlib import Path as P
import hashlib,json,os,subprocess
os.chdir(P(__file__).resolve().parent)
b=json.loads(P('bindings.json').read_text())
c=json.loads(P('../COVERAGE.json').read_text())
assert c['source_commit']==b['v3']
wanted=set(b['candidates'])|{'SFT-PHYS-VACUUM-RECURRENCE-CYCLE-BOUNDARY-097','SFT-ENG-VACUUM-RECURRENCE-CYCLE-PROTOCOL-003'}
git=subprocess.Popen(['git','-C','../../ernos-labs-sft-platform','cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
def read(p):
 git.stdin.write((b['v3']+':'+p+'\n').encode());git.stdin.flush()
 h=git.stdout.readline().split()
 assert len(h)==3 and h[1]==b'blob',(p,h)
 data=git.stdout.read(int(h[2]));assert git.stdout.read(1)==b'\n'
 return (json.loads(data) if p.endswith('.json') else data),hashlib.sha256(data).hexdigest()
out={}
for x in c['claims']:
 k=x['claim_id']
 if k not in wanted:continue
 base='claims/'+k+'/'
 z,ch=read(base+'certificate.json');r,rh=read(base+'registration.json');e,eh=read(x['receipt_path'])
 assert z['claim_id']==r['claim_id']==e['claim_id']==k
 assert e['receipt_hash']==x['receipt_hash'] and e['model_admitted']
 if k in b['candidates']:assert ch==b['candidates'][k]['certificate']
 execution=z.get('execution_file')
 out[k]=dict(registration=r['statement'],certificate=z.get('exact_result'),catalogue=x['statement'],lean=x['lean_status'],receipt_path=x['receipt_path'],receipt_id=e['receipt_hash'],certificate_receipt=z.get('engine_receipt_hash'),file_sha256=[rh,ch,eh],execution_file=execution,execution_sha256=read(execution)[1] if execution else None)
 if z['engine_receipt_hash']!=e['receipt_hash']:
  old,oh=read(z['engine_receipt_path'])
  assert old['claim_id']==k and old['receipt_hash']==z['engine_receipt_hash']
  out[k]['alternate']=dict(path=z['engine_receipt_path'],sha256=oh,admitted=old['model_admitted'],changes={f:[old.get(f),e.get(f)] for f in sorted(set(old)|set(e)) if old.get(f)!=e.get(f)})
git.stdin.close();assert git.wait()==0 and set(out)==wanted
P('receipts.json').write_text(json.dumps(dict(commit=b['v3'],claims=out),indent=2,ensure_ascii=False)+'\n')
print(len(out),'receipt IDs match')
for key in ['registration','catalogue']:
 print(key,sum(x[key]==x['certificate'] for x in out.values()))
print('certificate receipt matches',sum(x['certificate_receipt']==x['receipt_id'] for x in out.values()))
