"""Trace numeric and narrative outputs. Parse V3 as syntax and data only."""
import ast,copy,io,json,re,zipfile
from fractions import Fraction as F
from pathlib import Path
import label_sources as L
from versions import digest
here=L.here
mapping=L.read('remaining-map.json')
def imports(t):
 return {a.asname or a.name:(n.module.replace('.','/')+'.py',a.name) for n in ast.walk(t) if isinstance(n,ast.ImportFrom) and n.module for a in n.names}
def arg(c,i,name):return L.argument(c,i,name)
def expand(fn,x):
 if not isinstance(x,ast.Name):return x
 a=[z.value for z in ast.walk(fn) if isinstance(z,ast.Assign) and ast.unparse(z.targets[0])==x.id]
 return a[0] if len(a)==1 else x
def route(raw,k,w,cert,m,messages):
 p=w;t=ast.parse(raw(p));fn=L.one(t,'build_execution')
 if not L.calls(fn,'ClaimExecution'):
  [call]=[x.value for x in ast.walk(fn) if isinstance(x,ast.Return)]
  p,name=imports(t)[call.func.id];t=ast.parse(raw(p));fn=L.one(t,name)
 [c]=L.calls(fn,'ClaimExecution')
 e=arg(c,3,'empirical_validator');f,n=imports(t)[e.func.id]
 paths=[]
 for x in expand(fn,arg(c,2,'source_files')).elts:
  if ast.unparse(x)=='execution_file':paths.append(w)
  else:
   assert isinstance(x,ast.BinOp) and isinstance(x.op,ast.Div) and ast.unparse(x.left)=='root'
   paths.append(ast.literal_eval(x.right))
 hashes={a:digest(raw(a)) for a in paths}
 manifest=L.identity([dict(path=a,content_hash=hashes[a]) for a in sorted(paths)])
 assert manifest==cert['source_manifest_hash'],k
 vt=ast.parse(raw(f));[cls]=[x for x in vt.body if isinstance(x,ast.ClassDef) and x.name==n]
 fn=L.one(cls,'validate');out=fn.body[-1].value
 assert ast.unparse(out.func)=='EmpiricalValidation'
 texts=expand(fn,arg(out,8,'measurements'));passed=expand(fn,arg(out,11,'passed'))
 s=(L.root/m['module']).read_text()
 assert digest(s.encode())=='sha256:'+m['module_sha256']
 assert len(texts.elts)==len(messages)
 lines=[]
 for expression,message in zip(texts.elts,messages):
  x=expand(fn,expression);fixed=isinstance(x,ast.Constant)
  if fixed:assert x.value==message
  else:assert isinstance(x,ast.JoinedStr),ast.unparse(x)
  pos=s.find(json.dumps(message,ensure_ascii=False))
  lines.append(dict(fixed=fixed,line=x.lineno,expression=ast.unparse(x),message=message,lean_literal_line=s.count('\n',0,pos)+1 if pos>=0 else None))
 missing={a:digest(raw(a)) for a in sorted({w,p,f}-set(paths))}
 gates=[dict(line=x.lineno,condition=ast.unparse(x.test)) for x in fn.body if isinstance(x,ast.If)]
 decisions={ast.unparse(x.targets[0]):ast.unparse(x.value) for x in fn.body if isinstance(x,ast.Assign) and ast.unparse(x.targets[0]) in ['empirical','formal','passed','passed_value','unfavorable_rejected']}
 lean_pass=[dict(line=i,text=z.strip()) for i,z in enumerate(s.splitlines(),1) if re.match(r'\s*let (empirical|passed|passedValue)\b',z)]
 return dict(wrapper=w,execution=p,dispatch_line=e.lineno,validator=f,validator_name=n,validate_line=fn.lineno,manifest=manifest,missing=missing,
             returned_pass=ast.unparse(passed),pass_line=passed.lineno,preconditions=gates,decisions=decisions,lean_decisions=lean_pass,lines=lines)
