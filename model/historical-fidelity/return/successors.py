"""Compare selection wording and empirical requirements across the pinned successor family."""
import ast,hashlib,json,re
from pathlib import Path as P
from git_evidence import entries,object_id
import selection
here=P(__file__).resolve().parent
root=here.parents[1]
physics=root/'SFT/Physics'
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
family=[('1056','Electroweak','053'),('1057','Common','054'),('1057','Cosmic','055'),
        ('1058','Critical','056'),('1059','Thermal','058'),('1059','Regge','060')]
def files(turn,name,num):
 v=root/'verification'
 receipt=v/f'TURN_{turn}_{name.upper()}_MEASURED_{num}_COMPLETION.json'
 stem=name.lower()+('' if name=='Electroweak' else 'measured')
 return receipt,v/f'TURN_{turn}_{stem}{turn}_full_audit.log',here/(name+'SuccessorAudit.lean')
def audits():
 return [files(*item)[2] for item in family]
def evidence():
 for item in family:
  receipt,log,audit=files(*item)
  yield from (receipt,log,audit)
  for m in json.loads(receipt.read_text())['lean_source_sha256']:yield physics/(m+'.lean')
def inventory(fetch):
 def get(oid,kind):
  data=fetch(oid,kind)
  assert object_id(kind,data)==oid
  return data
 tree=get(pin,'commit').splitlines()[0].split()[1].decode()
 for name in [b'sft',b'physics']:
  mode,tree=entries(get(tree,'tree'))[name]
  assert mode==b'40000'
 return {'sft/physics/'+k.decode() for k in entries(get(tree,'tree')) if k.endswith(b'_measured_value_successor_validation_v1.py')}
def assignments(tree,key):
 return [a.value for a in ast.walk(tree) if isinstance(a,ast.Assign) and any(isinstance(t,ast.Name) and t.id==key for t in a.targets)]
def extract(data,code):
 tree=ast.parse(data)
 [call]=assignments(tree,'analysis')
 [fn]=[f for f in ast.walk(tree) if isinstance(f,ast.FunctionDef) and f.name==call.func.id]
 result=fn.body[-1].value
 assert isinstance(result,ast.Dict)
 terms={ast.literal_eval(k):v for k,v in zip(result.keys,result.values)}
 assert len(terms)==len(result.keys)
 [test]=assignments(tree,'empirical')
 assert isinstance(test,ast.Call) and test.func.id=='all' and not test.keywords
 [gen]=test.args
 [loop]=gen.generators
 same=lambda node,expr:ast.dump(node)==ast.dump(ast.parse(expr,mode='eval').body)
 if loop.ifs:
  assert same(loop.iter,'analysis.items()') and ast.unparse(loop.target)=='(key, value)' and same(gen.elt,'value')
  [cond]=loop.ifs
  assert same(cond.left,'key') and len(cond.ops)==1 and isinstance(cond.ops[0],ast.NotIn)
  [excluded]=cond.comparators
  if isinstance(excluded,ast.Name):[excluded]=assignments(tree,excluded.id)
  omitted=set(ast.literal_eval(excluded))
  assert omitted<=terms.keys()
  required=terms.keys()-omitted
 else:
  assert ast.unparse(loop.target)=='key' and same(gen.elt,'analysis[key]')
  required=set(ast.literal_eval(loop.iter))
  omitted=terms.keys()-required
 [line]=re.findall(r'^ let empirical := (.+)$',code,re.M)
 keys=re.findall(r'yes "([^"]+)"',line)
 assert line==' && '.join('yes "'+k+'"' for k in keys)
 assert len(keys)==len(required) and set(keys)==required
 [decision]=[x for x in assignments(tree,'passed') if isinstance(x,ast.BoolOp)]
 assert isinstance(decision.op,ast.And) and len(decision.values)==4
 assert same(decision.values[0],'all(row[2] for row in SPEC.operational_witnesses)') and same(decision.values[1],'empirical')
 [native]=re.findall(r'^ let passed := (.+)$',code,re.M)
 assert re.fullmatch(r'formal && empirical && \w+ && \w+',native)
 return dict(conditions=[dict(key=k,line=terms[k].lineno,expression=ast.unparse(terms[k])) for k in keys],
             returned_separately=sorted(omitted),source_decision=ast.unparse(decision),lean_decision=native)
