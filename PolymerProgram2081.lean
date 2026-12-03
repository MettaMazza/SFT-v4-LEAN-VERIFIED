import SFT.Chemistry.CopolymerComposition
import Lean
open Lean SFT.Chemistry.CopolymerComposition
def calculate (row : Json) : Except String (List (String×SFT.Foundation.ExactOperations.PositiveFraction)) := do
  let pairs ← row.getArr?
  let labels ← pairs.toList.mapM fun raw=>do
   let pair ← raw.getArr?
   let family ← pair[0]!.getStr?
   let name ← pair[1]!.getStr?
   SFT.Physics.CapabilityValues.heldLabel family name
  composition labels
def runCase (row : Json) : Json :=
 match calculate row with
 | .error e=>Json.mkObj [("error",toJson e)]
 | .ok values=>Json.mkObj [("composition",toJson (values.map fun (name,q)=>Json.arr #[toJson name,toJson q.numerator,toJson q.denominator]))]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2081_cases_input.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 IO.println (Lean.Json.compress (toJson (rows.toList.map runCase)))
