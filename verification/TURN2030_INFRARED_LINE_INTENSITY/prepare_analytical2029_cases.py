from pathlib import Path
import sys,json,copy,itertools,importlib.util
from fractions import Fraction
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()));p=w/'pinned_analytical2029/sft/chemistry/analytical_terminal_laws_v1.py';sp=importlib.util.spec_from_file_location('analytical2029_original',p);m=importlib.util.module_from_spec(sp);sys.modules[sp.name]=m;sp.loader.exec_module(m)
from sft.engine.exact import HeldLabel,PositiveCount
from sft.claim_evidence import EMPTY_ONE,EmptyOne
from sft.engine.canonical import canonical_value
families={'carrier':'analytical-carrier','coordinate_kind':'analytical-coordinate-kind','response_kind':'analytical-response-kind','side':'held-side','condition':'analytical-condition'}
def row(i):
 r={k:[v,k+'-a']for k,v in families.items()};r.update(position=i,coordinate_kind=['analytical-coordinate-kind','coordinate-'+str(i)],coordinate=[2,1],response=[2,3],side=['held-side','higher']);return r
def mag(v):
 if v is None:return EMPTY_ONE
 if isinstance(v,dict):return EmptyOne(v['identity'])
 if isinstance(v,list):return Fraction(*v)
 return v
cases=[];base=[row(1),row(2)]
for a,b,side in itertools.product([None,[2,1],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],[None,[2,3],[0,1],[-1,2],{'identity':'empty-One'},{'identity':'other'},'bad'],['higher','lower','preserving','alternating','coincident','unresolved','other']):
 xs=copy.deepcopy(base);xs[0].update(coordinate=a,response=b,side=['held-side',side]);cases.append(dict(rows=xs))
for n in range(5):cases.append(dict(rows=[row(i+1)for i in range(n)]))
for key in families:
 xs=copy.deepcopy(base);xs[0][key][0]='wrong';cases.append(dict(rows=xs))
for key in ['carrier','condition']:
 xs=copy.deepcopy(base);xs[1][key][1]='changed';cases.append(dict(rows=xs))
for key in ['none','coordinate','response_kind','side','response']:
 xs=copy.deepcopy(base);xs[1]['coordinate_kind']=xs[0]['coordinate_kind']
 if key in ['response_kind','side']:xs[1][key][1]='lower' if key=='side' else 'changed'
 elif key!='none':xs[1][key]=[3,4]
 cases.append(dict(rows=xs))
for a,b in itertools.product([0,1,2,3],repeat=2):
 xs=copy.deepcopy(base);xs[0]['position']=a;xs[1]['position']=b;cases.append(dict(rows=xs))
for a,b in itertools.product([[0,1],[-1,2],[1,1],[3,2],[2,3],[6,4],[7,3],[5,1]],repeat=2):cases.append(dict(source=a,terminal=b))
def run(c):
 try:
  if 'source'in c:return {'ok':canonical_value(m.exact_side_relation(Fraction(*c['source']),Fraction(*c['terminal'])))}
  rows=tuple(m.ExactAnalyticalCoordinate(HeldLabel(*x['carrier']),HeldLabel(*x['coordinate_kind']),mag(x['coordinate']),HeldLabel(*x['response_kind']),mag(x['response']),HeldLabel(*x['side']),HeldLabel(*x['condition']),PositiveCount(x['position']))for x in c['rows'])
  return {'ok':canonical_value(m.complete_vector(rows))}
 except Exception as e:return {'error':str(e)}
(w/'analytical2029_core_inputs.json').write_text(json.dumps(cases));(w/'analytical2029_core_expected.json').write_text(json.dumps(list(map(run,cases)),indent=2)+'\n');print(len(cases),'source cases')
s=(w/'PhosphorescenceCases2028.lean').read_text();a=s.index('def recordInput');b=s.index('def main : IO Unit')
s=s[:a]+'''def recordInput (j : Lean.Json) : Except String Coordinate := do
 SFT.Chemistry.AnalyticalTerminalCoordinate.makeRecord (← field j "carrier" >>= labelInput) (← field j "coordinate_kind" >>= labelInput)
  (← field j "coordinate" >>= magnitudeInput) (← field j "response_kind" >>= labelInput) (← field j "response" >>= magnitudeInput)
  (← field j "side" >>= labelInput) (← field j "condition" >>= labelInput) (← field j "position" >>= Lean.Json.getNat? >>= count)
def recordValue (r : Coordinate) : V := .object [
 ("carrier",labelValue r.carrier),("coordinate_kind",labelValue r.coordinateKind),("coordinate",magnitudeValue r.coordinate),
 ("response_kind",labelValue r.responseKind),("response",magnitudeValue r.response),("side",labelValue r.side),
 ("condition",labelValue r.condition),("position",.object [("value",.integer r.position.value)])]
def runCase (j : Lean.Json) : Except String V := do
 match field j "source" with
 | .ok a=>
  let (side,value) ← exactSideRelation (← ratInput a) (← field j "terminal" >>= ratInput)
  pure (.array [labelValue side,magnitudeValue value])
 | .error _=>
  let rows ← field j "rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM recordInput
  let result ← SFT.Chemistry.AnalyticalTerminalCoordinate.completeVector rows
  pure (.array (result.map recordValue))
'''+s[b:];s=s.replace('PhosphorescenceIntersystem','AnalyticalTerminalCoordinate').replace('phosphorescence2028','analytical2029');(w/'AnalyticalCases2029.lean').write_text(s)
s=(w/'check_phosphorescence2028_core.py').read_text().replace('PhosphorescenceIntersystem','AnalyticalTerminalCoordinate').replace('PhosphorescenceCases2028','AnalyticalCases2029').replace('phosphorescence2028','analytical2029').replace('original phosphorescence','original analytical coordinate');(w/'check_analytical2029_core.py').write_text(s)
