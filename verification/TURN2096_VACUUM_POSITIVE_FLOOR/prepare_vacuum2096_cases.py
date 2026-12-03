from pathlib import Path
from fractions import Fraction
from itertools import product
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((w/'pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.vacuum_inertia_drive_family_law_v1 import finite_depth_floor,bounded_driven_carrier
parts=[['fraction',n,d]for d in range(1,13)for n in range(1,d+1)]+[['fraction',1,32],['fraction',1,256]]
invalid=[['fraction',0,1],['fraction',-1,2],['fraction',3,2]]+[['other',v]for v in [0,1,True,False,0.5,'1/2',None]]
counts=list(range(-2,65))+[True,False]
cases=[['floor',n]for n in counts]+[['bound',a,n]for a,n in product(parts+invalid,[-1,0,1,2,3,4,8,16,32,64,True,False])]
def decode(v):return Fraction(v[1],v[2])if v[0]=='fraction'else v[1]
outputs=[]
for row in cases:
 try:
  v=finite_depth_floor(row[1])if row[0]=='floor'else bounded_driven_carrier(decode(row[1]),row[2]);outputs.append({'ok':[v.numerator,v.denominator]})
 except Exception as e:outputs.append({'error':str(e)})
(w/'vacuum2096_cases_input.json').write_text(json.dumps(cases));(w/'vacuum2096_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original exact floor and bounded-carrier cases')
