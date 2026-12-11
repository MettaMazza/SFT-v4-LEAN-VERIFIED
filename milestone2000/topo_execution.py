from pathlib import Path
import ast,json
out=Path('SFT/MathematicsTranslation')
def load(name):return (out/(name+'.lean')).read_text()
def save(name,text):(out/(name+'.lean')).write_text(text)
src=Path('milestone1500/pinned')
def mapping(family):
 path=src/'sft/mathematics'/(family+'_external_v1.py')
 return {a.value for a in ast.walk(ast.parse(path.read_text())) if isinstance(a,ast.Constant) and isinstance(a.value,str)}
old=mapping('linear_001_014');new=mapping('topo_001_014')
s=load('LinearExternal').replace('Linear','Topology')
for k in ('REGISTRY_HASH','VECTOR_HASH','REGISTRY','VECTOR'):
 a,b=[json.loads(Path(f'milestone2000/review/{i}-source.json').read_text())['constants'][k] for i in (1751,1803)]
 s=s.replace(a,b)
for a,b in [('linear-observation','topo-observation'),('mathematics-linear-observer-v1','mathematics-topo-observer-v1'),('complete-linear-','complete-topo-'),('LINEAR','TOPO')]:s=s.replace(a,b)
for prefix in ['Reject if','all scalars are']:
 a=next(v for v in old if v.startswith(prefix));b=next(v for v in new if v.startswith('Reject if' if prefix=='Reject if' else 'complete deterministic topology enumeration supplies the observation; no fitted invariant, imported continuum or opaque solver enters'))
 assert a in s;s=s.replace(a,b)
save('TopologyExternal',s)
v=ast.parse((src/'generated/mathematics/topo_001_014_validator_v1.py').read_text())
rels=ast.literal_eval(next(t.value for t in v.body if isinstance(t,ast.Assign) and t.targets[0].id=='REL'))
axes=next(n.value for n in next(n for n in v.body if isinstance(n,ast.FunctionDef) and n.name=='surface').body if isinstance(n,ast.Assign))
s='''import SFT.MathematicsTranslation.TopologyObservations
import SFT.Chemistry.HandoffSource
namespace SFT.MathematicsTranslation.TopologyIndependent
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource Topology

def witness := Topology.independentWitness
'''
s+='\ndef relations : List String := '+json.dumps(rels)+'\n'
s+='def axes (relation : String) : List (String × String) := ['+', '.join('('+json.dumps(a.value)+','+(json.dumps(b.value) if isinstance(b,ast.Constant) else 'relation')+')' for a,b in (p.elts for p in axes.elts))+']\n'
t=load('LinearIndependent');s+=t[t.index('def surface'):].replace(' if i > 6 then throw "outside the first six linear entries of this edition"\n','').replace('LinearIndependent','TopologyIndependent').replace('complete_linear_witness','complete_topology_witness')
save('TopologyIndependent',s)
save('TopologyExecution',load('LinearRemainingExecution').replace('LinearRemaining','Topology').replace('LinearExternal','TopologyExternal').replace('Linear.empirical','Topology.empirical'))