def interval(lines,quantity):
 name,q,unit=quantity
 [(i,row)]=[(i,s) for i,s in enumerate(lines,1) if len(s)>=110 and s[:60].strip()==q]
 assert row[110:].strip()==unit
 value=row[60:85].replace(' ','');unc=row[85:110].replace(' ','')
 lo=hi=F(value.replace('...',''))
 if '...' in value:
  a,_,b=value.replace('...','').partition('e')
  hi+=F(10)**(int(b or '0')-len(a.partition('.')[2]))
 u=F(0) if unc=='(exact)' else F(unc)
 assert lo>u>=0
 return dict(key=name,quantity=q,unit=unit,line=i,original=row,interval=[str(lo-u),str(hi+u)])
def observation(raw,item,records,source):
 t=ast.parse(raw(item['execution']));p=imports(t)['VALUE_SPECS'][0];vt=ast.parse(raw(p))
 q=item['lines'][0]['message'].split(': exact predicted interval')[0]
 def parts(c):
  short=ast.unparse(c.func)=='value_spec'
  assert short or ast.unparse(c.func)=='ExactMeasuredValueSpec'
  def field(i,j,n):return arg(c,j if short else i,n)
  def tup(x):return [ast.literal_eval(a) for a in x.args]
  return (ast.literal_eval(field(0,1,'relation_id')),[tup(a) for a in field(7,3,'inputs').elts],
          [tup(a) for a in field(8,4,'steps').elts],ast.literal_eval(field(9,5,'output_key')),tup(field(10,6,'target')))
 [(c,(relation,inputs,steps,key,target))]=[(c,parts(c)) for c in L.assigned(vt,'VALUE_SPECS').values if parts(c)[-1][1]==q]
 lines=source[1].decode().splitlines()
 ins=[interval(lines,z) for z in inputs];obs=interval(lines,target)
 assert obs['quantity'] not in [z['quantity'] for z in ins]
 vals={z['key']:list(map(F,z['interval'])) for z in ins}
 for name,op,a,b in steps:
  assert op in ['product','quotient'] and name not in vals
  l,h=vals[a];u,v=vals[b]
  vals[name]=(l*u,h*v) if op=='product' else (l/v,h/u)
 l,h=vals[key];u,v=map(F,obs['interval'])
 assert max(l,u)<=min(h,v)
 def text(a):return f'{a.numerator}/{a.denominator}'
 assert [z['message'] for z in item['lines']]==[f'{q}: exact predicted interval [{text(l)}, {text(h)}]; external interval [{text(u)}, {text(v)}]; overlap True','deliberately displaced unfavorable interval rejected']
 def pair(a,b):return [dict(numerator=z.numerator,denominator=z.denominator) for z in (a,b)]
 for r in records:
  iso=r['isolation_certificate']
  payload=dict(relation_id=relation,derivation_seal_hash=r['validated_seal_hash'],prediction_seal_hash=iso['prediction_seal_hash'],
   program_hash=iso['program_hash'],input_manifest_hash=iso['input_manifest_hash'],source_snapshot_hash=digest(source[1]),
   predicted_interval=pair(l,h),observed_interval=pair(u,v),intervals_overlap=True,displaced_unfavorable_interval_rejected=True,complete_trace_hash=iso['trace_hash'])
  assert L.identity(payload)==r['measurement_receipt_hash']
 return dict(spec=p,line=c.lineno,relation=relation,inputs=ins,steps=steps,output=key,target=obs,predicted=[str(l),str(h)],
             predicted_inside=u<=l and h<=v,target_inside=l<=u and v<=h,intersection=[str(max(l,u)),str(min(h,v))],
             disjoint_shift_up=str(h-u),disjoint_shift_down=str(v-l))
