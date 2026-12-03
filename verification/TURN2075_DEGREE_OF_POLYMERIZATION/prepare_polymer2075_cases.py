from pathlib import Path
from fractions import Fraction
import sys,itertools,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_laws_v1 import degree_of_polymerization
from sft.claim_evidence import EMPTY_ONE
values=[[n,d]for n in [-3,0,1,2,5,17,58,104,6960]for d in [1,2,7]]
cases=[[a,b,c]for a,b,c in itertools.product(values,values,[None,[-1,1],[0,1],[1,1],[5,7],[58,1],[6960,1]])]
cases += [[[1042,1],[104,1],[2,1]],[[522,1],[104,1],[2,1]]]
out=[]
for a,b,c in cases:
 try:
  q=degree_of_polymerization(Fraction(*a),Fraction(*b),EMPTY_ONE if c is None else Fraction(*c));out.append({'ok':[q.numerator,q.denominator]})
 except Exception as e:out.append({'error':str(e)})
(w/'polymer2075_cases_input.json').write_text(json.dumps(cases));(w/'polymer2075_cases_expected.json').write_text(json.dumps(out));print('Generated',len(cases),'original exact rational and guard outcomes')
