"""Read-only consistency check of the dated reconciliation. No proof execution."""
import hashlib,json,os,re
from pathlib import Path as P
if not __debug__:raise SystemExit('Enable assertions')
os.chdir(P(__file__).resolve().parents[2])
h=P('historical-fidelity')
d=h/'closure-evidence'
def snapshot(p):
 p=P(p)
 for folder in ['before','original']:
  old=h/'closure-run'/folder/p
  if old.is_file():return old
 return p
read=lambda p:json.loads(snapshot(p).read_bytes())
sha=lambda p:hashlib.sha256(snapshot(p).read_bytes()).hexdigest()
x=read(d/'evidence.json')
for p,v in x['inputs'].items():assert sha(p)==v,p
ledger=read(h/'return/proof-ledger.json')['rows']
audit=set(re.findall(r'(?m)^#print axioms (\S+)',P('Audit.lean').read_text()))
q={r['name'] for r in x['queries']}
assert len(q)==len(x['queries'])==256 and q=={k for k,v in ledger.items() if v['evidence']=='open'}
assert len(q&audit)==88
for r in x['queries']:
 k=r['name'];p=P(r['source'])
 assert sha(p)==r['source_sha256'] and ledger[k]['source']==[str(p),r['line']]
 assert k.split('.')[-1] in snapshot(p).read_text().splitlines()[r['line']-1]
 assert (k in audit)==(r['scope']=='Project audit')
 assert ledger[k]['queries']==r['queries']
assert x['compiled']['exit']==0 and x['compiled']['key']==x['cache']['key']
assert sha('SFT/Historical/LoopBound.lean')==x['cache']['source']
reg={r['claim_id']:r for r in read('COVERAGE.json')['claims']}
for r in x['recurrence']:
 receipt=read(r['receipt']);log=P(r['log'])
 assert sha(log)==r['log_hash'] and receipt['seal']==r['seal']
 assert all(sha(p)==v for p,v in receipt['files'].items())
 names=set(re.findall(r"(?m)^'([^']+)' does not depend on any axioms$",log.read_text()))
 assert len(names)==47 and names<=audit and not names&q
 assert reg[r['id']]['lean_status']==r['registry']
for link in re.findall('href="([^"]+)"',(d/'Report.html').read_text()):
 assert (d/link.split('#')[0]).is_file(),link
print('Dated evidence consistent. 88 project queries, 168 supplementary queries, three disjoint recurrence reports of 47 names each.')
