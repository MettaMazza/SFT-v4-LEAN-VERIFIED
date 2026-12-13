from pathlib import Path
import sys,json,copy,itertools,importlib.util
from fractions import Fraction
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));p=w/'pinned_nmr2019/sft/chemistry/nmr_spin_coupling_law_v1.py';sp=importlib.util.spec_from_file_location('coupling2022_original',p);m=importlib.util.module_from_spec(sp);sys.modules[sp.name]=m;sp.loader.exec_module(m)
from sft.engine.exact import HeldLabel,PositiveCount
from sft.claim_evidence import EMPTY_ONE,EmptyOne
from sft.engine.canonical import canonical_value
families={'carrier':'molecular-carrier','first':'nucleus-site','second':'nucleus-site','spin':'spin-relation','condition':'nmr-condition'}
def row(i):
 r={k:[v,k+'-a']for k,v in families.items()};r.update(position=i,path=2,first=['nucleus-site','site-'+str(i)],second=['nucleus-site','site-'+str(i+1)],spin=['spin-relation','preserving-hand'],magnitude=[7,2],uncertainty=[1,10]);return r
def magnitude(v):
 if v is None:return EMPTY_ONE
 if isinstance(v,dict):return EmptyOne(v['identity'])
 if isinstance(v,list):return Fraction(*v)
 return v
base=[row(1),row(2)];cases=[]
for n in range(5):cases.append(dict(kind='vector',rows=[row(i+1)for i in range(n)]))
for spin,mag,unc in itertools.product(['preserving-hand','alternating-hand','unresolved-hand','other'],[None,[7,2],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,[1,10],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad']):
 xs=copy.deepcopy(base);xs[0].update(spin=['spin-relation',spin],magnitude=mag,uncertainty=unc);cases.append(dict(kind='vector',rows=xs));cases.append(dict(kind='swap',rows=xs[:1]))
for key in families:
 xs=copy.deepcopy(base);xs[0][key][0]='wrong';cases.append(dict(kind='vector',rows=xs))
for key in ['carrier','condition']:
 xs=copy.deepcopy(base);xs[1][key][1]='changed';cases.append(dict(kind='vector',rows=xs))
for same,swap,path,spin in itertools.product([False,True],[False,True],[2,3],['preserving-hand','alternating-hand']):
 xs=copy.deepcopy(base);xs[1]['first']=xs[0]['first'];xs[1]['second']=xs[0]['first']if same else xs[0]['second'];xs[1]['path']=path;xs[1]['spin'][1]=spin
 if swap:xs[1]['first'],xs[1]['second']=xs[1]['second'],xs[1]['first']
 cases.append(dict(kind='vector',rows=xs))
for a,b in itertools.product([0,1,2,3],repeat=2):
 xs=copy.deepcopy(base);xs[0]['position']=a;xs[1]['position']=b;cases.append(dict(kind='vector',rows=xs))
for path in [0,1,2,3]:
 xs=copy.deepcopy(base);xs[0]['path']=path;cases.append(dict(kind='vector',rows=xs))
def run(case):
 try:
  rows=tuple(m.NMRScalarCouplingRecord(*(HeldLabel(*x[k])for k in ['carrier','first','second','spin']),PositiveCount(x['path']),HeldLabel(*x['condition']),PositiveCount(x['position']),magnitude(x['magnitude']),magnitude(x['uncertainty']))for x in case['rows'])
  out=m.site_swap_preserves_coupling(rows[0])if case['kind']=='swap'else m.complete_coupling_vector(rows)
  return {'ok':canonical_value(out)}
 except Exception as e:return {'error':str(e)}
assert all(v for _,_,v in m.OPERATIONAL_WITNESSES)
(w/'nmrcoupling2022_core_inputs.json').write_text(json.dumps(cases));(w/'nmrcoupling2022_core_expected.json').write_text(json.dumps(list(map(run,cases)),indent=2)+'\n');print(len(cases),'source cases')
