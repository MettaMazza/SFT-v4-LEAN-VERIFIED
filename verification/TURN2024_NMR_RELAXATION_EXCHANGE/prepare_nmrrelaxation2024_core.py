from pathlib import Path
import sys,json,copy,itertools,importlib.util
from fractions import Fraction
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));p=w/'pinned_nmr2019/sft/chemistry/nmr_relaxation_exchange_law_v1.py';sp=importlib.util.spec_from_file_location('relaxation2024_original',p);m=importlib.util.module_from_spec(sp);sys.modules[sp.name]=m;sp.loader.exec_module(m)
from sft.engine.exact import HeldLabel,PositiveCount
from sft.claim_evidence import EMPTY_ONE,EmptyOne
from sft.engine.canonical import canonical_value
families={'carrier':'molecular-carrier','site':'nucleus-site','process':'nmr-process','source':'molecular-state','destination':'molecular-state','condition':'nmr-condition','unit':'reported-unit','status':'measurement-status'}
def row(i):
 r={k:[v,k+'-a']for k,v in families.items()};r.update(position=i,site=['nucleus-site','site-'+str(i)],process=['nmr-process','longitudinal-relaxation'],status=['measurement-status','measured'],unit=['reported-unit','seconds'],magnitude=[3,2],uncertainty=[1,100]);return r
def magnitude(v):
 if v is None:return EMPTY_ONE
 if isinstance(v,dict):return EmptyOne(v['identity'])
 if isinstance(v,list):return Fraction(*v)
 return v
base=[row(1),row(2)];cases=[]
for n in range(5):cases.append(dict(kind='vector',rows=[row(i+1)for i in range(n)]))
for process,status,mag,unc in itertools.product(['longitudinal-relaxation','transverse-relaxation','rotating-frame-relaxation','hydrogen-exchange','other'],['measured','bounded','unavailable','unresolved','other'],[None,[3,2],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,[1,100],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad']):
 xs=copy.deepcopy(base);xs[0].update(process=['nmr-process',process],status=['measurement-status',status],magnitude=mag,uncertainty=unc);cases.append(dict(kind='vector',rows=xs))
for key in families:
 xs=copy.deepcopy(base);xs[0][key][0]='wrong';cases.append(dict(kind='vector',rows=xs))
for key in ['carrier','condition']:
 xs=copy.deepcopy(base);xs[1][key][1]='changed';cases.append(dict(kind='vector',rows=xs))
for changed in ['none','process','source','destination','unit','status']:
 xs=copy.deepcopy(base);xs[1]['site']=xs[0]['site']
 if changed!='none':xs[1][changed][1]={'process':'hydrogen-exchange','status':'bounded'}.get(changed,'changed')
 cases.append(dict(kind='vector',rows=xs))
for a,b in itertools.product([0,1,2,3],repeat=2):
 xs=copy.deepcopy(base);xs[0]['position']=a;xs[1]['position']=b;cases.append(dict(kind='vector',rows=xs))
for count,interval in itertools.product([0,1,2,5,11],[[-3,1],[-1,2],[0,1],[1,3],[1,1],[3,1],[5,2]]):cases.append(dict(kind='rate',count=count,interval=interval))
def run(case):
 try:
  if case['kind']=='rate':out=m.exact_transition_rate(PositiveCount(case['count']),Fraction(*case['interval']))
  else:
   rows=tuple(m.NMRTimedTransitionRecord(*(HeldLabel(*x[k])for k in ['carrier','site','process','source','destination','condition']),PositiveCount(x['position']),magnitude(x['magnitude']),HeldLabel(*x['unit']),magnitude(x['uncertainty']),HeldLabel(*x['status']))for x in case['rows']);out=m.complete_transition_vector(rows)
  return {'ok':canonical_value(out)}
 except Exception as e:return {'error':str(e)}
assert all(v for _,_,v in m.OPERATIONAL_WITNESSES)
(w/'nmrrelaxation2024_core_inputs.json').write_text(json.dumps(cases));(w/'nmrrelaxation2024_core_expected.json').write_text(json.dumps(list(map(run,cases)),indent=2)+'\n');print(len(cases),'source cases')
