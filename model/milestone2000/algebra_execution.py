from pathlib import Path
import ast,json
out=Path('SFT/MathematicsTranslation')
def load(name):return (out/(name+'.lean')).read_text()
def save(name,text):(out/(name+'.lean')).write_text(text)
src=Path('milestone1500/pinned')
def mapping(family):
 path=src/'sft/mathematics'/(family+'_external_v1.py')
 return {a.value for a in ast.walk(ast.parse(path.read_text())) if isinstance(a,ast.Constant) and isinstance(a.value,str)}
old=mapping('linear_001_014');new=mapping('alg_001_016')
s=load('LinearExternal').replace('Linear','Algebra')
for k in ('REGISTRY_HASH','VECTOR_HASH','REGISTRY','VECTOR'):
 a,b=[json.loads(Path(f'milestone2000/review/{i}-source.json').read_text())['constants'][k] for i in (1751,1759)]
 s=s.replace(a,b)
for a,b in [('linear-observation','algebra-observation'),('mathematics-linear-observer-v1','mathematics-algebra-observer-v1'),('complete-linear-','complete-alg-'),('LINEAR','ALG')]:s=s.replace(a,b)
for prefix in ['Reject if','all scalars are']:
 a=next(v for v in old if v.startswith(prefix));b=next(v for v in new if v.startswith('Reject if' if prefix=='Reject if' else 'complete finite operation enumeration'))
 assert a in s;s=s.replace(a,b)
save('AlgebraExternal',s)
v=ast.parse((src/'generated/mathematics/alg_001_016_validator_v1.py').read_text())
rels=ast.literal_eval(next(t.value for t in v.body if isinstance(t,ast.Assign) and t.targets[0].id=='REL'))
axes=next(n.value for n in next(n for n in v.body if isinstance(n,ast.FunctionDef) and n.name=='surface').body if isinstance(n,ast.Assign))
s='''import SFT.MathematicsTranslation.AlgebraObservations
import SFT.Chemistry.HandoffSource
namespace SFT.MathematicsTranslation.AlgebraIndependent
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource Algebra

inductive Tree where
 | leaf (n : Nat)
 | pair (l r : Tree)
def flatten : Tree → List Nat
 | .leaf n => [n]
 | .pair l r => flatten l ++ flatten r
def witness : Nat → Bool
 | 5 => (permutations carrier).eraseDups.length == 6
 | 6 => (cosets 4 2).length == 2
 | 7 => triples (List.range 3) (leftDist 3)
 | 12 => (cosets 6 3).length == 3
 | 13 => ([2,2] : List Nat).reverse == [2,2] && add [1,0].reverse [1,0] == [1,1]
 | 16 =>
   let l := flatten (.pair (.pair (.leaf 1) (.leaf 2)) (.pair (.leaf 3) (.leaf 4)))
   let r := flatten (.pair (.leaf 1) (.pair (.leaf 2) (.pair (.leaf 3) (.leaf 4))))
   l == r && r == [1,2,3,4]
 | i => observation i
'''
s+='\ndef relations : List String := '+json.dumps(rels)+'\n'
s+='def axes (relation : String) : List (String × String) := ['+', '.join('('+json.dumps(a.value)+','+(json.dumps(b.value) if isinstance(b,ast.Constant) else 'relation')+')' for a,b in (p.elts for p in axes.elts))+']\n'
t=load('LinearIndependent');s+=t[t.index('def surface'):].replace(' if i > 6 then throw "outside the first six linear entries of this edition"\n','').replace('LinearIndependent','AlgebraIndependent').replace('complete_linear_witness','complete_algebra_witness')
save('AlgebraIndependent',s)
save('AlgebraExecution',load('LinearRemainingExecution').replace('LinearRemaining','Algebra').replace('LinearExternal','AlgebraExternal').replace('Linear.empirical','Algebra.empirical'))
