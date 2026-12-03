import SFT.Chemistry.DegreeOfPolymerization
import Lean
open SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations
open SFT.Chemistry.DegreeOfPolymerization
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
def runRow (j : Lean.Json) : Except String Lean.Json := do
 let a ← j.getArr?
 let total ← scalarInput a[0]!
 let unitMass ← scalarInput a[1]!
 let terminal ← if a[2]! == Lean.Json.null then pure none else do pure (some (← scalarInput a[2]!))
 return match degree total unitMass terminal with
 | .error e => Lean.Json.mkObj [("error",Lean.toJson e)]
 | .ok p => Lean.Json.mkObj [("ok",Lean.toJson [p.numerator,p.denominator])]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2075_cases_input.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let outputs ← IO.ofExcept (rows.toList.mapM runRow)
 IO.println (Lean.Json.compress (Lean.toJson outputs))