def build(raw,versions,rows):
 model=ast.parse(raw('sft/engine/model.py'))
 [cls]=[x for x in model.body if isinstance(x,ast.ClassDef) and x.name=='EmpiricalValidation']
 fields=[x.target.id for x in cls.body if isinstance(x,ast.AnnAssign)]
 assert len(fields)==12 and fields[8]=='measurements' and fields[11]=='passed'
 exclude={x['id'] for x in L.read('label-evidence.json')['rows']}
 selected={x['claim_id']:x for x in rows if x['empirical'] and x['claim_id'] not in exclude}
 assert selected.keys()==mapping.keys() and len(selected)==58
 mt=ast.parse(raw(L.measured));path=ast.literal_eval(L.assigned(mt,'CODATA_SOURCE_PATH'));source=(path,raw(path))
 assert digest(source[1])==ast.literal_eval(L.assigned(mt,'CODATA_SOURCE_HASH'))
 result=[]
 with zipfile.ZipFile(io.BytesIO(raw(versions['archive']))) as old:
  for k,m in mapping.items():
   row=selected[k];v=versions['claims'][k];assert v['registry_receipt']==m['registry_receipt']
   cert=json.loads(raw(row['certificate_path']));base='claims/'+k+'/'
   w=cert.get('execution_file') or base+'execution.py';cp=v.get('registry_certificate',row['certificate_path'])
   current=json.loads(raw(cp));assert (current.get('execution_file') or w)==w
   item=route(raw,k,w,current,m,v['measurements'])
   records=[json.loads(raw(base+'empirical_validation.json'))]
   if 'registry_certificate' in v:records.insert(0,json.loads(old.read(base+'empirical_validation.json')))
   for r,c in zip(records,[cert,current]):
    assert r['measurements']==v['measurements'] and r['passed'] is True
    assert L.identity({a:b for a,b in r.items() if a!='claim_id'})==c['empirical_validation_hash']
   item.update(id=k,registered_pass=records[-1]['passed'],registered_payload=L.identity({a:b for a,b in records[-1].items() if a!='claim_id'}),flagged=row['unfavorable_or_scope_boundary_retained'],generations=[dict(seal=r['validated_seal_hash'],host=r['isolation_certificate']['host_platform'],implementation=r['isolation_certificate']['python_implementation'],receipt=r['measurement_receipt_hash']) for r in records])
   if item['validator_name']=='BlindExactMeasuredValueValidator':item['numeric']=observation(raw,item,records,source)
   doc=json.loads((L.root/m['completion']).read_text())
   assert doc['claim_id']==k and doc['source_commit']=='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
   report=json.loads((L.root/m['report']).read_text()) if m['report'] else doc.get('full_native_empirical_comparison',doc.get('empirical_validation'))
   if isinstance(report,str):assert report.startswith('PASS')
   else:
    assert report['status']=='PASS' and (report.get('all_empirical_fields_and_hashes_match') or report.get('all_output_fields_and_hashes_match'))
   for path_out in m['outputs']:
    assert json.loads((L.root/path_out).read_text())=={a:b for a,b in records[-1].items() if a!='claim_id'}
   item['historical_files']={f:digest((L.root/f).read_bytes()) for f in [m['completion'],m['report'],*m['outputs']] if f}
   result.append(item)
 return dict(snapshot=path,snapshot_hash=digest(source[1]),rows=result)

def numerics(data):return [x for x in data['rows'] if 'numeric' in x]
def substitutions(data):
 table={x['numeric']['target']['quantity']:x for x in numerics(data)}
 result=[]
 for x in numerics(data):
  n=x['numeric']
  for inp in n['inputs']:
   if inp['quantity'] not in table:continue
   parent=table[inp['quantity']];p=parent['numeric']
   assert p['target']['original']==inp['original']
   values={i['key']:list(map(F,i['interval'])) for i in n['inputs']}
   values[inp['key']]=list(map(F,p['predicted']))
   for name,op,a,b in n['steps']:
    l,h=values[a];u,v=values[b]
    values[name]=(l*u,h*v) if op=='product' else (l/v,h/u)
   l,h=values[n['output']];u,v=map(F,n['target']['interval'])
   result.append(dict(parent=parent['id'],child=x['id'],key=inp['key'],predicted=[str(l),str(h)],overlap=max(l,u)<=min(h,v),
                      predicted_inside=u<=l and h<=v,target_inside=l<=u and v<=h,width_ratio=str((h-l)/(F(n['predicted'][1])-F(n['predicted'][0])))))
 return result
def ns(x):
 s=(L.root/mapping[x['id']]['module']).read_text()
 return re.search(r'^namespace (\S+)',s,re.M)[1]
