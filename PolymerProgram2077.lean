import SFT.Chemistry.PolymerMassAverage
import Lean
open SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations
open SFT.Chemistry.PolymerMassAverage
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
open SFT.Chemistry.PolymerNumberAverage
def runRow (j : Lean.Json) : Except String Lean.Json := do
 let raw ← j.getArr?
 let rows ← raw.toList.mapM fun r=>do
  let a ← r.getArr?
  let m ← scalarInput a[0]!
  let n ← a[1]!.getNat?
  if h:0<n then pure (m,(⟨n,h⟩ : Count)) else throw "invalid input count"
 return match makePopulation rows with
 | .error e => Lean.Json.mkObj [("error",Lean.toJson e)]
 | .ok p => let q:=massAverage p
            Lean.Json.mkObj [("ok",Lean.toJson [(chainCount p).value,q.numerator,q.denominator])]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2077_cases_input.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let outputs ← IO.ofExcept (rows.toList.mapM runRow)
 IO.println (Lean.Json.compress (Lean.toJson outputs))
