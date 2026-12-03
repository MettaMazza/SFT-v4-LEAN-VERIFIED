from pathlib import Path
import sys,json,itertools
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import PolymerGraph
from sft.engine.exact import HeldLabel,PositiveCount
from sft.claim_evidence import EMPTY_ONE
cases=[]
for n in range(1,5):
 edges=list(itertools.combinations(range(1,n+1),2));sets=[[i+1 for i in range(n)if bits>>i&1]for bits in range(1<<n)]
 boundaries=[(a,b)for a in sets for b in sets if a and b and not(set(a)&set(b))]+[([],[]),([1],[1]),([],[1]),([n+1],[1]),([1,1],[n,n])]
 for bits in range(1<<len(edges)):
  chosen=[list(e)for i,e in enumerate(edges)if bits>>i&1]
  for a,b in boundaries:cases.append(dict(n=n,edges=chosen,inlet=a,outlet=b))
cases.append(dict(n=6,edges=[[1,2],[2,3],[3,4],[2,5],[3,6]],inlet=[1],outlet=[5]))
out=[]
for x in cases:
 try:
  g=PolymerGraph(tuple(HeldLabel('polymer-monomer',str(i+1))for i in range(x['n'])),tuple((PositiveCount(a),PositiveCount(b))for a,b in x['edges']));label,part=g.finite_gel_certificate(tuple(PositiveCount(n)for n in x['inlet']),tuple(PositiveCount(n)for n in x['outlet']));out.append({'label':[label.family,label.label],'component':None if part==EMPTY_ONE else part})
 except Exception as e:out.append({'error':str(e)})
(w/'polymer2083_cases_input.json').write_text(json.dumps(cases));(w/'polymer2083_cases_expected.json').write_text(json.dumps(out));print(len(cases),'original finite-boundary outputs')
