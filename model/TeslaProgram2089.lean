import SFT.Host.Utf8Read
import SFT.Physics.TeslaOddQuarter
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Physics.TeslaOddQuarter
open SFT.Physics.GeneratorOperations (CountInput)
def countInput (j : SFT.Host.EntryIO.Json) : Except String CountInput :=
 match j with
 | .bool b=>.ok (.boolean b)
 | _=>j.getInt? >>= fun n=>pure (.integer n)
def calculate (j : SFT.Host.EntryIO.Json) : Except String SFT.Host.EntryIO.Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 let input ← countInput a[1]!
 if operation=="predecessor" then pure (SFT.Host.EntryIO.toJson (← predecessor input))
 else if operation=="odd" then pure (SFT.Host.EntryIO.toJson (← oddQuarterCount input))
 else
  let (first,last,quarters) ← boundaryRoles input
  pure (SFT.Host.EntryIO.Json.arr [SFT.Host.EntryIO.toJson first,SFT.Host.EntryIO.toJson last,SFT.Host.EntryIO.toJson quarters])
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/tesla2089_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
  | .ok value=>SFT.Host.EntryIO.Json.mkObj [("ok",value)]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson outputs))
