"""Check archived inputs and independent integer enclosures. Only the Lean replay runs the comparisons."""
import ast,hashlib,itertools,json,math,re
from fractions import Fraction as F
from pathlib import Path as P
from git_evidence import object_id
from versions import digest
here=P(__file__).resolve().parent
root=here.parents[1]
snap=root/'publication/emergency/riemann-comparison/original-snapshots'
early={'SFT-v1':'frontier/THE_ORACLE_READING.md','SFT-v2':'neutrino_majorana.py'}
record='experiments/external_sources/physics/snapshots/matter-flavour-source-record.json'
validator='sft/physics/matter_flavour_validation_v1.py'
v=root/'verification'
pairs=[(v/'TURN_928_NEUTRINO_MASS_MIXING_VALIDATION_COMPLETION.json',v/'TURN_928_neutrinomassmixingvalidation928_audit.log'),(v/'TURN_929_MAJORANA_STATUS_VALIDATION_COMPLETION.json',v/'TURN_929_majoranastatusvalidation929_audit.log')]
report=here/'majorana-evidence.json'
def evidence():
 return [here/'majorana_sources.py',report,*(snap/k/p for k,p in early.items()),*(here.parent/'lineage'/(k+'-audit.json') for k in early),*(p for pair in pairs for p in pair)]
def history():
 origins={}
 for k,p in early.items():
  meta=json.loads((here.parent/'lineage'/(k+'-audit.json')).read_bytes())
  b=(snap/k/p).read_bytes()
  assert object_id('blob',b)==meta['blobs'][p]
  origins[k]=dict(commit=meta['commit'],blob=meta['blobs'][p],path=p)
 assert 'MUST occur' in (snap/'SFT-v1'/early['SFT-v1']).read_text().splitlines()[29]
 code=(snap/'SFT-v2'/early['SFT-v2']).read_text()
 actual={ast.unparse(n.targets[0]):ast.unparse(n.value) for n in ast.walk(ast.parse(code)) if isinstance(n,ast.Assign)}
 for key,value in {'(dm21_sq, dm31_sq)':'(7.42e-05, 0.00251)','m1':'0.0','m2':'math.sqrt(m1 * m1 + dm21_sq)','m3':'math.sqrt(m1 * m1 + dm31_sq)','(s12sq, s13sq)':'(0.307, 0.022)','Ue1sq':'(1 - s12sq) * (1 - s13sq)','Ue2sq':'s12sq * (1 - s13sq)','Ue3sq':'s13sq','terms':'[Ue1sq * m1, Ue2sq * m2, Ue3sq * m3]','m_bb_min':'abs(terms[1] - terms[2] - terms[0])','m_bb_max':'sum(terms)'}.items():
  assert ast.dump(ast.parse(actual[key],mode='eval'))==ast.dump(ast.parse(value,mode='eval')),key
 return origins
def saved():
 modules={};names=[]
 for a,b in pairs:
  doc=json.loads(a.read_bytes())
  assert doc['status']=='complete' and doc['axiom_dependencies']==[]
  reports=re.findall(r"(?m)^'([^']+)' does not depend on any axioms$",b.read_text())
  assert sorted(reports)==sorted(doc['audited_declarations'])
  names.extend(reports)
  for k,sha in doc['lean_source_sha256'].items():
   assert digest((root/'SFT/Physics'/(k+'.lean')).read_bytes())=='sha256:'+sha,k
   modules[k]=sha
 return modules,list(dict.fromkeys(names))
def audit():
 modules,names=saved()
 checks=['SFT.Physics.HistoricalMajorana.'+n for n in ['matchesRegisteredBounds','earlierEndpoints','bothConventionsPass','modelConventions','denominatorDirection','endpoints0001','endpoints0010','endpoints0011','endpoints0100','endpoints0101','endpoints0110','endpoints0111','endpoints1000','endpoints1001','endpoints1010','endpoints1011','endpoints1100','endpoints1101','endpoints1110','endpoints1111']]
 return ''.join('import SFT.Physics.'+k+'\n' for k in ['HistoricalMajorana',*sorted(modules)])+''.join('#print axioms '+n+'\n' for n in checks+names)
