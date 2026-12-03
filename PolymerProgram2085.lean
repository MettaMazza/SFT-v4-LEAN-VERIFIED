import SFT.Chemistry.PolymerPhaseTransition
import Lean
open Lean SFT.Physics.CapabilityValues SFT.Chemistry.PolymerPhaseTransition
def calculate (j : Json) : Except String (List Transition) := do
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
 let raw ← IO.FS.readFile "work/polymer2085_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs:=rows.toList.map fun r=>match calculate r with
 | .error e=>Json.mkObj [("error",toJson e)]
 | .ok ts=>Json.mkObj [("ok",toJson (ts.map fun (t : Transition)=>Json.arr #[toJson t.1,toJson t.2.1,toJson t.2.2]))]
 IO.println (Json.compress (toJson outputs))
