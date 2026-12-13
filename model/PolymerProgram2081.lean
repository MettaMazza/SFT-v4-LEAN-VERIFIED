import SFT.Host.Utf8Read
import SFT.Chemistry.CopolymerComposition
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Chemistry.CopolymerComposition
def calculate (row : SFT.Host.EntryIO.Json) : Except String (List (String×SFT.Foundation.ExactOperations.PositiveFraction)) := do
  let pairs ← row.getArr?
  let labels ← pairs.toList.mapM fun raw=>do
   let pair ← raw.getArr?
   let family ← pair[0]!.getStr?
   let name ← pair[1]!.getStr?
   SFT.Physics.CapabilityValues.heldLabel family name
  composition labels
def runCase (row : SFT.Host.EntryIO.Json) : SFT.Host.EntryIO.Json :=
 match calculate row with
 | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
 | .ok values=>SFT.Host.EntryIO.Json.mkObj [("composition",SFT.Host.EntryIO.toJson (values.map fun (name,q)=>SFT.Host.EntryIO.Json.arr [SFT.Host.EntryIO.toJson name,SFT.Host.EntryIO.toJson q.numerator,SFT.Host.EntryIO.toJson q.denominator]))]
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2081_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson (rows.toList.map runCase)))
