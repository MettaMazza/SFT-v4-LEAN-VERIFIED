import SFT.Host.Utf8Read
import SFT.Physics.TeslaBoundedCavity
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Physics.TeslaBoundedCavity
def positiveInput (j : SFT.Host.EntryIO.Json) : Except String Count :=
 match j.getNat? with
 | .error _=>.error "a generated count must be positive"
 | .ok n=>if h:0<n then .ok ⟨n,h⟩ else .error "a generated count must be positive"
def calculate (j : SFT.Host.EntryIO.Json) : Except String SFT.Host.EntryIO.Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 if operation=="prefix" then
  let depth ← positiveInput a[2]!
  let cells ← positiveInput a[1]!
  pure (SFT.Host.EntryIO.toJson (modePrefix cells depth))
 else
  let cells ← positiveInput a[1]!
  if operation=="round" then pure (SFT.Host.EntryIO.toJson (roundTrip cells))
  else
   let mode ← positiveInput a[2]!
   pure (SFT.Host.EntryIO.toJson (modePeriod cells mode))
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/tesla2088_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
  | .ok value=>SFT.Host.EntryIO.Json.mkObj [("ok",value)]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson outputs))
