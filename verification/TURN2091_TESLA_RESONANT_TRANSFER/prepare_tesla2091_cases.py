from pathlib import Path
from fractions import Fraction
from itertools import product
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((w/'pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.tesla_resonance_family_law_v1 import exact_positive_part,resonant_transfer_ledger,connected_path_reach
positive=[['fraction',n,d]for n,d in [(1,2),(1,3),(1,6),(1,4),(3,2),(2,1),(7,5)]]
values=positive+[['fraction',0,1],['fraction',-1,2]]+[['other',v]for v in [0,1,True,False,0.5,'1/2',None]]
cases=[['reach',n]for n in list(range(-3,257))+[True,False]]+[['part',v]for v in values]+[['ledger',*vs]for vs in product(positive,repeat=3)]
for i in range(3):
 for v in values:
  vs=positive[:3].copy();vs[i]=v;cases.append(['ledger',*vs])
def decode(v):return Fraction(v[1],v[2])if v[0]=='fraction'else v[1]
def encode(v):
 if isinstance(v,Fraction):return [v.numerator,v.denominator]
 if isinstance(v,dict):return {k:encode(x)for k,x in v.items()}
 if isinstance(v,tuple):return list(v)
 return v
outputs=[]
for row in cases:
 try:
  result=connected_path_reach(row[1])if row[0]=='reach'else exact_positive_part(decode(row[1]))if row[0]=='part'else resonant_transfer_ledger(*(decode(x)for x in row[1:]))
  outputs.append({'ok':encode(result)})
 except Exception as e:outputs.append({'error':str(e)})
(w/'tesla2091_cases_input.json').write_text(json.dumps(cases));(w/'tesla2091_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original reach/positive-part/ledger outcomes')