def ident(x):return ns(x).split('.')[-1]
def frac(a):
 z=F(a);return f'⟨{z.numerator},{z.denominator}⟩'
def bounds(pair):return '⟨'+','.join(map(frac,pair))+'⟩'
def proofs(data):
 s="""-- Exact arithmetic over the decoded positive endpoints. Source decoding and
-- the native validators have separate checks in remaining_sources.py.
namespace RemainingIntervals
structure Q where
 n : Nat
 d : Nat
structure Box where
 lo : Q
 hi : Q
def le (a b : Q) := decide (a.n * b.d ≤ b.n * a.d)
def eqQ (a b : Q) := le a b && le b a
def good (a : Box) := decide (0 < a.lo.n ∧ 0 < a.lo.d ∧ 0 < a.hi.d) && le a.lo a.hi
def same (a b : Box) := eqQ a.lo b.lo && eqQ a.hi b.hi
def inside (a b : Box) := le b.lo a.lo && le a.hi b.hi
def meets (a b : Box) := le a.lo b.hi && le b.lo a.hi
def mul (a b : Q) : Q := ⟨a.n*b.n,a.d*b.d⟩
def divQ (a b : Q) : Q := ⟨a.n*b.d,a.d*b.n⟩
def product (a b : Box) : Box := ⟨mul a.lo b.lo,mul a.hi b.hi⟩
def quotient (a b : Box) : Box := ⟨divQ a.lo b.hi,divQ a.hi b.lo⟩
def shift (a : Q) (k : Nat) : Q := ⟨a.n+k*a.d,a.d⟩
def displaced (a : Box) : Box := ⟨shift a.hi 1,shift a.hi 2⟩

-- The registered displaced comparison must reject any positive-denominator
-- upper endpoint, independently of the observed target and the source law.
theorem displacedAlwaysMisses (a : Box) (hd : 0 < a.hi.d) :
    meets a (displaced a) = false := by
 have h : a.hi.n * a.hi.d < (a.hi.n + 1 * a.hi.d) * a.hi.d := by
   apply Nat.mul_lt_mul_of_pos_right _ hd
   rw [Nat.one_mul]
   exact Nat.lt_add_of_pos_right hd
 have hn := Nat.not_le_of_gt h
 unfold meets
 have hfalse : le (displaced a).lo a.hi = false := decide_eq_false hn
 rw [hfalse, Bool.and_false]

def check (a predicted observed : Box) (forward reverse : Bool) : Bool :=
 good a && good predicted && good observed && same a predicted &&
 meets a observed && (inside a observed == forward) && (inside observed a == reverse) &&
 meets a ⟨a.hi,a.hi⟩ && !(meets a (displaced a))

"""
 by={x['id']:x for x in numerics(data)}
 names=['displacedAlwaysMisses']
 for x,sub in [(x,None) for x in by.values()]+[(by[z['child']],z) for z in substitutions(data)]:
  n=x['numeric'];r=sub or n;name=ident(x)+('Linked' if sub else 'Registered')
  expressions={z['key']:bounds(z['interval']) for z in n['inputs']}
  if sub:expressions[sub['key']]=ident(by[sub['parent']])+'RegisteredBox'
  for key,op,a,b in n['steps']:expressions[key]='('+op+' '+expressions[a]+' '+expressions[b]+')'
  s+=f"def {name}Box : Box := {expressions[n['output']]}\n"
  s+=f"theorem {name} : check {name}Box {bounds(r['predicted'])} {bounds(n['target']['interval'])} {str(r['predicted_inside']).lower()} {str(r['target_inside']).lower()} = true := by decide\n\n"
  names.append(name)
 return s+'end RemainingIntervals\n'+''.join('#print axioms RemainingIntervals.'+n+'\n' for n in names)