def sensitivity():
 rows=[];pattern=re.compile('|'.join(map(re.escape,selection.terms)),re.I)
 for line in (here/'physics.jsonl').read_text().splitlines():
  r=json.loads(line)['record'];hits=[]
  for key in ['registered_statement','exact_result']:
   s=r[key]
   for m in pattern.finditer(s):
    hits.append(dict(field=key,start=m.start(),end=m.end(),term=m[0].lower(),
                     context=s[max(0,m.start()-52):m.end()+52]))
  terms={x['term'] for x in hits}
  assert bool(terms)==r['unfavorable_or_scope_boundary_retained']
  rows.append(dict(id=r['claim_id'],selected=bool(terms),matches=hits,
                   without_mismatch=bool(terms-{'mismatch'}),without_tension=bool(terms-{'tension'}),
                   without_both=bool(terms-{'mismatch','tension'})))
 assert len({r['id'] for r in rows})==len(rows)==347
 return rows
def build(raw,fetch,write=False):
 if not __debug__:raise RuntimeError('Verification requires assertions')
 cases=[];names=set();modules=set();screen=sensitivity()
 by_id={r['id']:r for r in screen}
 for item in family:
  turn,name,num=item
  receipt,log,audit=files(*item)
  v=json.loads(receipt.read_text())
  assert v['status']=='complete' and v['source_commit']==pin
  claim=v['claim_id'];assert claim.endswith('-'+num)
  module=name+'MeasuredValidation'
  source=v['source_component_correspondence'][module]['source']
  code=(physics/(module+'.lean')).read_text()
  detail=extract(raw(source),code)
  for m,digest in v['lean_source_sha256'].items():
   assert hashlib.sha256((physics/(m+'.lean')).read_bytes()).hexdigest()==digest,m
   modules.add(m)
  decl=v['audited_declarations']
  assert log.read_text().splitlines()==["'"+d+"' does not depend on any axioms" for d in decl]
  assert len(set(decl))==len(decl)
  names.update(decl)
  script=''.join('import SFT.Physics.'+m+'\n' for m in v['lean_source_sha256'])+'\n'+''.join('#print axioms '+d+'\n' for d in decl)
  if write:audit.write_text(script)
  assert audit.read_text()==script
  controls=v['independent_validator_cases']
  assert len(controls)==4 and all(x['expected'] is x['actual']['passed'] for x in controls)
  outcomes={x['case']:x['actual']['passed'] for x in controls}
  assert outcomes==dict(original=True,omitted_candidate=False,additional_survivor=False,failed_control=False)
  assert by_id[claim]['selected']
  cases.append(dict(id=claim,name=name,source=source,lean=module,receipt=receipt.name,log=log.name,
                    audit=audit.name,saved_names=len(decl),saved_cases=outcomes,**detail))
 assert {c['source'] for c in cases}==inventory(fetch)
 counts={k:sum(r[k] for r in screen) for k in ['selected','without_mismatch','without_tension','without_both']}
 return dict(commit=pin,selection_counts=counts,modules=len(modules),distinct_saved_names=len(names),
             required_fields=sum(len(c['conditions']) for c in cases),cases=cases,screen=screen)
def verify(raw,fetch):
 result=build(raw,fetch)
 assert result==json.loads((here/'successors.json').read_text())
 print('Six successor validators',result['required_fields'],'required field names matched.',result['selection_counts'],flush=True)
def replay(lean):
 for item in family:
  _,log,audit=files(*item)
  if lean(audit)!=log.read_bytes():raise ValueError('Successor audit differs: '+audit.name)
  print('Reproduced',log.name,flush=True)
