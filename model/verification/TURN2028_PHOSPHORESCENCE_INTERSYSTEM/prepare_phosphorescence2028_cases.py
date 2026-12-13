from pathlib import Path
import sys,json,copy,itertools,importlib.util
from fractions import Fraction
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));p=w/'pinned_raman2025/sft/chemistry/phosphorescence_intersystem_law_v1.py';sp=importlib.util.spec_from_file_location('phosphorescence2028_original',p);m=importlib.util.module_from_spec(sp);sys.modules[sp.name]=m;sp.loader.exec_module(m)
from sft.engine.exact import HeldLabel,PositiveCount
from sft.claim_evidence import EMPTY_ONE,EmptyOne
from sft.engine.canonical import canonical_value
families={'carrier':'molecular-carrier','excited':'molecular-state','inter':'molecular-state','final':'molecular-state','spin':'spin-state','interspin':'spin-state','condition':'photoluminescence-condition'}
def row(i):
 r={k:[v,k+'-a']for k,v in families.items()};r.update(position=i,excited=['molecular-state','excited-'+str(i)],emission=[5,2],outcome=1,excitation=4,lifetime=[7,3]);return r
def magnitude(v):
 if v is None:return EMPTY_ONE
 if isinstance(v,dict):return EmptyOne(v['identity'])
 if isinstance(v,list):return Fraction(*v)
 return v
def outcome(v):return magnitude(v) if v is None or isinstance(v,dict)else PositiveCount(v)
base=[row(1),row(2)];cases=[]
for n in range(5):cases.append(dict(rows=[row(i+1)for i in range(n)]))
for emission,lifetime,n in itertools.product([None,[5,2],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,[7,3],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,0,1,4,5,{'identity':'empty-One'},{'identity':'other'}]):
 xs=copy.deepcopy(base);xs[0].update(emission=emission,lifetime=lifetime,outcome=n);cases.append(dict(rows=xs))
for key in families:
 xs=copy.deepcopy(base);xs[0][key][0]='wrong';cases.append(dict(rows=xs))
for key in ['carrier','condition']:
 xs=copy.deepcopy(base);xs[1][key][1]='changed';cases.append(dict(rows=xs))
for n in [0,1,3,6]:
 xs=copy.deepcopy(base);xs[1]['excitation']=n;cases.append(dict(rows=xs))
for changed in ['none','inter','final','spin','interspin']:
 xs=copy.deepcopy(base);xs[1]['excited']=xs[0]['excited']
 if changed!='none':xs[1][changed][1]='changed'
 cases.append(dict(rows=xs))
for key in ['excited','final','spin']:
 xs=copy.deepcopy(base);xs[0]['inter'if key!='spin'else'interspin']=xs[0][key];cases.append(dict(rows=xs))
for a,b in itertools.product([0,1,2,3],repeat=2):
 xs=copy.deepcopy(base);xs[0]['position']=a;xs[1]['position']=b;cases.append(dict(rows=xs))
for n,d in itertools.product([1,2,3,7],[1,3,7]):
 xs=[row(1)];xs[0].update(outcome=n,excitation=d);cases.append(dict(rows=xs))
def run(case):
 try:
  rows=tuple(m.PhosphorescenceRecord(*(HeldLabel(*x[k])for k in ['carrier','excited','inter','final','spin','interspin']),magnitude(x['emission']),outcome(x['outcome']),PositiveCount(x['excitation']),magnitude(x['lifetime']),HeldLabel(*x['condition']),PositiveCount(x['position']))for x in case['rows']);out=m.complete_phosphorescence_vector(rows)
  return {'ok':{'rows':canonical_value(out),'yields':canonical_value(tuple(x.exact_yield for x in out))}}
 except Exception as e:return {'error':str(e)}
assert all(v for _,_,v in m.OPERATIONAL_WITNESSES)
(w/'phosphorescence2028_core_inputs.json').write_text(json.dumps(cases));(w/'phosphorescence2028_core_expected.json').write_text(json.dumps(list(map(run,cases)),indent=2)+'\n');print(len(cases),'source cases')
s=(w/'FluorescenceCases2027.lean').read_text();a=s.index('def recordInput');b=s.index('def main : IO Unit')
s=s[:a]+'''def recordInput (j : Lean.Json) : Except String PathRecord := do
 SFT.Chemistry.PhosphorescenceIntersystem.makeRecord (← field j "carrier" >>= labelInput) (← field j "excited" >>= labelInput)
  (← field j "inter" >>= labelInput) (← field j "final" >>= labelInput) (← field j "spin" >>= labelInput) (← field j "interspin" >>= labelInput)
  (← field j "emission" >>= magnitudeInput) (← field j "outcome" >>= outcomeInput) (← field j "excitation" >>= Lean.Json.getNat? >>= count)
  (← field j "lifetime" >>= magnitudeInput) (← field j "condition" >>= labelInput) (← field j "position" >>= Lean.Json.getNat? >>= count)
def recordValue (r : PathRecord) : V := .object [
 ("molecular_carrier",labelValue r.molecularCarrier),("excitation_state",labelValue r.excitationState),("intersystem_state",labelValue r.intersystemState),
 ("final_state",labelValue r.finalState),("excitation_spin",labelValue r.excitationSpin),("intersystem_spin",labelValue r.intersystemSpin),
 ("emission_resource",magnitudeValue r.emissionResource),("outcome_count",outcomeValue r.outcomeCount),
 ("excitation_count",.object [("value",.integer r.excitationCount.value)]),("lifetime",magnitudeValue r.lifetime),
 ("condition",labelValue r.condition),("position",.object [("value",.integer r.position.value)])]
def runCase (j : Lean.Json) : Except String V := do
 let rows ← field j "rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM recordInput
 let result ← completeVector rows
 let yields ← result.mapM SFT.Chemistry.PhosphorescenceIntersystem.exactYield
 pure (.object [("rows",.array (result.map recordValue)),("yields",.array (yields.map magnitudeValue))])
'''+s[b:];s=s.replace('import SFT.Chemistry.FluorescenceYieldLifetime','import SFT.Chemistry.PhosphorescenceIntersystem').replace('namespace NMRCases','open SFT.Chemistry.PhosphorescenceIntersystem\nnamespace NMRCases').replace('fluorescence2027','phosphorescence2028');(w/'PhosphorescenceCases2028.lean').write_text(s)
s=(w/'check_fluorescence2027_core.py').read_text().replace('FluorescenceYieldLifetime','PhosphorescenceIntersystem').replace('FluorescenceCases2027','PhosphorescenceCases2028').replace('fluorescence2027','phosphorescence2028').replace('original fluorescence','original phosphorescence');(w/'check_phosphorescence2028_core.py').write_text(s)
