import SFT.Host.Utf8Read
import SFT.Chemistry.PolymerPhaseTransition
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Physics.CapabilityValues SFT.Chemistry.PolymerPhaseTransition
def calculate (j : SFT.Host.EntryIO.Json) : Except String (List Transition) := do
 let raw ← j.getArr?
 let rows ← raw.toList.mapM fun r=>do
  let a ← r.getArr?
  let n ← a[0]!.getNat? >>= count
  let f ← a[1]!.getStr?
  let p ← a[2]!.getStr?
  let label ← heldLabel f p
  pure (n,label)
 phaseTrace rows
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2085_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let outputs:=rows.toList.map fun r=>match calculate r with
 | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
 | .ok ts=>SFT.Host.EntryIO.Json.mkObj [("ok",SFT.Host.EntryIO.toJson (ts.map fun (t : Transition)=>SFT.Host.EntryIO.Json.arr [SFT.Host.EntryIO.toJson t.1,SFT.Host.EntryIO.toJson t.2.1,SFT.Host.EntryIO.toJson t.2.2]))]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson outputs))
