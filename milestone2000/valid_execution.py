from pathlib import Path
import ast,json
out=Path('SFT/MathematicsTranslation')
def load(name):return (out/(name+'.lean')).read_text()
def save(name,text):(out/(name+'.lean')).write_text(text)
src=Path('milestone1500/pinned')
def mapping(family):
 path=src/'sft/mathematics'/(family+'_external_v1.py')
 return {a.value for a in ast.walk(ast.parse(path.read_text())) if isinstance(a,ast.Constant) and isinstance(a.value,str)}
old=mapping('linear_001_014');new=mapping('valid_001_012')
s=load('LinearExternal').replace('Linear','Validation')
for k in ('REGISTRY_HASH','VECTOR_HASH','REGISTRY','VECTOR'):
 a,b=[json.loads(Path(f'milestone2000/review/{i}-source.json').read_text())['constants'][k] for i in (1751,1969)]
 s=s.replace(a,b)
for a,b in [('linear-observation','validation-observation'),('mathematics-linear-observer-v1','mathematics-valid-observer-v1'),('complete-linear-','complete-valid-'),('LINEAR','VALID')]:s=s.replace(a,b)
for prefix in ['Reject if','all scalars are']:
 a=next(v for v in old if v.startswith(prefix));b=next(v for v in new if v.startswith('Reject if' if prefix=='Reject if' else 'the complete pre-validation Mathematics reconciliation supplies every receipt, outcome class, source and boundary record exactly once; no favorable-only selection or duplicate coverage enters'))
 assert a in s;s=s.replace(a,b)
save('ValidationExternal',s)
v=ast.parse((src/'generated/mathematics/valid_001_012_validator_v1.py').read_text())
rels=ast.literal_eval(next(t.value for t in v.body if isinstance(t,ast.Assign) and t.targets[0].id=='REL'))
axes=next(n.value for n in next(n for n in v.body if isinstance(n,ast.FunctionDef) and n.name=='surface').body if isinstance(n,ast.Assign))
s='''import SFT.MathematicsTranslation.ValidationObservations
import SFT.Chemistry.HandoffSource
namespace SFT.MathematicsTranslation.ValidationIndependent
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource Validation

def witness := Validation.independentWitness
'''
s+='\ndef relations : List String := '+json.dumps(rels)+'\n'
s+='def axes (relation : String) : List (String × String) := ['+', '.join('('+json.dumps(a.value)+','+(json.dumps(b.value) if isinstance(b,ast.Constant) else 'relation')+')' for a,b in (p.elts for p in axes.elts))+']\n'
t=load('LinearIndependent');s+=t[t.index('def surface'):].replace(' if i > 6 then throw "outside the first six linear entries of this edition"\n','').replace('LinearIndependent','ValidationIndependent').replace('complete_linear_witness','complete_validation_witness')
save('ValidationIndependent',s)
save('ValidationExecution',load('LinearRemainingExecution').replace('LinearRemaining','Validation').replace('LinearExternal','ValidationExternal').replace('Linear.empirical','Validation.empirical'))
