import SFT.Historical.Intervals
import SFT.Historical.Approximation
open HistoricalApproximation HistoricalDerivation SFT.Foundation.ExactOperations

def main : IO Unit := do
 let x : Float := 3.141592653589793 / 4
 let a := approximate x 1e-5
 let b := approximate x 1e-3
 let c := summary (normalizePart 355 452 (by decide) (by decide)) 30
 let d := summary (normalizePart 11 14 (by decide) (by decide)) 4
 unless a == some (355,452) && b == some (11,14) &&
        c == some (2,28,30) && d == some (1,3,4) &&
        (summary (normalizePart 355 452 (by decide) (by decide)) 29).isNone &&
        (approximate 0 1e-5).isNone && (approximate 1.1 1e-5).isNone &&
        mediants 0.5 0 1000 0 1 1 1 == (1,2) do
   throw (IO.userError "circle comparison failed")
 IO.println s!"{a} {c}"
 IO.println s!"{b} {d}"
 let xs := HistoricalIntervals.tree 15 (0,1) (1,1)
 unless xs.length == 32767 && (xs.zip xs.tail).all (fun (u,v) => HistoricalIntervals.lt u v) do
   throw (IO.userError "mediant census failed")
 IO.println s!"{xs.length} strictly increasing mediants"
 for (l,h) in HistoricalIntervals.examples do
   let some (p,q) := HistoricalIntervals.interval l h | throw (IO.userError "empty interval result")
   if hp : 0 < p then
     if hq : p ≤ q then
       let some result := summary (normalizePart p q hp hq) 1000 | throw (IO.userError "orbit cap")
       IO.println s!"{l} {h} {(p,q)} {result}"
     else throw (IO.userError "upper bound")
   else throw (IO.userError "lower bound")
