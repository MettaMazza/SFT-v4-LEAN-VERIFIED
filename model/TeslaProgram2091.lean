import SFT.Host.Utf8Read
import SFT.Physics.TeslaResonantTransfer
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations SFT.Physics.TeslaResonantTransfer
def scalarInput (j : SFT.Host.EntryIO.Json) : Except String Scalar := do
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
def partInput (j : SFT.Host.EntryIO.Json) : Except String PartInput := do
 let a ← j.getArr?
 if (← a[0]!.getStr?)=="fraction" then
  return .fraction (← scalarInput (SFT.Host.EntryIO.Json.arr [a[1]!,a[2]!]))
 else return .other
def fractionJSON (q : PositiveFraction) : SFT.Host.EntryIO.Json := SFT.Host.EntryIO.toJson [q.numerator,q.denominator]
def calculate (j : SFT.Host.EntryIO.Json) : Except String SFT.Host.EntryIO.Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 if operation=="reach" then
  let count ← match a[1]! with
   | .bool b=>pure (SFT.Physics.GeneratorOperations.CountInput.boolean b)
   | v=>v.getInt? >>= fun n=>pure (.integer n)
  pure (SFT.Host.EntryIO.toJson (← connectedPathReach count))
 else if operation=="part" then
  pure (fractionJSON (← exactPositivePart (← partInput a[1]!)))
 else
  let row ← resonantTransferLedger (← partInput a[1]!) (← partInput a[2]!) (← partInput a[3]!)
  pure (SFT.Host.EntryIO.Json.mkObj [("input",fractionJSON row.input),("cavity",fractionJSON row.cavity),("delivered",fractionJSON row.delivered),("loss",fractionJSON row.loss),("reconstructed",fractionJSON row.reconstructed)])
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/tesla2091_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
  | .ok value=>SFT.Host.EntryIO.Json.mkObj [("ok",value)]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson outputs))
