import SFT.Chemistry.PolymerStepGrowth
import Lean
open Lean
open SFT.Chemistry.PolymerStepGrowth
abbrev J := Lean.Json
def runCase (row : J) : Except String J := do
 let xs ← row.getArr?
 let n ← xs[0]!.getNat?
 let b ← xs[1]!.getNat?
 let initial ← SFT.Physics.CapabilityValues.count n
 let bonds ← if b==0 then pure none else do
  let held ← SFT.Physics.CapabilityValues.count b
  pure (some held)
 match chainCount initial bonds with
 | .ok result=>pure (Lean.Json.mkObj [("count",toJson result.value)])
 | .error e=>pure (Lean.Json.mkObj [("error",toJson e)])
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2080_cases_input.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let results ← IO.ofExcept (rows.toList.mapM runCase)
 IO.println (Lean.Json.compress (toJson results))
