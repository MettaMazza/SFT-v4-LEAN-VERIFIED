from pathlib import Path
import json,itertools,sys
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import applicability_boundary
from sft.engine.canonical import canonical_value
xs=[list(x)for n in range(4)for x in itertools.product(['','a','b'],repeat=n)]+[['β','a','β',' '],['😀','α','z'],['a','A','a']]
inputs=[[a,b]for a in xs for b in xs]
(w/'applicability2073_cases_input.json').write_text(json.dumps(inputs,ensure_ascii=False));(w/'applicability2073_cases_expected.json').write_text(json.dumps([canonical_value(applicability_boundary(tuple(a),tuple(b)))for a,b in inputs],ensure_ascii=False))
(r/'ApplicabilityProgram2073.lean').write_text('''import SFT.Chemistry.PredictionApplicability
import Lean
open SFT.Host.Canonical SFT.Chemistry.PredictionApplicability
def strings (j : Lean.Json) : Except String (List String) := do
 let a ← j.getArr?; a.toList.mapM Lean.Json.getStr?
def pair (j : Lean.Json) : Except String (List String × List String) := do
 let a ← j.getArr?; return (← strings a[0]!,← strings a[1]!)
def renderResult (r : Result) : Value := .array [
 .object [("family",.text r.labelKind),("label",.text r.labelValue)],
 match r.missing with | .emptyOne=>.object [("identity",.text "empty-One")]
                      | .distinctions xs=>.array (xs.map .text)]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/applicability2073_cases_input.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let pairs ← IO.ofExcept (rows.toList.mapM pair)
 IO.println (render (.array (pairs.map fun (a,b)=>renderResult (applicabilityBoundary a b))))
''')
s=(w/'build_provenance2071_native.py').read_text().replace('DatabaseProvenance','PredictionApplicability').replace('Provenance','Applicability').replace('provenance2071','applicability2073').replace('2071','2073');(w/'build_applicability2073_native.py').write_text(s)
print('Prepared',len(inputs),'full original input/output comparisons; small runtime JSONreader')
