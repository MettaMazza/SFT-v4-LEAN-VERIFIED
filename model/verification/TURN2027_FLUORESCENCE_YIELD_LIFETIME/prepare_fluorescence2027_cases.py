from pathlib import Path
import sys,json,copy,itertools,importlib.util
from fractions import Fraction
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));p=w/'pinned_raman2025/sft/chemistry/fluorescence_yield_lifetime_law_v1.py';sp=importlib.util.spec_from_file_location('fluorescence2027_original',p);m=importlib.util.module_from_spec(sp);sys.modules[sp.name]=m;sp.loader.exec_module(m)
from sft.engine.exact import HeldLabel,PositiveCount
from sft.claim_evidence import EMPTY_ONE,EmptyOne
from sft.engine.canonical import canonical_value
families={'carrier':'molecular-carrier','initial':'molecular-state','final':'molecular-state','channel':'fluorescence-channel','condition':'photoluminescence-condition'}
def row(i):
 r={k:[v,k+'-a']for k,v in families.items()};r.update(position=i,final=['molecular-state','state-'+str(i)],channel=['fluorescence-channel','radiative-fluorescence'],emitted=[7,3],outcome=3 if i==1 else 2,excitation=5,lifetime=[2,3]);return r
def magnitude(v):
 if v is None:return EMPTY_ONE
 if isinstance(v,dict):return EmptyOne(v['identity'])
 if isinstance(v,list):return Fraction(*v)
 return v
def outcome(v):return magnitude(v) if v is None or isinstance(v,dict)else PositiveCount(v)
base=[row(1),row(2)];cases=[]
for n in range(5):cases.append(dict(rows=[row(i+1)for i in range(n)]))
for channel,emitted,lifetime,n in itertools.product(['radiative-fluorescence','nonradiative','unresolved','other'],[None,[7,3],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,[2,3],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,0,3,6,{'identity':'empty-One'},{'identity':'other'}]):
 xs=copy.deepcopy(base);xs[0].update(channel=['fluorescence-channel',channel],emitted=emitted,lifetime=lifetime,outcome=n);cases.append(dict(rows=xs))
for key in families:
 xs=copy.deepcopy(base);xs[0][key][0]='wrong';cases.append(dict(rows=xs))
for key in ['carrier','initial','condition']:
 xs=copy.deepcopy(base);xs[1][key][1]='changed';cases.append(dict(rows=xs))
for n in [0,1,3,6]:
 xs=copy.deepcopy(base);xs[1]['excitation']=n;cases.append(dict(rows=xs))
for changed in ['none','channel']:
 xs=copy.deepcopy(base);xs[1]['final']=xs[0]['final']
 if changed=='channel':xs[1].update(channel=['fluorescence-channel','nonradiative'],emitted=None)
 cases.append(dict(rows=xs))
xs=copy.deepcopy(base);xs[0]['final']=xs[0]['initial'];cases.append(dict(rows=xs))
for a,b in itertools.product([0,1,2,3],repeat=2):
 xs=copy.deepcopy(base);xs[0]['position']=a;xs[1]['position']=b;cases.append(dict(rows=xs))
for a,b in itertools.product([None,1,2,3,4,5],repeat=2):
 xs=copy.deepcopy(base);xs[0]['outcome']=a;xs[1]['outcome']=b;cases.append(dict(rows=xs))
for n in [1,5,11]:
 xs=[row(1)];xs[0].update(outcome=n,excitation=n);cases.append(dict(rows=xs))
xs=copy.deepcopy(base)+[row(3)];xs[2].update(channel=['fluorescence-channel','unresolved'],emitted=None,outcome=None,lifetime=None);cases.append(dict(rows=xs))
def run(case):
 try:
  rows=tuple(m.FluorescenceChannelRecord(*(HeldLabel(*x[k])for k in ['carrier','initial','final','channel']),magnitude(x['emitted']),outcome(x['outcome']),PositiveCount(x['excitation']),magnitude(x['lifetime']),HeldLabel(*x['condition']),PositiveCount(x['position']))for x in case['rows']);out=m.complete_fluorescence_partition(rows)
  return {'ok':{'rows':canonical_value(out),'yields':canonical_value(tuple(x.exact_yield for x in out))}}
 except Exception as e:return {'error':str(e)}
assert all(v for _,_,v in m.OPERATIONAL_WITNESSES)
(w/'fluorescence2027_core_inputs.json').write_text(json.dumps(cases));(w/'fluorescence2027_core_expected.json').write_text(json.dumps(list(map(run,cases)),indent=2)+'\n');print(len(cases),'source cases')
s=(w/'RamanCases2025.lean').read_text();a=s.index('def recordInput');b=s.index('def main : IO Unit')
s=s[:a]+'''def outcomeInput (j : Lean.Json) : Except String Outcome := do
 if j==.null then pure .emptyOne else
  match j with
  | .obj _=>pure (.otherEmptyOne (← j.getObjValAs? String "identity"))
  | .num _=>pure (.count (← j.getNat? >>= count))
  | .arr _ | .str _ | .bool _ | .null=>throw "unsupported source outcome input"
def outcomeValue (x : Outcome) : V :=
 match x with
 | .count n=>.object [("value",.integer n.value)]
 | .emptyOne=>.object [("identity",.text "empty-One")]
 | .otherEmptyOne s=>.object [("identity",.text s)]
def recordInput (j : Lean.Json) : Except String ChannelRecord := do
 SFT.Chemistry.FluorescenceYieldLifetime.makeRecord (← field j "carrier" >>= labelInput) (← field j "initial" >>= labelInput)
  (← field j "final" >>= labelInput) (← field j "channel" >>= labelInput) (← field j "emitted" >>= magnitudeInput)
  (← field j "outcome" >>= outcomeInput) (← field j "excitation" >>= Lean.Json.getNat? >>= count)
  (← field j "lifetime" >>= magnitudeInput) (← field j "condition" >>= labelInput) (← field j "position" >>= Lean.Json.getNat? >>= count)
def recordValue (r : ChannelRecord) : V := .object [
 ("molecular_carrier",labelValue r.molecularCarrier),("initial_state",labelValue r.initialState),("final_state",labelValue r.finalState),
 ("channel",labelValue r.channel),("emitted_resource",magnitudeValue r.emittedResource),("outcome_count",outcomeValue r.outcomeCount),
 ("excitation_count",.object [("value",.integer r.excitationCount.value)]),("lifetime",magnitudeValue r.lifetime),
 ("condition",labelValue r.condition),("position",.object [("value",.integer r.position.value)])]
def runCase (j : Lean.Json) : Except String V := do
 let rows ← field j "rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM recordInput
 let result ← completePartition rows
 let yields ← result.mapM exactYield
 pure (.object [("rows",.array (result.map recordValue)),("yields",.array (yields.map magnitudeValue))])
'''+s[b:];s=s.replace('RamanTransitionIntensity','FluorescenceYieldLifetime').replace('raman2025','fluorescence2027');(w/'FluorescenceCases2027.lean').write_text(s)
s=(w/'check_raman2025_core.py').read_text().replace('RamanTransitionIntensity','FluorescenceYieldLifetime').replace('RamanCases2025','FluorescenceCases2027').replace('raman2025','fluorescence2027').replace('original Raman','original fluorescence');(w/'check_fluorescence2027_core.py').write_text(s)
