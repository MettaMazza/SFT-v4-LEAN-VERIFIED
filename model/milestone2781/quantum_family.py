"""Bind the quantum families with the same source interface to their own operations and validator."""
from pathlib import Path as P
import ast,json,re,sys
from collections import Counter
d=P('milestone2781');o=P('SFT/MathematicsTranslation');pin=P('milestone1500/pinned')
read=lambda p:json.loads(p.read_bytes())
q=lambda x:json.dumps(x,ensure_ascii=False)
start,end=map(int,sys.argv[1:3]);tag=sys.argv[3];sample=read(d/'review'/f'{start}-source.json')
base=sample['base'];family=base.split('_')[0].upper();num=end-start+1
law=ast.parse((pin/'sft/quantum_computation'/(base+'_laws_v1.py')).read_text())
def vals(t):return {n.targets[0].id:n.value for n in t.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
def fun(t,k):return next(n for n in t.body if isinstance(n,ast.FunctionDef) and n.name==k)
v=vals(law);defs=ast.literal_eval(v['DEFINITIONS']);assert len(defs)==num
axes=[tuple(r.args) for r in fun(law,'dimensions').body[0].value.elts]
def as_str(x):return x.value if isinstance(x,ast.Constant) else None
def save(p,s):
 if p.exists() and p.read_text()==s:return
 if p.suffix=='.lean':assert not (P('milestone1500/checks')/(p.stem+'.json')).exists(),p
 p.write_text(s)
common=(o/'ReversibleQuantumFormsCommon.lean').read_text().replace('ReversibleQuantumForms',tag+'Forms').replace('ReversibleObservations',tag+'Operations')
a=common.index('[\n');b=common.index(']\n',a)+1
def axis(k,r,g):
 k=k.value;r=r.value;g=as_str(g)
 return '  binaryDimension '+' '.join([q(k),q(f'Which {k} coordinate preserves the quantum obligation?'),q(r),q(r+f' removes the required exact {k} structure.'),q(g) if g else 'relation',q(g+f' retains the required exact {k} structure.') if g else '(relation ++ '+q(f' retains the required exact {k} structure.')+')'])
common=common[:a]+'[\n'+',\n'.join(axis(*row) for row in axes)+']'+common[b:]
save(o/(tag+'FormsCommon.lean'),common)
vt=ast.parse((pin/sample['validator']).read_text());rel=ast.literal_eval(vals(vt)['RELATIONS'])
s=(o/'ReversibleIndependent.lean').read_text().replace('ReversibleIndependent',tag+'Independent').replace('ReversibleWitnesses',tag+'Witnesses')
rows=next(n.value for n in fun(vt,'surface' if family in ('VALID','HAND') else 'generated_surface').body if isinstance(n,ast.Assign) and isinstance(n.value,ast.Tuple))
ck=next(k.value for n in ast.walk(vt) if isinstance(n,ast.Dict) for k in n.keys if isinstance(k,ast.Constant) and str(k.value).endswith('_witness'))
s=s[:s.index('def relations')]+'def relations : List String := '+q(rel)+'\ndef axes (relation : String) : List (String × String) := ['+', '.join('('+q(a.value)+','+(q(b.value) if isinstance(b,ast.Constant) else 'relation')+')' for a,b in [r.elts for r in rows.elts])+']\ndef witness := '+tag+'Witnesses.component relations\n'+s[s.index('def surface'):]
save(o/(tag+'Independent.lean'),s.replace('reversible_computation_witness',ck))
ref=read(P('milestone2500/review/2489-source.json'))
extfile=next(x['path'] for x in sample['manifest'] if base+'_external_v' in x['path'])
ext=ast.parse((pin/extfile).read_text())
source_literals=[n.value for n in ast.walk(ext) if isinstance(n,ast.Constant) and isinstance(n.value,str)]
s=(o/'ReversibleExternal.lean').read_text()
for k,value in ref['constants'].items():s=s.replace(value,sample['constants'][k])
def get(prefix):return next(x for x in source_literals if x.startswith(prefix))
observer=next(n.value.args[0].elts[0].value for n in ast.walk(ext) if isinstance(n,ast.keyword) and n.arg=='comparison_implementation_identity_hash')
measure=next(n.value for n in ast.walk(ext) if isinstance(n,ast.Assign) and getattr(n.targets[0],'id','')=='measurements')
s=s.replace('quantum-computation-revx-observer-v1',observer).replace('ReversibleExternal',tag+'External').replace('ReversibleQuantumForms',tag+'Forms').replace('REVX',family).replace('revx-',family.lower()+'-')
s=re.sub(r'def falsification := .*','def falsification := '+q(get('Reject if')),s)
s=s.replace('exact reversible execution: ',measure.elts[1].left.value).replace('complete reversible-computation custody: ',measure.elts[2].values[0].value)
s=re.sub(r'"complete finite forward and inverse traces supply the observation;[^"]+"',q(measure.elts[3].value),s)
regmap=next(n for n in ast.walk(fun(ext,'experiment_registration')) if isinstance(n,ast.Dict))
label=next(v for k,v in zip(regmap.keys,regmap.values) if k.value=='expected_label')
left,number,right=label.values
s=re.sub(r'def expectedLabel .*', 'def expectedLabel (s : Spec) := '+q(left.value)+' ++ number s ++ '+q(right.value),s)
instruction=next(n for n in ast.walk(fun(ext,'program_document')) if isinstance(n,ast.Dict) and any(getattr(v,'value',None)=='label' for v in n.values))
args=next(v for k,v in zip(instruction.keys,instruction.values) if k.value=='arguments')
s=s.replace(q(family.lower()+'-execution')+',expectedLabel s',q(args.elts[0].value)+',expectedLabel s')
s=s.replace(' records; all rows preserved',measure.elts[2].values[-1].value)
save(o/(tag+'External.lean'),s)
s=(o/'ReversibleExecution.lean').read_text()
for a,b in [('ReversibleExecution',tag+'Execution'),('ReversibleQuantumForms',tag+'Forms'),('ReversibleExternal',tag+'External'),('ReversibleIndependent',tag+'Independent')]:s=s.replace(a,b)
save(o/(tag+'Execution.lean'),s)
fields='claimId title statement dependencies generationRule grammarBoundary dimensions exactResult laws inductionBase inductionStep boundaryExclusions witnesses why derivation check limitations correspondenceTerms'.split()
args=fun(law,'make').body[-1].value.args
assert len(args)==len(fields)+1 and args[1].value==family
def literal(t):
 if isinstance(t,ast.Name):return env[t.id]
 if isinstance(t,ast.Constant):return t.value
 if isinstance(t,ast.JoinedStr):return ''.join(literal(x) for x in t.values)
 if isinstance(t,ast.FormattedValue):return literal(t.value)
 if isinstance(t,ast.Tuple):return [literal(x) for x in t.elts]
 if ast.unparse(t)=='title.lower()':return title.lower()
 raise ValueError(ast.unparse(t))
for i,(n,(cid,title,rel,st)) in enumerate(sorted(defs.items()),1):
 pos=start+i-1;reg=read(pin/'claims'/cid/'registration.json')
 assert read(d/'review'/f'{pos}-source.json')['id']==cid and reg['statement']==st
 env=dict(claim_id=cid,title=title,number=n,relation=rel,statement=st,dependencies=reg['dependencies'],observation=v['OBS'].values[i-1].elts[0].value,EXCLUSIONS=ast.literal_eval(v['EXCLUSIONS']))
 env.update(relation_name=rel,cid=cid,n=n,deps=reg['dependencies'])
 lines=[]
 for k,t in zip(fields,args[:1]+args[2:]):
  if k=='dimensions':value='dimensions '+q(rel)
  elif k=='witnesses':value='['+', '.join('⟨'+q(literal(w.args[0]))+','+q(literal(w.args[1]))+','+('observed' if ast.unparse(w.args[2])=='passed' else q(literal(w.args[2])))+'⟩' for w in t.elts)+']'
  else:value=q(literal(t))
  lines.append('  '+k+' := '+value)
 name=tag+'Forms'+n
 save(o/(name+'.lean'),f'import SFT.MathematicsTranslation.{tag}FormsCommon\nnamespace SFT.MathematicsTranslation.{tag}Forms.Entry{n}\ndef slug := "{family}"\ndef observed := {tag}Operations.observation {i}\ndef spec : LawSpec where\n'+'\n'.join(lines)+f'\ndef registrationData := empiricalRegistration spec\nend SFT.MathematicsTranslation.{tag}Forms.Entry{n}\n')
 s=(o/'ReversibleQuantumForms012Execution.lean').read_text().replace('ReversibleQuantumForms012',name).replace('ReversibleQuantumForms.Entry012',tag+'Forms.Entry'+n).replace('ReversibleIndependent.witness 12',tag+'Independent.witness '+str(i)).replace('ReversibleExecution',tag+'Execution').replace('binding2500','binding'+str(pos)).replace('Binding2500','Binding'+str(pos))
 a=s.index('  let cs : Coordinates');b=s.index('    exact Admitted.empty')
 cs=[(k.value,as_str(x) or rel) for k,_,x in axes]
 s=s[:a]+'  let cs : Coordinates := ['+', '.join('('+q(k)+','+q(val)+')' for k,val in cs)+']\n  have h : Admitted spec.dimensions cs := by\n    dsimp only [cs, spec, '+tag+'Forms.dimensions]\n'+''.join('    refine Admitted.step (c := ⟨'+q(val)+',true,'+q(val+' retains the required exact '+k+' structure.')+'⟩) rfl ?_\n' for k,val in cs)+s[b:]
 s=s.replace('reversible spec (by first | decide +kernel | cbv)', 'reversible spec (by simp only [spec, exactObservation]; first | decide +kernel | cbv)')
 save(o/(name+'Execution.lean'),s)
source=(d/'revx_record.py').read_text().replace('range(2501,2507)',f'range({start},{end+1})').replace('n=i-2488',f'n=i-{start-1}').replace('revx_001_018_laws',base+'_laws').replace('ReversibleQuantumForms',tag+'Forms').replace('ReversibleTailExecution.beginExecution',tag+'Execution.beginExecution')
identity=next(x.value for x in ast.walk(ast.parse((pin/next(x['path'] for x in sample['manifest'] if base+'_execution_v' in x['path'])).read_text())) if isinstance(x,ast.Constant) and isinstance(x.value,str) and 'independent-python/' in x.value)
source=source.replace('sft-quantum-computation-revx-001-018-independent-python/1',identity)
a=source.index("'ReversibleObservations',");b=source.index("'SourceAssembly'",a)
source=source[:a]+','.join(repr(tag+s) for s in ['Operations','Witnesses','FormsCommon','External','Independent','Execution'])+','+source[b:]
save(d/(family.lower()+'_record.py'),source)
