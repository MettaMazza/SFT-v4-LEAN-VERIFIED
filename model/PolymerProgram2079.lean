import SFT.Host.Utf8Read
import SFT.Chemistry.PolymerGrowthNetwork
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry.PolymerGrowthNetwork
def strings (j : SFT.Host.EntryIO.Json) : Except String (List String) := do
 let a ← j.getArr?
 a.toList.mapM SFT.Host.EntryIO.Json.getStr?
def delta (j : SFT.Host.EntryIO.Json) : Except String Delta := do
 let a ← j.getArr?
 let label ← a[0]!.getStr?
 let hand ← a[1]!.getStr?
 let n ← a[2]!.getNat?
 if h:0<n then pure ⟨label,hand,⟨n,h⟩⟩ else throw "invalid count input"
def transition (j : SFT.Host.EntryIO.Json) : Except String Transition := do
 let a ← j.getArr?
 let ds ← a[3]!.getArr?
 makeTransition (← a[0]!.getStr?) (← a[1]!.getStr?) (← a[2]!.getStr?) (← ds.toList.mapM delta)
def evaluate (j : SFT.Host.EntryIO.Json) : Except String SFT.Host.EntryIO.Json := do
 let states ← j.getObjVal? "states" >>= strings
 let raw ← j.getObjValAs? (Array SFT.Host.EntryIO.Json) "transitions"
 let ts ← raw.toList.mapM transition
 let g ← makeNetwork states ts
 let source ← j.getObjValAs? String "source"
 let terminal ← j.getObjValAs? String "terminal"
 let ps ← paths g source terminal
 pure (SFT.Host.EntryIO.Json.mkObj [("paths",SFT.Host.EntryIO.toJson ps),("operations",SFT.Host.EntryIO.toJson (operationSupport g))])
def output (j : SFT.Host.EntryIO.Json) : SFT.Host.EntryIO.Json :=
 match evaluate j with
 | .ok result=>result
 | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2079_cases_input.json"
 let cases ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson (cases.toList.map output)))
