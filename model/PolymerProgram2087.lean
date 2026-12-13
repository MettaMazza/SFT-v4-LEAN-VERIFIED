import SFT.Host.Utf8Read
import SFT.Chemistry.PolymerMaterialsHandoff
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Chemistry.PolymerMaterialsHandoff
def calculate (j : SFT.Host.EntryIO.Json) : Except String Result := do
 let a ← j.getArr?
 let c ← a[0]!.getArr?
 let b ← a[1]!.getArr?
 handoff c.toList b.toList
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2087_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let results:=rows.toList.map fun row=>match calculate row with
  | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
  | .ok result=>SFT.Host.EntryIO.Json.mkObj [("ok",SFT.Host.EntryIO.Json.arr [SFT.Host.EntryIO.toJson [result.1.family,result.1.label],SFT.Host.EntryIO.toJson result.2.1,SFT.Host.EntryIO.toJson result.2.2])]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson results))
