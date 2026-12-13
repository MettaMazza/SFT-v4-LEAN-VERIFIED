import SFT.Host.Utf8Read
import SFT.Chemistry.PredictionApplicability
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Chemistry.PredictionApplicability
def strings (j : SFT.Host.EntryIO.Json) : Except String (List String) := do
 let a ← j.getArr?; a.toList.mapM SFT.Host.EntryIO.Json.getStr?
def pair (j : SFT.Host.EntryIO.Json) : Except String (List String × List String) := do
 let a ← j.getArr?; return (← strings a[0]!,← strings a[1]!)
def renderResult (r : Result) : Value := .array [
 .object [("family",.text r.labelKind),("label",.text r.labelValue)],
 match r.missing with | .emptyOne=>.object [("identity",.text "empty-One")]
                      | .distinctions xs=>.array (xs.map .text)]
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/applicability2073_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let pairs ← IO.ofExcept (rows.toList.mapM pair)
 SFT.Host.EntryIO.println (render (.array (pairs.map fun (a,b)=>renderResult (applicabilityBoundary a b))))
