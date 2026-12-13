import SFT.Historical.Market
open HistoricalMarket
def cents (s : String) : Option Int := do
 let neg := s.startsWith "-"
 let [whole,part] := (if neg then (s.drop 1).toString else s).splitOn "." | none
 guard (part.length == 2)
 let n : Int := (← whole.toNat?)*100 + (← part.toNat?)
 return if neg then -n else n

-- Conservative closed envelopes allow half a cent of display rounding
-- and either tie direction at the quantizer. Scale is expressed in cents.
def feasible (actual forecast depth rank : Nat) : Bool :=
 let next := advance 100 (depth+1) rank
 -- Intersect scale bounds from the displayed current price, its quantized
 -- rank, the forecast and the rule scale >= 1.1 times the current price.
 let lower := [(100*(2*actual-1),2*rank+1),(50*(2*forecast-1),next),(11*(2*actual-1),20)]
 let upper := [(100*(2*actual+1),2*rank-1),(50*(2*forecast+1),next)]
 lower.all fun a => upper.all fun b => decide (a.1*b.2 ≤ b.1*a.2)

def main (args : List String) : IO Unit := do
 let lines ← IO.FS.lines args.head!
 let mut old := 0
 let mut later := 0
 for line in lines.extract 1 lines.size do
   match line.splitOn "," with
   | [_,ticker,"forward_forced",price,forecast,d,ds] =>
     let some (a,b,n) := (do pure (← cents price,← cents forecast,← d.toNat?) : Option _) | throw (IO.userError "bad later row")
     let ranks := (List.range 100).map (·+1) |>.filter (feasible a.toNat b.toNat n)
     IO.println s!"{ticker} later layout depth={n} denominators={ds} feasible final ranks={ranks} forecast ranks={ranks.map (advance 100 (n+1))}"
     later := later+1
   | [_,ticker,price,pred,err,forecast,f] =>
     let some (a,b,c,y) := (do pure (← cents price,← cents pred,← cents err,← cents forecast) : Option _) | throw (IO.userError "bad earlier row")
     let some [p,q] := (f.splitOn "/").mapM String.toNat? | throw (IO.userError "bad fraction")
     unless a-b==c && p>0 && p≤q do throw (IO.userError "error or fraction")
     -- Test the report's stated 29 and 30 steps at one unknown scale.
     let x := advance q 29 p
     let z := step q x
     let compatible := (2*b-1)*z ≤ (2*y+1)*x && (2*y-1)*x ≤ (2*b+1)*z
     IO.println s!"{ticker} earlier layout error cents={c} ranks={x},{z}/{q} common scale possible={compatible}"
     old := old+1
   | _ => throw (IO.userError "unknown layout")
 unless old==7 && later==2 do throw (IO.userError "row count")
