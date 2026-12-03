from pathlib import Path
import sys,json,copy,itertools,importlib.util
from fractions import Fraction
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()))
p=w/'pinned_nmr2019/sft/chemistry/nmr_chemical_shift_law_v1.py';sp=importlib.util.spec_from_file_location('nmr2019_original',p);m=importlib.util.module_from_spec(sp);sys.modules[sp.name]=m;sp.loader.exec_module(m)
from sft.engine.exact import HeldLabel,PositiveCount
from sft.claim_evidence import EMPTY_ONE,EmptyOne
from sft.engine.canonical import canonical_value
families={'carrier':'molecular-carrier','nucleus':'nmr-nucleus','site':'nuclear-site','reference':'nmr-reference','solvent':'solvent','condition':'nmr-condition','side':'chemical-shift-side'}
def row(i):
 r={k:[v,k+'-a']for k,v in families.items()};r.update(position=i,site=['nuclear-site','site-'+str(i)],side=['chemical-shift-side','higher-frequency'],magnitude=[1,1000],uncertainty=[1,10000]);return r
def magnitude(v):
 if v is None:return EMPTY_ONE
 if isinstance(v,dict):return EmptyOne(v['identity'])
 if isinstance(v,list):return Fraction(*v)
 return v
base=[row(1),row(2)];cases=[]
values=[[-2,1],[-1,3],[0,1],[1,3],[1,1],[2,3],[2,1],[1000,1],[1001,1]]
for a,b in itertools.product(values,repeat=2):cases.append(dict(kind='relation',sample=a,reference=b))
for n in [0,1,2,3,4]:cases.append(dict(kind='vector',rows=[row(i+1)for i in range(n)]))
for side,mag,unc in itertools.product(['higher-frequency','lower-frequency','coincident','other'],[None,[1,1000],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,[1,10000],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad']):
 xs=copy.deepcopy(base);xs[0].update(side=['chemical-shift-side',side],magnitude=mag,uncertainty=unc);cases.append(dict(kind='vector',rows=xs))
for key in families:
 xs=copy.deepcopy(base);xs[0][key][0]='wrong';cases.append(dict(kind='vector',rows=xs))
for key in ['carrier','reference','solvent','condition','site','nucleus']:
 xs=copy.deepcopy(base);xs[1][key][1]=xs[0][key][1] if key in ['site','nucleus']else 'changed';cases.append(dict(kind='vector',rows=xs))
for a,b in itertools.product([1,2,3],repeat=2):
 xs=copy.deepcopy(base);xs[0]['position']=a;xs[1]['position']=b;cases.append(dict(kind='vector',rows=xs))
def run(case):
 try:
  if case['kind']=='relation':out=m.exact_shift_relation(Fraction(*case['sample']),Fraction(*case['reference']))
  else:
   rows=tuple(m.NMRShiftRecord(*(HeldLabel(*x[k])for k in ['carrier','nucleus','site','reference','solvent','condition']),PositiveCount(x['position']),HeldLabel(*x['side']),magnitude(x['magnitude']),magnitude(x['uncertainty']))for x in case['rows']);out=m.complete_shift_vector(rows)
  return {'ok':canonical_value(out)}
 except Exception as e:return {'error':str(e)}
assert all(v for _,_,v in m.OPERATIONAL_WITNESSES)
(w/'nmr2019_core_inputs.json').write_text(json.dumps(cases));(w/'nmr2019_core_expected.json').write_text(json.dumps(list(map(run,cases)),indent=2)+'\n');print(len(cases),'source cases')
