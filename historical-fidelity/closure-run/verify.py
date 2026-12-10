"""Read evidence only. Run from the workspace or the extracted review."""
import json,hashlib,re,os,sys
from pathlib import Path as P
if not __debug__:raise SystemExit('Assertions required')
d=P(__file__).resolve().parent;h=d.parent;os.chdir(h.parent);sys.path.insert(0,str(h))
from compare_vacuum import expected_cases
read=lambda p:json.loads(P(p).read_bytes())
sha=lambda p:hashlib.sha256(P(p).read_bytes()).hexdigest()
ledger=read(h/'return/proof-ledger.json')['rows']
baseline=read(h/'closure-evidence/evidence.json')
requested={r['name']:r for r in baseline['queries']}
verified=set()
for f in sorted(d.glob('audit-*.json')):
 x=read(f);log=f.with_suffix('.log');driver=f.with_suffix('.lean')
 assert x['exit']==0 and sha(log)==x['log'] and sha(driver)==x['inputs']['driver']
 lines=log.read_text().splitlines()
 for n in x['names']:
  assert n not in verified and n in requested
  assert sha(P(requested[n]['source']))==x['inputs']['source']
  assert "'"+n+"' does not depend on any axioms" in lines
  assert '#print axioms '+n in driver.read_text().splitlines()
  assert ledger[n]['evidence']=='log'
  verified.add(n)
assert verified==set(requested) and len(verified)==256
assert set((d/'verified.axioms').read_text().splitlines())=={"'"+n+"' does not depend on any axioms" for n in verified}
cases={r['id']:r for r in map(json.loads,(d/'reader.jsonl').read_text().splitlines())}
expanded=read(h/'vacuum-comparison-expanded.json')['claims']
coverage=read('COVERAGE.json') if P('COVERAGE.json').exists() else read(d/'registration-extract.json')
by={r['claim_id']:r for r in coverage['claims']}
seen=set()
for item in baseline['recurrence']:
 k=item['id'];row=by[k];r=read(row['completion_evidence']);v=cases[k]
 assert row['lean_status']==r['status']=='complete' and r['claim_id']==k and not r['remaining']
 assert all(sha(P(p))==a for p,a in {**r['checks'],**read(item['receipt'])['files']}.items())
 assert all(by[t]['lean_status']=='complete' for t in row['v3_registration']['dependencies'])
 assert set(item['after'])<=seen
 assert v==expanded[k]['validation']==r['expanded_reader'] and v['external']['passed'] and v['seal']==item['seal']
 assert v['cases']==expected_cases(k.startswith('SFT-ENG-')) and len(v['cases'])==29
 names=set(r['audited_declarations']);assert len(names)==47 and not verified&names
 assert set(P(item['log']).read_text().splitlines())=={"'"+n+"' does not depend on any axioms" for n in names}
 seen.add(k)
assert len(seen)==3 and seen==set(cases)
if P('COVERAGE.json').exists():
 assert sum(r['lean_status']=='complete' for r in by.values())==coverage['summary']['fully_reconstructed_claims']
 assert len(by)==2781
print('Verified saved evidence for 256 exact names, 87 expanded outcomes and three registrations. No compiler invoked.')
