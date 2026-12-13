from pathlib import Path
import sys,json,itertools
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import PolymerGraph
from sft.engine.exact import HeldLabel,PositiveCount
cases=[]
for n in range(1,6):
 edges=list(itertools.combinations(range(1,n+1),2))
 for bits in range(1<<len(edges)):cases.append({'vertices':[['polymer-monomer',str(i)]for i in range(n)],'edges':[list(e)for i,e in enumerate(edges)if bits>>i&1]})
def add(labels,edges):cases.append({'vertices':labels,'edges':edges})
add([['other','same']]*3,[[1,2],[2,3]])
add([['polymer-monomer',str(i)]for i in range(6)],[[1,2],[2,3],[3,4],[2,5],[3,6]])
for n,edges in [(0,[]),(1,[[1,1]]),(1,[[1,2]]),(2,[[1,2],[2,1]]),(2,[[2,1],[1,2]]),(2,[[1,2],[1,2],[1,3]]),(2,[[2,1]])]:add([['p',str(i)]for i in range(n)],edges)
out=[]
for x in cases:
 try:
  g=PolymerGraph(tuple(HeldLabel(*v)for v in x['vertices']),tuple((PositiveCount(a),PositiveCount(b))for a,b in x['edges']));label=g.architecture();out.append({'degrees':g.degrees(),'components':g.components(),'architecture':[label.family,label.label]})
 except Exception as e:out.append({'error':str(e)})
(w/'polymer2082_cases_input.json').write_text(json.dumps(cases));(w/'polymer2082_cases_expected.json').write_text(json.dumps(out));print(len(cases),'original exact graph outputs')
