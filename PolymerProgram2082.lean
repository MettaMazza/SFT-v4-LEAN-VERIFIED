import SFT.Chemistry.PolymerArchitecture
import Lean
open Lean SFT.Chemistry.PolymerArchitecture
def calculate (row : Json) : Except String Json := do
 let vs ← row.getObjVal? "vertices" >>= Json.getArr?
 let vertices ← vs.toList.mapM fun (raw : Json)=>do
  let pair ← raw.getArr?
  let f ← pair[0]!.getStr?
  let n ← pair[1]!.getStr?
  SFT.Physics.CapabilityValues.heldLabel f n
 let es ← row.getObjVal? "edges" >>= Json.getArr?
 let edges ← es.toList.mapM fun (raw : Json)=>do
  let pair ← raw.getArr?
  let a ← pair[0]!.getNat? >>= SFT.Physics.CapabilityValues.count
  let b ← pair[1]!.getNat? >>= SFT.Physics.CapabilityValues.count
  pure (a,b)
 let g ← makeGraph vertices edges
 let a:=architecture g
 pure (Json.mkObj [("degrees",toJson (degrees g)),("components",toJson (components g)),("architecture",toJson [a.family,a.label])])
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2082_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let results:=rows.toList.map fun row=>match calculate row with
  | .ok x=>x
  | .error e=>Json.mkObj [("error",toJson e)]
 IO.println (Json.compress (toJson results))
