from pathlib import Path
from fractions import Fraction
from itertools import product
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.physics;sft.physics.__path__=[str((w/'pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)
from sft.physics.vacuum_inertia_drive_family_law_v1 import positive_part,positive_count,local_resonant_drive,live_phase_trace
parts=[['fraction',n,d]for d in range(1,13)for n in range(1,d+1)]
invalid=[['fraction',0,1],['fraction',-1,2],['fraction',3,2]]+[['other',v]for v in [0,1,True,False,0.5,'1/2',None]]
counts=list(range(-2,17))+[True,False]
cases=[['part',p]for p in parts+invalid]+[['count',n]for n in counts]+[['drive',a,b]for a,b in product(parts[::5]+invalid,repeat=2)]+[['trace',p,n]for p,n in product(parts[::7]+invalid,counts)]
def decode(v):return Fraction(v[1],v[2])if v[0]=='fraction'else v[1]
def encode(v):
 if isinstance(v,Fraction):return [v.numerator,v.denominator]
 if isinstance(v,dict):return {k:encode(x)for k,x in v.items()}
 if isinstance(v,tuple):return [encode(x)for x in v]
 return v
outputs=[]
for row in cases:
 try:
  if row[0]=='part':v=positive_part(decode(row[1]))
  elif row[0]=='count':v=positive_count(row[1])
  elif row[0]=='drive':v=local_resonant_drive(decode(row[1]),decode(row[2]))
  else:v=live_phase_trace(decode(row[1]),row[2])
  outputs.append({'ok':encode(v)})
 except Exception as e:outputs.append({'error':str(e)})
(w/'vacuum2094_cases_input.json').write_text(json.dumps(cases));(w/'vacuum2094_cases_expected.json').write_text(json.dumps(outputs));print(len(cases),'original exact domain, guards, drive and finite trace cases')
