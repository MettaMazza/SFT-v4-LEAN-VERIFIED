import SFT.Host.Utf8Read
import SFT.Chemistry.PolymerConformationSize
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations
open SFT.Chemistry.PolymerConformationSize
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
def runRow (j : SFT.Host.EntryIO.Json) : Except String SFT.Host.EntryIO.Json := do
 let raw ← j.getArr?
 let points ← raw.toList.mapM fun r=>do
  let coordinates ← r.getArr?
  coordinates.toList.mapM scalarInput
 return match squaredRadius points with
 | .error e => SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
 | .ok q => SFT.Host.EntryIO.Json.mkObj [("ok",SFT.Host.EntryIO.toJson [q.numerator,q.denominator])]
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/polymer2084_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let outputs ← IO.ofExcept (rows.toList.mapM runRow)
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson outputs))
