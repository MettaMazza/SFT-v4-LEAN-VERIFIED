import SFT.Chemistry.PolymerMaterialsHandoff
import Lean
open Lean SFT.Chemistry.PolymerMaterialsHandoff
def calculate (j : Json) : Except String Result := do
 let a ← j.getArr?
 let c ← a[0]!.getArr?
 let b ← a[1]!.getArr?
 handoff c.toList b.toList
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2087_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let results:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok result=>Json.mkObj [("ok",Json.arr #[toJson [result.1.family,result.1.label],toJson result.2.1,toJson result.2.2])]
 IO.println (Json.compress (toJson results))
