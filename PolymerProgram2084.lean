import SFT.Chemistry.PolymerConformationSize
import Lean
open SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations
open SFT.Chemistry.PolymerConformationSize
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
 let raw ← j.getArr?
 let points ← raw.toList.mapM fun r=>do
  let coordinates ← r.getArr?
  coordinates.toList.mapM scalarInput
 return match squaredRadius points with
 | .error e => Lean.Json.mkObj [("error",Lean.toJson e)]
 | .ok q => Lean.Json.mkObj [("ok",Lean.toJson [q.numerator,q.denominator])]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2084_cases_input.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let outputs ← IO.ofExcept (rows.toList.mapM runRow)
 IO.println (Lean.Json.compress (Lean.toJson outputs))
