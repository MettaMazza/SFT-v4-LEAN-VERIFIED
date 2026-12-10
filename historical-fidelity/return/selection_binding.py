"""Independent expectations for ordered-list integrity. No Lean result is inferred."""
import ast,collections,hashlib,json
from pathlib import Path
from versions import canonical,digest
from selection import terms
here=Path(__file__).resolve().parent
report=here/'selection-binding.json'
def cases(ids,chosen):
 yield 'original',chosen
 yield 'reverse',chosen[::-1]
 for i,removed in enumerate(chosen):
  left,right=chosen[:i],chosen[i+1:]
  yield 'delete',left+right
  yield 'outside',left+['OUTSIDE_CENSUS']+right
  for name in ids:
   if name!=removed:
    yield ('duplicate' if name in chosen else 'substitute'),left+[name]+right
  if right:yield 'transpose',left+[right[0],removed]+right[1:]
def lines(ids,chosen):
 census=set(ids)
 for kind,xs in cases(ids,chosen):
  original=len(xs)==len(set(xs))==14 and set(xs)<=census
  exact=xs==chosen
  yield '\t'.join([kind,str(original).lower(),str(exact).lower(),*xs])
def build(raw,trace):
 import reconciliation as rec
 tree=ast.parse(raw(rec.paths[0]))
 [screen]=[n.value for n in ast.walk(tree) if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='unfavorable' for t in n.targets)]
 assert list(ast.literal_eval(screen.args[0].generators[0].iter))==terms
 frozen=rec.load(raw(rec.source));pre=rec.load(raw(frozen['prelock_input_path']))
 assert digest(raw(frozen['prelock_input_path']))==frozen['prelock_input_sha256']
 ids=[];chosen=[]
 for r in pre['physics_claims']:
  name=r['claim_id'];ids.append(name)
  text=r['registered_statement']+' '+r['exact_result']
  ascii_lower=text.translate(str.maketrans('ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'))
  selected=any(t in text.lower() for t in terms)
  assert selected==any(t in ascii_lower for t in terms)
  assert selected is r['unfavorable_or_scope_boundary_retained']
  if selected:chosen.append(name)
 assert len(ids)==len(set(ids))==347 and ids==pre['physics_claim_ids']==frozen['physics_claim_ids']
 assert len(chosen)==14 and chosen==pre[rec.key]==frozen[rec.key]==trace['measurement_payload']['adverse_ids']
 assert 'OUTSIDE_CENSUS' not in ids
 counts=collections.defaultdict(collections.Counter);swaps=collections.Counter();hashes=set()
 original=trace['measurement_receipt_hash']
 for line in lines(ids,chosen):
  kind,a,b,*xs=line.split('\t')
  h=digest(canonical(dict(trace['measurement_payload'],adverse_ids=xs)))
  assert (h==original)==(kind=='original')
  hashes.add(h)
  counts[kind].update(cases=1,inner=int(a=='true'),ordered=int(b=='true'),same_payload_digest=int(h==original))
  if kind=='substitute':
   [removed]=set(chosen)-set(xs);swaps[removed]+=1
 assert swaps==dict.fromkeys(chosen,333)
 assert len(hashes)==sum(x['cases'] for x in counts.values())==4887
 assert {k:v['inner'] for k,v in counts.items()}==dict(original=1,reverse=1,delete=0,outside=0,substitute=4662,duplicate=0,transpose=13)
 assert sum(v['ordered'] for v in counts.values())==sum(v['same_payload_digest'] for v in counts.values())==1
 return dict(scope='Reference expectations only. Each digest changes just the ordered IDs in a copy of the receipt payload. No altered copy was registered.',prelock=frozen['prelock_input_sha256'],ids=ids,selected=chosen,counts=counts,substitutions_by_removed_id=swaps,distinct_payload_digests=len(hashes),expected_output_sha256=hashlib.sha256(('\n'.join(lines(ids,chosen))+'\n').encode()).hexdigest())
def verify(raw,trace):
 result=build(raw,trace)
 assert result==json.loads(report.read_bytes())
 print('Ordered selection reference checked for all 4662 single replacements. Fresh Lean execution is separate.',flush=True)
def compare(actual):
 data=json.loads(report.read_bytes())
 expected=list(lines(data['ids'],data['selected']))
 if len(actual)!=len(expected):raise ValueError(('selection case count',len(actual),len(expected)))
 for i,(a,b) in enumerate(zip(actual,expected),1):
  if a!=b:raise ValueError(('selection case',i,a,b))
