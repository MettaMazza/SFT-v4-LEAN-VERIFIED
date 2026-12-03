import SFT.Physics.TeslaResonantTransfer
import Lean
open Lean SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations SFT.Physics.TeslaResonantTransfer
def scalarInput (j : Lean.Json) : Except String Scalar := do
 let a ← j.getArr?
 let n ← a[0]!.getInt?
 let d ← a[1]!.getNat?
 if hd : 0 < d then
  match n with
  | .ofNat n =>
   if hn : 0 < n then return .positive .forward (normalizePositive n d hn hd)
   else return .emptyOne
  | .negSucc n => return .positive .counter (normalizePositive (n+1) d (Nat.zero_lt_succ n) hd)
 else throw "zero denominator"
def partInput (j : Json) : Except String PartInput := do
 let a ← j.getArr?
 if (← a[0]!.getStr?)=="fraction" then
  return .fraction (← scalarInput (Json.arr #[a[1]!,a[2]!]))
 else return .other
def fractionJSON (q : PositiveFraction) : Json := toJson [q.numerator,q.denominator]
def calculate (j : Json) : Except String Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 if operation=="reach" then
  let count ← match a[1]! with
   | .bool b=>pure (SFT.Physics.GeneratorOperations.CountInput.boolean b)
   | v=>v.getInt? >>= fun n=>pure (.integer n)
  pure (toJson (← connectedPathReach count))
 else if operation=="part" then
  pure (fractionJSON (← exactPositivePart (← partInput a[1]!)))
 else
  let row ← resonantTransferLedger (← partInput a[1]!) (← partInput a[2]!) (← partInput a[3]!)
  pure (Json.mkObj [("input",fractionJSON row.input),("cavity",fractionJSON row.cavity),("delivered",fractionJSON row.delivered),("loss",fractionJSON row.loss),("reconstructed",fractionJSON row.reconstructed)])
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/tesla2091_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok value=>Json.mkObj [("ok",value)]
 IO.println (Json.compress (toJson outputs))
