import SFT.Historical.NumberProblems
open HistoricalNumbers HistoricalSearch HistoricalDerivation HistoricalCorrespondence SFT.Foundation.ExactOperations

def main : IO Unit := do
 unless (trajectory 3 6).isNone && trajectory 3 7 == some (7,16) do
   throw (IO.userError "descent cap control failed")
 let some (longest,highest) := descent 200000 | throw (IO.userError "descent cap reached")
 IO.println s!"200000 starts reached 1. Longest={longest} highest={highest}"
 let (counts,twins) := pairCounts 100000
 let mut worst := (0,1000000000)
 let mut checked := 0
 let mut total := 0
 for e in [4:100001:2] do
   let n := counts[e]!
   if n==0 then throw (IO.userError s!"no pair at {e}")
   if n<worst.2 then worst := (e,n)
   total := total+n
   checked := checked+1
 unless checked==49999 && worst==(4,1) && twins==1224 do throw (IO.userError "prime census mismatch")
 IO.println s!"even targets={checked} unordered representations={total} first minimum={worst} twin pairs={twins}"
 let some half := part? 1 2 | unreachable!
 let mut fixed := 0
 for q in [2:201] do
   for p in [1:q] do
     let some x := part? p q | unreachable!
     let some y := (takePart one x).toOption | throw (IO.userError "reflection rejected")
     unless unison x y == unison x half do throw (IO.userError "axis mismatch")
     if unison x y then fixed := fixed+1
 unless fixed==100 do throw (IO.userError "axis count failed")
 IO.println s!"self-antipodal inputs={fixed}/19900, all reduce to 1/2"
 -- V2 assigns each real component directly. Retain that provenance.
 let heights := [14134725,21022040,25010858,30424876,32935062]
 IO.println s!"supplied imaginary coordinates in millionths={heights}, assigned real parts={heights.map fun _ => (1,2)}"
 for d in [:8] do
   let x := diluteN d one
   unless x.numerator==1 && x.denominator==2^d && (orbit x).isSome do
     throw (IO.userError "finite cascade mismatch")
 IO.println "Seven halvings reach 1/128. The eighth reaches 1/256."
