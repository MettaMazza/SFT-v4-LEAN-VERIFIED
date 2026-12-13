import SFT.Host.Utf8Read
import SFT.Chemistry.PolymerGelation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Chemistry SFT.Physics.CapabilityValues
def decodeBoundary (row : SFT.Host.EntryIO.Json) (name : String) : Except String (List PositiveCount) := do
 let values ← row.getObjVal? name >>= SFT.Host.EntryIO.Json.getArr?
 values.toList.mapM (fun (x : SFT.Host.EntryIO.Json)=>x.getNat? >>= count)
def calculate (row : SFT.Host.EntryIO.Json) : Except String PolymerGelation.Certificate := do
 let n ← row.getObjValAs? Nat "n"
 let vertices ← (List.range n).mapM (fun i=>heldLabel "polymer-monomer" (toString (i+1)))
 let es ← row.getObjVal? "edges" >>= SFT.Host.EntryIO.Json.getArr?
 let edges ← es.toList.mapM fun (raw : SFT.Host.EntryIO.Json)=>do
  let pair ← raw.getArr?
  let a ← pair[0]!.getNat? >>= count
  let b ← pair[1]!.getNat? >>= count
  pure (a,b)
 let g ← PolymerArchitecture.makeGraph vertices edges
 let inlet ← decodeBoundary row "inlet"
 let outlet ← decodeBoundary row "outlet"
 PolymerGelation.certificate g inlet outlet
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2083_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let results:=rows.toList.map fun row=>match calculate row with
  | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
  | .ok (label,component)=>SFT.Host.EntryIO.Json.mkObj [("label",SFT.Host.EntryIO.toJson [label.family,label.label]),("component",SFT.Host.EntryIO.toJson component)]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson results))
