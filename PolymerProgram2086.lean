import SFT.Chemistry.PolymerDegradation
import Lean
open Lean SFT.Physics.CapabilityValues SFT.Chemistry.PolymerDegradation
def calculate (j : Json) : Except String Bool := do
 let a ← j.getArr?
 let initial ← a[0]!.getNat? >>= count
 let fs ← a[1]!.getArr?
 let fragments ← fs.toList.mapM (fun x=>x.getNat? >>= count)
 let released ← match a[2]! with
  | .null=>pure none
  | value=>do let n ← value.getNat? >>= count; pure (some n)
 balance initial fragments released
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2086_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let results:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok value=>Json.mkObj [("ok",toJson value)]
 IO.println (Json.compress (toJson results))