def driver(data):
 xs=numerics(data);by={x['id']:x for x in xs}
 s=''.join('import '+mapping[x['id']]['module'][:-5].replace('/','.')+'\n' for x in xs)
 s+="""
open SFT.Physics SFT.Host.Canonical EvolutionMeasuredSource
private def reportValue (r : Except String Value) : IO Unit := do
 match r with
 | .error e => throw (IO.userError e)
 | .ok v => IO.println (render v)

private def substitute (original : Interval) (key : String)
    (replacement : Option (String × CapabilityValues.Value)) : Except String Interval := do
 match replacement with
 | none => return original
 | some (k,p) =>
   if k != key then return original
   let (l,h) ← endpoints p
   return { original with lower := l, upper := h, central := l }

private def probe (pred target : CapabilityValues.Value) : Except String Value := do
 let (l,h) ← endpoints pred
 let a ← ratioValue l
 let b ← ratioValue h
 let delta := LeptonIntervals.half
 let above ← ratioValue (LeptonIntervals.add h delta)
 let below ← ratioValue (LeptonIntervals.multiply l delta)
 if !(← overlap pred (.pair a a)) then throw "lower contact"
 if !(← overlap pred (.pair b b)) then throw "upper contact"
 if (← overlap pred (.pair above above)) then throw "above"
 if (← overlap pred (.pair below below)) then throw "below"
 match endpoints (.pair above below) with
 | .ok _ => throw "reversed endpoints accepted"
 | .error _ => pure ()
 return .object [("predicted",intervalJSON (l,h)),("overlap",.boolean (← overlap pred target))]

"""
 for x in xs:
  n=x['numeric'];name=ident(x);space=ns(x)
  s+=f'private def run{name} (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do\n'
  args=[]
  for i,z in enumerate(n['inputs']):
   key='v'+str(i);args.append(key)
   s+=f' let {key} ← loadRows rows {L.q(z["quantity"])} {L.q(z["unit"])}\n'
   s+=f' let {key} ← substitute {key} {L.q(z["key"])} replacement\n'
  s+=f' let values ← {space}.inputs '+ ' '.join(args)+f'\n return (← CapabilityExecution.execute {space}.program values).output\n\n'
 s+='''private def controls (bytes : ByteArray) : Except String Value := do
 let rows := EvolutionMeasuredSource.lines (SFT.Host.Text.chars (String.ofList (SFT.Host.Text.decode bytes.size bytes.data.toList)))
'''
 outputs=[]
 for i,(x,sub) in enumerate([(x,None) for x in xs]+[(by[z['child']],z) for z in substitutions(data)]):
  t=x['numeric']['target'];replacement='none' if not sub else '(some ('+L.q(sub['key'])+', (← run'+ident(by[sub['parent']])+' rows none)))'
  s+=f' let p{i} ← run{ident(x)} rows {replacement}\n let r{i} ← probe p{i} (← foldPair (← loadRows rows {L.q(t["quantity"])} {L.q(t["unit"])}))\n'
  outputs.append('r'+str(i))
 s+=' return .array ['+','.join(outputs)+']\n\n'
 s+='''set_option maxRecDepth 8000
def main (args : List String) : IO Unit := do
 let [path] := args | throw (IO.userError "expected CODATA file")
 let bytes ← IO.FS.readBinFile path
 let .ok snap := HostilePackage.snapshotFromFiles "review" (some []) (some []) | throw (IO.userError "snapshot")
 reportValue (controls bytes)
'''
 for x in xs:
  for j,g in enumerate(x['generations']):
   call=ns(x)+'.validate bytes '+' '.join(L.q(g[k]) for k in ['seal','host','implementation'])
   s+=' reportValue (('+call+' snap snap).map (fun v => v.value))\n'
   if not j:
    s+=' match '+call.replace('.validate bytes ','.validate (bytes.push 0) ')+' snap snap with\n | .ok _ => throw (IO.userError "changed source accepted")\n | .error _ => pure ()\n'
    s+=' match '+call+' snap { snap with rootIdentity := "changed" } with\n | .ok _ => throw (IO.userError "changed protected tree accepted")\n | .error _ => pure ()\n'
 return s

def evidence():
 for name in ['remaining_sources.py','remaining-evidence.json','remaining-map.json','interval-links.json']:yield here/name
 for x in L.read('remaining-evidence.json')['rows']:
  yield L.root/mapping[x['id']]['module']
  for p in x['historical_files']:yield L.root/p
