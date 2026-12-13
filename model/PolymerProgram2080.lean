import SFT.Host.Utf8Read
import SFT.Chemistry.PolymerStepGrowth
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean
open SFT.Chemistry.PolymerStepGrowth
abbrev J := SFT.Host.EntryIO.Json
def runCase (row : J) : Except String J := do
 let xs ← row.getArr?
 let n ← xs[0]!.getNat?
 let b ← xs[1]!.getNat?
 let initial ← SFT.Physics.CapabilityValues.count n
 let bonds ← if b==0 then pure none else do
  let held ← SFT.Physics.CapabilityValues.count b
  pure (some held)
 match chainCount initial bonds with
 | .ok result=>pure (SFT.Host.EntryIO.Json.mkObj [("count",SFT.Host.EntryIO.toJson result.value)])
 | .error e=>pure (SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)])
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2080_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let results ← IO.ofExcept (rows.toList.mapM runCase)
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson results))
