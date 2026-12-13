import SFT.Host.Utf8Read
import SFT.Chemistry.PolymerDegradation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Physics.CapabilityValues SFT.Chemistry.PolymerDegradation
def calculate (j : SFT.Host.EntryIO.Json) : Except String Bool := do
 let a ← j.getArr?
 let initial ← a[0]!.getNat? >>= count
 let fs ← a[1]!.getArr?
 let fragments ← fs.toList.mapM (fun x=>x.getNat? >>= count)
 let released ← match a[2]! with
  | .null=>pure none
  | value=>do let n ← value.getNat? >>= count; pure (some n)
 balance initial fragments released
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2086_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let results:=rows.toList.map fun row=>match calculate row with
  | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
  | .ok value=>SFT.Host.EntryIO.Json.mkObj [("ok",SFT.Host.EntryIO.toJson value)]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson results))