def outcomes(data):
 result=[]
 for n in [x['numeric'] for x in numerics(data)]+substitutions(data):
  pair=[dict(numerator=z.numerator,denominator=z.denominator) for z in map(F,n['predicted'])]
  result.append(dict(predicted=pair,overlap=n.get('overlap',True)))
 return result
def describe(item,payload):
 # Show what this payload actually returned. Attach historical wording only
 # when every field matches the registered empirical payload.
 flag=payload.get('passed')
 if type(flag) is not bool:raise ValueError('Missing Boolean decision')
 verified=L.identity(payload)==item['registered_payload']
 if verified:
  assert flag is item['registered_pass']
  assert payload['measurements']==[z['message'] for z in item['lines']]
 return dict(returned_pass=flag,verified=verified,registered_lines=item['lines'] if verified else [])
def verify(raw,versions,rows):
 if not __debug__:raise RuntimeError('Assertions required')
 data=build(raw,versions,rows);assert data==L.read('remaining-evidence.json')
 assert substitutions(data)==L.read('interval-links.json')
 assert proofs(data)==(here/'IntervalChecks.lean').read_text()
 assert driver(data)==(here/'IntervalReplay.lean').read_text()
 assert len(numerics(data))==13 and len(outcomes(data))==17
 lines=[z for x in data['rows'] for z in x['lines']]
 assert len(lines)==349 and sum(z['fixed'] for z in lines)==310
 assert all(z['lean_literal_line'] for z in lines if z['fixed'])
 assert not any(x['missing'] for x in data['rows'])
 assert sum(len(x['generations']) for x in data['rows'])==72
 flagged=[x for x in data['rows'] if x['flagged']]
 assert len(flagged)==7 and sum(len(x['lines']) for x in flagged)==37
 for x in flagged:
  assert all(z['fixed'] for z in x['lines']) and 'empirical' in x['returned_pass']
  s=(L.root/mapping[x['id']]['module']).read_text()
  assert 'let passed := formal && empirical' in s and 'let measurements := [' in s
  assert json.loads(re.search(r'let measurements := (\[.*\])',s)[1])==[z['message'] for z in x['lines']]
 changed=0
 for x in data['rows']:
  payload=json.loads(raw('claims/'+x['id']+'/empirical_validation.json'))
  assert payload.pop('claim_id')==x['id'] and describe(x,payload)['verified']
  for key in ['passed','measurements','measurement_receipt_hash','validated_seal_hash']:
   altered=copy.deepcopy(payload)
   if key=='passed':altered[key]=False
   elif key=='measurements':altered[key][0]+=' changed'
   else:altered[key]+='x'
   status=describe(x,altered)
   assert not status['verified'] and not status['registered_lines']
   if key=='passed':assert status['returned_pass'] is False
   changed+=1
 assert changed==232
 print('232 changed payloads kept separate from the registered result')
 print('58 alternate formats traced, 310 literal lines matched in Lean, 26 exact interval receipt payloads reconstructed')
def replay(raw,lean,tmp):
 data=L.read('remaining-evidence.json')
 source=raw(data['snapshot']);assert digest(source)==data['snapshot_hash']
 path=tmp/'interval-source.txt';path.write_bytes(source)
 audit=here/'IntervalChecks.lean'
 names=re.findall(r'^#print axioms (\S+)',audit.read_text(),re.M)
 assert len(names)==18
 assert lean(audit).decode().splitlines()==["'"+n+"' does not depend on any axioms" for n in names]
 expected=[outcomes(data)]
 with zipfile.ZipFile(io.BytesIO(raw(L.read('versions.json')['archive']))) as old:
  for x in numerics(data):
   p='claims/'+x['id']+'/empirical_validation.json'
   for r in [json.loads(old.read(p)),json.loads(raw(p))]:
    assert r.pop('claim_id')==x['id']
    expected.append(r)
 actual=[json.loads(z) for z in lean('--run',here/'IntervalReplay.lean',path).splitlines()]
 assert len(actual)==len(expected)==27
 for i,(a,b) in enumerate(zip(actual,expected)):
  if L.identity(a)!=L.identity(b):raise ValueError('Interval replay differs at output '+str(i))
 print('18 axiom queries, 17 interval probes and 26 complete validation records matched')
