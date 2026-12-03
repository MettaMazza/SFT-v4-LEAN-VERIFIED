from pathlib import Path
import sys,json,itertools
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import PolymerTransition,PolymerNetwork
from sft.engine.exact import PositiveCount
cases=[]
def add(states,edges,source,terminal):cases.append(dict(states=states,transitions=edges,source=source,terminal=terminal))
for n in [1,2,3]:
 states=[chr(97+i)for i in range(n)];pairs=list(itertools.product(states,states))
 for bits in range(1<<len(pairs)):
  edges=[[a,b,'op'+str(i),[]]for i,(a,b)in enumerate(pairs)if bits>>i&1]
  for a,b in itertools.product(states,states):add(states,edges,a,b)
for states,edges in [(['a','b'],[['a','b','x',[]],['a','b','x',[]]]),(['a','b'],[['a','b','z',[]],['a','b','a',[]]]),(['','a'],[]),(['α','β','終'],[['α','β','延',[]],['β','終','終',[]],['α','終','α',[]]])]:
 for a,b in itertools.product(states,states):add(states,edges,a,b)
for states,edges,a,b in [([],[],'a','a'),(['a','a'],[],'a','a'),(['a'],[['a','b','x',[]]],'a','a'),(['a'],[],'outside','a'),(['a'],[],'a','outside')]:add(states,edges,a,b)
for a,b,o,d in [('', 'b','x',[]),('a','','x',[]),('a','b','',[]),('a','b','x',[['carrier','forbidden',1]]),('a','b','custom',[['','retained',1],['x','joined',2],['x','released',3],['x','transferred',4]])]:add(['a','b'],[[a,b,o,d]],'a','b')
states=['inactive','active','grown','transferred','terminal'];edges=[[states[i],states[i+1],op,[]]for i,op in enumerate(['initiation','propagation','transfer','termination'])];add(states,edges,states[0],states[-1])
out=[]
for x in cases:
 try:
  ts=tuple(PolymerTransition(a,b,o,tuple((label,hand,PositiveCount(n))for label,hand,n in d))for a,b,o,d in x['transitions']);g=PolymerNetwork(tuple(x['states']),ts);out.append(dict(paths=g.paths(x['source'],x['terminal']),operations=g.operation_support()))
 except Exception as e:out.append(dict(error=str(e)))
(w/'polymer2079_cases_input.json').write_text(json.dumps(cases,ensure_ascii=False));(w/'polymer2079_cases_expected.json').write_text(json.dumps(out,ensure_ascii=False));print('Generated',len(cases),'complete original outputs')
