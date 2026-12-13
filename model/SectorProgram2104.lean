import SFT.Host.Utf8Read
import SFT.Physics.NewSectorBeta
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Physics SFT.Physics.NewSectorBeta
def countInput (j : SFT.Host.EntryIO.Json) : Except String GeneratorOperations.CountInput :=
 match j with
 | .bool b => .ok (.boolean b)
 | v => v.getInt? >>= fun n=>pure (.integer n)
def ratJson (q : Rat) : SFT.Host.EntryIO.Json := SFT.Host.EntryIO.toJson [SFT.Host.EntryIO.toJson q.num,SFT.Host.EntryIO.toJson q.den]
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/sector2104_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let outputs ← rows.toList.mapM fun row=>do
  let input ← IO.ofExcept (countInput row)
  pure (match sectorBetaSlope input with
   | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
   | .ok r=>SFT.Host.EntryIO.Json.mkObj [("ok",ratJson r)])
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson outputs))
