import SFT.Physics.MatterAuthoritativeWitnesses
import SFT.Physics.TerminalCKMMeasurement

namespace SFT.Physics.HistoricalCKM
open LeptonIntervals QuarkComparison VacuumLedgerProofs
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000

-- The two snapshots have identical centres and asymmetric widths in these
-- four rows. The offline census checks the following integers against both.
def data : List (String × Nat × Nat × Nat × Nat) :=
 [("sin_theta12",22501,68,68,100000),("sin_theta23",4183,69,79,100000),
  ("sin_theta13",3732,85,90,1000000),("jarlskog",312,12,13,10000000)]

def target (width : Nat) (r : String × Nat × Nat × Nat × Nat) : Except String Interval := do
 let (_,c,l,u,d) := r
 if hd : 0<d then
  if !(width*l<c) then throw "nonpositive lower endpoint"
  pure (square (normalize (Int.ofNat (c-width*l)) d hd),
        square (normalize (Int.ofNat (c+width*u)) d hd))
 else throw "zero scale"

-- Cross root precision with the extra term. Retain all four predictions,
-- including the two that inherit the change through s23 squared.
def predict (fine extra : Bool) : Except String (List Interval) := do
 let (down,up) ← if fine then TerminalQuarkRoots.refinedQuarkRoots else QuarkComparison.refinedQuarkRoots
 let d0 ← LeptonRatios.atIndex down 0
 let d1 ← LeptonRatios.atIndex down 1
 let d2 ← LeptonRatios.atIndex down 2
 let u1 ← LeptonRatios.atIndex up 1
 let u2 ← LeptonRatios.atIndex up 2
 let x ← squareRatioInterval d0 d1
 let dl ← LeptonRatios.divide d1.1 d2.2
 let du ← LeptonRatios.divide d1.2 d2.1
 let ul ← LeptonRatios.divide u1.1 u2.2
 let uu ← LeptonRatios.divide u1.2 u2.1
 let offset ← if extra then TerminalCKM.slopeContribution else pure zero
 let lo := add (subtract dl uu) offset
 let hi := add (subtract du ul) offset
 if !zero.blt lo || hi.blt lo then throw "invalid positive slope bounds"
 let y := (square lo,square hi)
 let zl ← LeptonRatios.divide (multiply x.1 y.1) (wholeRatio 6)
 let zu ← LeptonRatios.divide (multiply x.2 y.2) (wholeRatio 6)
 let z := (zl,zu)
 if !x.2.blt (normalize 1 2 (by decide)) || !y.2.blt (normalize 1 2 (by decide)) ||
    !z.2.blt (normalize 1 3 (by decide)) then throw "monotonicity domain"
 let f := fun a => multiply a (subtract (wholeRatio 1) a)
 let jl := multiply (multiply (f x.1) (f y.1)) (multiply zl (square (subtract (wholeRatio 1) zu)))
 let ju := multiply (multiply (f x.2) (f y.2)) (multiply zu (square (subtract (wholeRatio 1) zl)))
 pure [x,y,z,(jl,ju)]

def earlier : Except String (List Interval) := do
 let p ← ckmPredictionIntervals
 pure [p.s12Squared,p.s23Squared,p.s13Squared,p.jarlskogSquared]

def later : Except String (List Interval) := do
 let p ← TerminalCKMComparison.predictionIntervals
 pure [p.s12Squared,p.s23Squared,p.s13Squared,p.jarlskogSquared]

def sourceTargets (laterRecord : Bool) : Except String (List Interval) := do
 let id := "PDG-2025-CKM-MATRIX"
 let rows ← if laterRecord then TerminalMatterRecords.sourceRowsFromRecord TerminalMatterRecords.registeredRecord id
            else MatterAuthoritativeRecords.sourceRowsFromRecord MatterAuthoritativeWitnesses.registeredRecord id
 data.mapM fun r => do
   TerminalCKMMeasurement.threeSigmaSquared (← RunningConvergenceMeasurement.field rows r.1)

def compareRows (fine extra : Bool) (width : Nat) : Except String (List Bool) := do
 let predictions ← predict fine extra
 let targets ← data.mapM (target width)
 unless predictions.length == targets.length do throw "missing CKM row"
 pure ((predictions.zip targets).map fun pair => overlaps pair.1 pair.2)

end SFT.Physics.HistoricalCKM
