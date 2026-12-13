import SFT.Host.Utf8Read
import SFT.Chemistry.PolymerArchitecture
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Chemistry.PolymerArchitecture
def calculate (row : SFT.Host.EntryIO.Json) : Except String SFT.Host.EntryIO.Json := do
 let vs ← row.getObjVal? "vertices" >>= SFT.Host.EntryIO.Json.getArr?
 let vertices ← vs.toList.mapM fun (raw : SFT.Host.EntryIO.Json)=>do
  let pair ← raw.getArr?
  let f ← pair[0]!.getStr?
  let n ← pair[1]!.getStr?
  SFT.Physics.CapabilityValues.heldLabel f n
 let es ← row.getObjVal? "edges" >>= SFT.Host.EntryIO.Json.getArr?
 let edges ← es.toList.mapM fun (raw : SFT.Host.EntryIO.Json)=>do
  let pair ← raw.getArr?
  let a ← pair[0]!.getNat? >>= SFT.Physics.CapabilityValues.count
  let b ← pair[1]!.getNat? >>= SFT.Physics.CapabilityValues.count
  pure (a,b)
 let g ← makeGraph vertices edges
 let a:=architecture g
 pure (SFT.Host.EntryIO.Json.mkObj [("degrees",SFT.Host.EntryIO.toJson (degrees g)),("components",SFT.Host.EntryIO.toJson (components g)),("architecture",SFT.Host.EntryIO.toJson [a.family,a.label])])
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2082_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let results:=rows.toList.map fun row=>match calculate row with
  | .ok x=>x
  | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson results))
