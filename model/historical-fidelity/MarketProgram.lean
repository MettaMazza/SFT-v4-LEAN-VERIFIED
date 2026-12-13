import SFT.Historical.Market
open HistoricalMarket HistoricalSearch HistoricalDerivation HistoricalFidelity SFT.Foundation.ExactOperations
def decimal (r : Ratio) := r.1.toFloat/r.2.toFloat
def rounded8 (r : Ratio) := (2*100000000*r.1+r.2)/(2*r.2)
def main : IO Unit := do
 let train := prices.extract 0 20
 let test := prices.extract 20 30
 let scale := prices.foldl max 0 * 11 / 10
 let some (p,q,loss) := fit train scale 300 | throw (IO.userError "empty sweep")
 let some (sp,sq,sl) := fit train scale 300 false | throw (IO.userError "empty strict sweep")
 IO.println s!"Strict p<q sweep best={sp}/{sq} train={rounded8 sl} reported 63/64 train={rounded8 (errorAt train scale 63 64)}"
 let held := errorAt test scale (advance q 20 p) q
 let constant := test.foldl (fun s v => s+squareDiff v train[19]!) 0
 let mut lag := 0
 for i in [20:30] do lag := lag+squareDiff prices[i]! prices[i-1]!
 let base := (constant,10*scale^2)
 let lagged := (lag,10*scale^2)
 let strat := strategy test (fun i => decide (scale*advance q (20+i) p > q*test[i-1]!))
 let hold := reduce test[9]! test[0]!
 IO.println s!"Report sweep scale={scale}/20 best={p}/{q} train={rounded8 loss} test={rounded8 held} fixed={rounded8 base} lagged={rounded8 lagged} (MSE times 10^8)"
 IO.println s!"Report strategy={strat} hold={hold}"
 let trainingScale := train.foldl max 0 * 11 / 10
 let some (a,b,_) := fit train trainingScale 300 | throw (IO.userError "empty control")
 IO.println s!"Training-only scale={trainingScale}/20 best={a}/{b} test={rounded8 (errorAt test trainingScale (advance b 20 a) b)}"
 let hits := scan train 500
 let some h := choose hits | throw (IO.userError "empty directional sweep")
 let some x := part? h.p h.q | throw (IO.userError "invalid winner")
 let some _ := findDerivation x | throw (IO.userError "missing derivation")
 let start := advance h.q 21 h.p
 let correct := score test start h.q
 let ret := strategy test (fun i => decide (advance h.q i start > advance h.q (i-1) start))
 IO.println s!"Program sweep positives={hits.size} best={repr h} orbit={summary x 501}"
 IO.println s!"Program directions={correct}/9 strategy={ret} factor={decimal ret} hold={hold}"
 let mut power := 2
 while power*20 ≤ prices.foldl max 0 do power := 2*power
 for i in [:10] do
   let y := walk (21+i) x
   let z := advance h.q i start
   unless y.numerator*h.q == z*y.denominator do throw (IO.userError "Fold implementation mismatch")
   IO.println s!"step={21+i} predicted={reduce (power*z) h.q} observed={reduce test[i]! 20}"
 unless (sp,sq)==(63,64) && rounded8 sl==2235651 && rounded8 held==1147607 &&
        rounded8 base==20986 && less base held && less loss sl && p==q &&
        strat==hold && hold==(1975,1908) && hits.size==61514 &&
        (h.p,h.q,h.wins,h.per)==(94,327,17,some 36) && correct==5 &&
        ret==(403268181156,398435024675) && less ret hold do
   throw (IO.userError "archived market comparison failed")
 let some (good,depth,n,u,v) := tracker prices | throw (IO.userError "tracker failed")
 IO.println s!"Tracker on bundled backtest fixture only: positives={good} depth={depth} hits={n}/29 ranks={u},{v}"
 unless (tracker #[]).isNone && (tracker #[1]).isNone && (tracker #[0,1]).isNone do
   throw (IO.userError "tracker boundary failure")