def weights(a,b):return [(1-a)*(1-b),a*(1-b),b]
def bins(squares,w):
 # Independent rational witnesses. Squaring both endpoints checks each root.
 assert sum(w)==1 and min(w)>0
 lo=[];hi=[];witness=[]
 for q,t in zip(squares,w):
  n=math.isqrt(q.numerator*10**30//q.denominator)
  a=F(n,10**15);b=a if a*a==q else F(n+1,10**15)
  assert 0<=a<=b and a*a<=q<=b*b
  witness.append([str(a),str(b)]);lo.append(a*t);hi.append(b*t)
 lower=(lo[1]-hi[0]-hi[2],hi[1]-lo[0]-lo[2])
 upper=(sum(lo),sum(hi))
 assert 0<lower[0]<=lower[1]<upper[0]<=upper[1]
 out=[]
 for l,u in [lower,upper]:
  k=int(l*10**7)
  assert k<=l*10**7<=u*10**7<k+1
  out.append(k)
 return dict(squares_eV2=list(map(str,squares)),weights=list(map(str,w)),root_brackets_eV=witness,bins=out)
def reach(pair,x):
 l,u=pair['bins'];n=F(x)*10**7
 if n<l:return 'below'
 if n>=u+1:return 'above'
 if l+1<=n<u:return 'inside'
 raise ValueError('Boundary needs finer witness')
def build(raw):
 origins=history();modules,names=saved()
 b=raw(record);assert digest(b)=='sha256:6e56fcdd94371ebf396b9600a1431fd448075f69073572b9cb0660959329b9fe'
 [source]=[x for x in json.loads(b)['sources'] if x['source_id']=='PDG-2025-NEUTRINO-MIXING']
 assert digest(raw(source['snapshot_path']))==source['snapshot_hash']=='sha256:d7067e2e3c9098cc924f10ffbca579c557fb8e848bf3acc17f9815598cdda7a6'
 rows=source['rows']
 s,d,a,b=[F(rows[k]['value']) for k in ['solar_delta_mass_squared_eV2','atmospheric_delta_mass_squared_eV2','normal_ordering_sin2_theta12','normal_ordering_sin2_theta13']]
 assert (s,d,a,b)==tuple(map(F,['0.0000749','0.002438','0.308','0.02215']))
 limits=[rows['zero_nu_effective_mass_upper_eV_90pct_'+k+'_nme'] for k in ['lower','upper']]
 assert limits==['0.028','0.122'] and rows['zero_nu_observation_status']=='not observed'
 assert int(rows['zero_nu_xe_half_life_lower_years_90pct'])==38*10**25
 code=raw(validator).decode()
 [fn]=[n for n in ast.parse(code).body if isinstance(n,ast.FunctionDef) and n.name=='majorana_classification']
 keys=[n.value for n in ast.walk(fn) if isinstance(n,ast.Constant) and isinstance(n.value,str) and n.value.startswith('zero_nu_')]
 assert set(keys)=={'zero_nu_observation_status','zero_nu_effective_mass_upper_eV_90pct_lower_nme'}
 assert 'floor <= 0 or ceiling >=' in code and fn.lineno==242
 grid={}
 for i,j,k,l in itertools.product(range(2),repeat=4):
  solar=s if i else F('0.0000742');first=solar/32 if j else F(0)
  d31=solar*100/3 if k else F('0.00251')
  w=[F(47,72),F(47,144),F(1,48)] if l else weights(F('.307'),F('.022'))
  grid[f'{i}{j}{k}{l}']=bins([first,first+solar,first+d31],w)
 grid['table']=bins([F(0),s,s+d],weights(a,b))
 grid['wrong-index-control']=bins([F(0),s,d],weights(a,b))
 assert all(reach(x,limit)=='above' for x in grid.values() for limit in limits)
 controls=[]
 for state in ['not observed','observed']:
  for low,high in [limits,('0.028','0.060'),('0.004','0.060'),('0.001','0.004'),('0.0005','0.0007'),('0.028','0.001')]:
   positions=[reach(grid[k],x) for k in ['0000','1111'] for x in [low,high]]
   gate='zero-nu observation status changed' if state!='not observed' else 'retained' if positions[2]=='above' else 'zero-nu predicted range/current limit relation changed'
   controls.append([state,low,high,str(F(low)<=F(high)).lower(),*positions,gate])
 return dict(scope='Independent squared-endpoint checks and expected replay lines. The two historical routes are 0000 and 1111. Other inputs are diagnostic. No new observation.',origins=origins,modules=modules,saved_names=len(names),snapshot=source['snapshot_path'],snapshot_hash=source['snapshot_hash'],pages=[37,44],validator_hash=digest(code.encode()),ratios=dict(table32=str(s/d),table31=str(s/(s+d)),model32='3/97',model31='3/100'),grid=grid,controls=controls)
def verify(raw):
 result=build(raw)
 assert audit()==(here/'MajoranaAudit.lean').read_text()
 assert result==json.loads(report.read_bytes())
 print('Majorana sources, 18 rational enclosures and 12 control expectations checked. Lean replay pending.',flush=True)
def expected(data):
 return [k+' '+' '.join(map(str,x['bins'])) for k,x in data['grid'].items()]+['|'.join(x) for x in data['controls']]
def compare(actual):
 want=expected(json.loads(report.read_bytes()))
 if len(actual)!=len(want):raise ValueError(('Majorana line count',len(actual),len(want)))
 for i,(a,b) in enumerate(zip(actual,want),1):
  if a!=b:raise ValueError(('Majorana comparison',i,a,b))

def replay(lean):
 lean(here/'MajoranaAudit.lean')
 compare(lean('--run',here/'MajoranaPair.lean').decode().splitlines())
