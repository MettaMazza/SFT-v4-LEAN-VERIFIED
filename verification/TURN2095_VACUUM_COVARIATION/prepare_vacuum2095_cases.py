from pathlib import Path
from fractions import Fraction
from itertools import product
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((w/'pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.vacuum_inertia_drive_family_law_v1 import vacuum_inertia_pair,covariation_record
parts=[['fraction',n,d]for d in range(1,13)for n in range(1,d+1)]
invalid=[['fraction',0,1],['fraction',-1,2],['fraction',3,2]]+[['other',v]for v in [0,1,True,False,0.5,'1/2',None]]
cases=[['pair',p]for p in parts+invalid]+[['record',a,b]for a,b in product(parts[::3]+invalid,repeat=2)]
def decode(v):return Fraction(v[1],v[2])if v[0]=='fraction'else v[1]
def encode(v):
 if isinstance(v,Fraction):return [v.numerator,v.denominator]
 if isinstance(v,dict):return {k:encode(x)for k,x in v.items()}
 return v
outputs=[]
for row in cases:
 try:outputs.append({'ok':encode(vacuum_inertia_pair(decode(row[1]))if row[0]=='pair'else covariation_record(decode(row[1]),decode(row[2])))})
 except Exception as e:outputs.append({'error':str(e)})
(w/'vacuum2095_cases_input.json').write_text(json.dumps(cases));(w/'vacuum2095_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original exact pair and eight-field covariation cases')
