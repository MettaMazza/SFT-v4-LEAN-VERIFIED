import SFT.Historical.Wright
open HistoricalWright HistoricalMarket HistoricalSearch HistoricalDerivation HistoricalFidelity SFT.Foundation.ExactOperations

def main : IO Unit := do
 let some half := part? 1 2 | unreachable!
 unless summary half 2 == some (1,1,2) do throw (IO.userError "floor failure")
 let n := 2^56
 for b in [10,100,1000,10000,100000] do
   let m := max 1 (n.toFloat/b.toFloat).toUInt64.toNat
   let (a,q) := triangularLoss n m
   let ratio := a.toFloat/q.toFloat/(b^3).toFloat
   IO.println s!"1/{b} binary64 modes={m} exact floor={floorModes n 1 b} triangular loss={reduce a q} ratio to inverse cube={ratio}"
 for v in [0,1,2,4,6,8,10] do
   if v>0 then
     let some x := part? v 10 | unreachable!
     unless (orbit x).isSome do throw (IO.userError "calibration orbit failed")
   IO.println s!"natural calibration {v}/10: {10*v*v}"
 for v in [0,1,2,3,5] do IO.println s!"pocket calibration {v}: {5.56*v.toFloat*v.toFloat} pN"
 for q in [1009,7] do
   let some x := part? 1 q | unreachable!
   let some o := orbit x 2000 | throw (IO.userError "noise orbit failed")
   IO.println s!"1/{q} period={o.period}"
   if q==1009 then
     for i in [1:11] do
       let y := walk i x
       let a := y.numerator.toFloat/y.denominator.toFloat-0.5
       IO.println s!"sample={i} displacement={a} pocket pN={if i≤5 then some (a*0.1) else none}"
 -- The report leaves R symbolic. Report the coefficient per metre of radius.
 for g in [10,5,1] do
   let (m,f,c) := physical 56 1 g false
   IO.println s!"square model per metre of radius, gap={g} modes={m} pN={f} reference={c} sum={f+c}"
 for g in [10,5,2] do
   let (m,f,c) := physical 49 0.0254 g true
   unless m == nearestEven (g*10^13) 2103 do throw (IO.userError "rounding mismatch")
   IO.println s!"pocket gap={g} modes={m} pN={f} reference={c} ratio={f/c}"
   if g==5 then
     let some x := part? m (2^49) | unreachable!
     let some p := findDerivation x | throw (IO.userError "pocket derivation failed")
     IO.println s!"pocket calibration state {describe p}"
