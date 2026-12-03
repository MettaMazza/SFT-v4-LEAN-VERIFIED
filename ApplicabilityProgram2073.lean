import SFT.Chemistry.PredictionApplicability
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
