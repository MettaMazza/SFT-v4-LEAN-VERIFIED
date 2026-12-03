import SFT.Chemistry.PolymerGrowthNetwork
import Lean
open SFT.Chemistry.PolymerGrowthNetwork
def strings (j : Lean.Json) : Except String (List String) := do
 let a ← j.getArr?
 a.toList.mapM Lean.Json.getStr?
def delta (j : Lean.Json) : Except String Delta := do
 let a ← j.getArr?
 let label ← a[0]!.getStr?
 let hand ← a[1]!.getStr?
 let n ← a[2]!.getNat?
 if h:0<n then pure ⟨label,hand,⟨n,h⟩⟩ else throw "invalid count input"
def transition (j : Lean.Json) : Except String Transition := do
 let a ← j.getArr?
 let ds ← a[3]!.getArr?
 makeTransition (← a[0]!.getStr?) (← a[1]!.getStr?) (← a[2]!.getStr?) (← ds.toList.mapM delta)
def evaluate (j : Lean.Json) : Except String Lean.Json := do
 let states ← j.getObjVal? "states" >>= strings
 let raw ← j.getObjValAs? (Array Lean.Json) "transitions"
 let ts ← raw.toList.mapM transition
 let g ← makeNetwork states ts
 let source ← j.getObjValAs? String "source"
 let terminal ← j.getObjValAs? String "terminal"
 let ps ← paths g source terminal
 pure (Lean.Json.mkObj [("paths",Lean.toJson ps),("operations",Lean.toJson (operationSupport g))])
def output (j : Lean.Json) : Lean.Json :=
 match evaluate j with
 | .ok result=>result
 | .error e=>Lean.Json.mkObj [("error",Lean.toJson e)]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2079_cases_input.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 IO.println (Lean.Json.compress (Lean.toJson (cases.toList.map output)))
