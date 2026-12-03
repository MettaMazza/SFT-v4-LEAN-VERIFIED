from pathlib import Path
import sys,json,copy,itertools,importlib.util
from fractions import Fraction
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));p=w/'pinned_raman2025/sft/chemistry/raman_transition_intensity_law_v1.py';sp=importlib.util.spec_from_file_location('raman2025_original',p);m=importlib.util.module_from_spec(sp);sys.modules[sp.name]=m;sp.loader.exec_module(m)
from sft.engine.exact import HeldLabel,PositiveCount
from sft.claim_evidence import EMPTY_ONE,EmptyOne
from sft.engine.canonical import canonical_value
families={'carrier':'molecular-carrier','initial':'molecular-state','final':'molecular-state','polarizability':'polarizability-transition','side':'raman-scattering-side','condition':'raman-condition','unit':'reported-unit'}
def row(i):
 r={k:[v,k+'-a']for k,v in families.items()};r.update(position=i,initial=['molecular-state','state-'+str(i)],side=['raman-scattering-side','stokes'],shift=[3,2],intensity=[3,5]);return r
def magnitude(v):
 if v is None:return EMPTY_ONE
 if isinstance(v,dict):return EmptyOne(v['identity'])
 if isinstance(v,list):return Fraction(*v)
 return v
base=[row(1),row(2)];cases=[]
for n in range(5):cases.append(dict(kind='vector',rows=[row(i+1)for i in range(n)]))
for side,mag,intensity in itertools.product(['stokes','anti-stokes','coincident','other'],[None,[3,2],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,[3,5],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad']):
 xs=copy.deepcopy(base);xs[0].update(side=['raman-scattering-side',side],shift=mag,intensity=intensity);cases.append(dict(kind='vector',rows=xs))
for key in families:
 xs=copy.deepcopy(base);xs[0][key][0]='wrong';cases.append(dict(kind='vector',rows=xs))
for key in ['carrier','condition','unit']:
 xs=copy.deepcopy(base);xs[1][key][1]='changed';cases.append(dict(kind='vector',rows=xs))
for changed in ['none','final','side','polarizability']:
 xs=copy.deepcopy(base);xs[1]['initial']=xs[0]['initial']
 if changed!='none':xs[1][changed][1]={'side':'anti-stokes'}.get(changed,'changed')
 cases.append(dict(kind='vector',rows=xs))
xs=copy.deepcopy(base);xs[0]['final']=xs[0]['initial'];cases.append(dict(kind='vector',rows=xs))
for a,b in itertools.product([0,1,2,3],repeat=2):
 xs=copy.deepcopy(base);xs[0]['position']=a;xs[1]['position']=b;cases.append(dict(kind='vector',rows=xs))
qs=[[-3,1],[-1,2],[0,1],[1,3],[1,1],[3,1],[5,2],[10,1],[7,1],[12,7],[9,11]]
for a,b in itertools.product(qs,repeat=2):cases.append(dict(kind='scattering',incident=a,scattered=b))
for a,b in itertools.product([0,1,2,3,5,11],repeat=2):cases.append(dict(kind='intensity',events=a,reference=b))
def run(case):
 try:
  if case['kind']=='scattering':out=m.exact_scattering_relation(Fraction(*case['incident']),Fraction(*case['scattered']))
  elif case['kind']=='intensity':out=m.exact_relative_intensity(PositiveCount(case['events']),PositiveCount(case['reference']))
  else:
   rows=tuple(m.RamanLineRecord(*(HeldLabel(*x[k])for k in ['carrier','initial','final','polarizability','side']),magnitude(x['shift']),magnitude(x['intensity']),HeldLabel(*x['condition']),HeldLabel(*x['unit']),PositiveCount(x['position']))for x in case['rows']);out=m.complete_raman_vector(rows)
  return {'ok':canonical_value(out)}
 except Exception as e:return {'error':str(e)}
assert all(v for _,_,v in m.OPERATIONAL_WITNESSES)
(w/'raman2025_core_inputs.json').write_text(json.dumps(cases));(w/'raman2025_core_expected.json').write_text(json.dumps(list(map(run,cases)),indent=2)+'\n');print(len(cases),'source cases')
s=(w/'NMRRelaxationCases2024.lean').read_text();a=s.index('def recordInput');b=s.index('def main : IO Unit')
s=s[:a]+'''def recordInput (j : Lean.Json) : Except String LineRecord := do
 SFT.Chemistry.RamanTransitionIntensity.makeRecord (← field j "carrier" >>= labelInput) (← field j "initial" >>= labelInput)
  (← field j "final" >>= labelInput) (← field j "polarizability" >>= labelInput) (← field j "side" >>= labelInput)
  (← field j "shift" >>= magnitudeInput) (← field j "intensity" >>= magnitudeInput)
  (← field j "condition" >>= labelInput) (← field j "unit" >>= labelInput) (← field j "position" >>= Lean.Json.getNat? >>= count)
def recordValue (r : LineRecord) : V := .object [
 ("molecular_carrier",labelValue r.molecularCarrier),("initial_state",labelValue r.initialState),("final_state",labelValue r.finalState),
 ("polarizability_relation",labelValue r.polarizabilityRelation),("scattering_side",labelValue r.scatteringSide),
 ("shift_magnitude",magnitudeValue r.shiftMagnitude),("intensity_ratio",magnitudeValue r.intensityRatio),
 ("condition",labelValue r.condition),("unit",labelValue r.unit),("position",.object [("value",.integer r.position.value)])]
def runCase (j : Lean.Json) : Except String V := do
 let kind ← field j "kind" >>= Lean.Json.getStr?
 if kind=="scattering" then
  let (side,shift) ← exactScatteringRelation (← field j "incident" >>= ratInput) (← field j "scattered" >>= ratInput)
  pure (.array [labelValue side,magnitudeValue shift])
 else if kind=="intensity" then
  pure (ratValue (exactRelativeIntensity (← field j "events" >>= Lean.Json.getNat? >>= count) (← field j "reference" >>= Lean.Json.getNat? >>= count)))
 else
  let rows ← field j "rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM recordInput
  pure (.array ((← completeRamanVector rows).map recordValue))
'''+s[b:];s=s.replace('NMRRelaxationExchange','RamanTransitionIntensity').replace('nmrrelaxation2024','raman2025');(w/'RamanCases2025.lean').write_text(s)
s=(w/'check_nmrrelaxation2024_core.py').read_text().replace('NMRRelaxationExchange','RamanTransitionIntensity').replace('NMRRelaxationCases2024','RamanCases2025').replace('nmrrelaxation2024','raman2025').replace('NMR relaxation/exchange','Raman');(w/'check_raman2025_core.py').write_text(s)
