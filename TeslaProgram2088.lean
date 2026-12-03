import SFT.Physics.TeslaBoundedCavity
import Lean
open Lean SFT.Physics.TeslaBoundedCavity
def positiveInput (j : Json) : Except String Count :=
 match j.getNat? with
 | .error _=>.error "a generated count must be positive"
 | .ok n=>if h:0<n then .ok ⟨n,h⟩ else .error "a generated count must be positive"
def calculate (j : Json) : Except String Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 if operation=="prefix" then
  let depth ← positiveInput a[2]!
  let cells ← positiveInput a[1]!
  pure (toJson (modePrefix cells depth))
 else
  let cells ← positiveInput a[1]!
  if operation=="round" then pure (toJson (roundTrip cells))
  else
   let mode ← positiveInput a[2]!
   pure (toJson (modePeriod cells mode))
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/tesla2088_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok value=>Json.mkObj [("ok",value)]
 IO.println (Json.compress (toJson outputs))
