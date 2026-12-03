import SFT.Chemistry.PolymerGelation
import Lean
open Lean SFT.Chemistry SFT.Physics.CapabilityValues
def decodeBoundary (row : Json) (name : String) : Except String (List PositiveCount) := do
 let values ← row.getObjVal? name >>= Json.getArr?
 values.toList.mapM (fun (x : Json)=>x.getNat? >>= count)
def calculate (row : Json) : Except String PolymerGelation.Certificate := do
 let n ← row.getObjValAs? Nat "n"
 let vertices ← (List.range n).mapM (fun i=>heldLabel "polymer-monomer" (toString (i+1)))
 let es ← row.getObjVal? "edges" >>= Json.getArr?
 let edges ← es.toList.mapM fun (raw : Json)=>do
  let pair ← raw.getArr?
  let a ← pair[0]!.getNat? >>= count
  let b ← pair[1]!.getNat? >>= count
  pure (a,b)
 let g ← PolymerArchitecture.makeGraph vertices edges
 let inlet ← decodeBoundary row "inlet"
 let outlet ← decodeBoundary row "outlet"
 PolymerGelation.certificate g inlet outlet
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2083_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let results:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok (label,component)=>Json.mkObj [("label",toJson [label.family,label.label]),("component",toJson component)]
 IO.println (Json.compress (toJson results))
