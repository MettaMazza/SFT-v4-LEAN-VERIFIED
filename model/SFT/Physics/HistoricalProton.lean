import SFT.Physics.HistoricalScale

namespace SFT.Physics.HistoricalProton
open LeptonIntervals RestoredComparisons
set_option maxRecDepth 50000
set_option maxHeartbeats 100000000

-- Keep the structural count and its external conversion separate.
def unitQ := normalize 1 1 (by decide)
def third := normalize 1 3 (by decide)
def structural : Except String Rat :=
 LeptonRatios.divide (multiply (normalize 3 1 (by decide))
   (subtract unitQ (normalize 2 3 (by decide)))) (subtract unitQ half)
def scale := normalize 918076336945 1000000000 (by decide)
def scaled := structural.map (fun x => multiply x scale)
def fallback := normalize 93827208816 51099895 (by decide)
def closeTo (a b tolerance : Rat) : Bool :=
 !(add a tolerance).blt b && !(add b tolerance).blt a

theorem structuralCount : structural = .ok (normalize 2 1 (by decide)) := rfl
theorem externalConversion :
 scaled = .ok (normalize 183615267389 100000000 (by decide)) := rfl
theorem fallbackTolerance :
 scaled.map (fun x => closeTo x fallback (normalize 1 1000000 (by decide))) = .ok true := rfl
theorem convertedMiss :
 (do
   let x ← scaled
   compareBounds (x,x) (← codata)) = .ok (false,false) := rfl

-- Cross-multiply the two positive sides of x³ + x/6 ≤ x² + 1/485.
-- The lower grid numerator n represents [n/d,(n+1)/d].
def side (n d : Nat) : Bool :=
 decide (2910*n^3 + 485*n*d^2 ≤ 2910*n^2*d + 6*d^3)
def changes (n d : Nat) : Bool := side n d != side (n+1) d
def starts := ((List.range 998).map (fun i => i+1)).filter (fun n => changes n 1000)
def tighten : Nat → Nat → Nat → Nat × Nat
 | 0,n,d => (n,d)
 | steps+1,n,d =>
   let left := 2*n
   let den := 2*d
   tighten steps (if changes left den then left else left+1) den

def pureRoot (n : Nat) : Except String Rat := do
 let (a,d) := tighten 60 n 1000
 unless changes n 1000 && changes a d do throw "lost cubic bracket"
 if h : 0 < 2*d then return normalize (Int.ofNat (2*a+1)) (2*d) h
 else throw "empty denominator"

def pureRatio : Except String Rat := do
 let e ← pureRoot 13
 LeptonRatios.divide third (multiply e e)

theorem threeChanges :
 (changes 13 1000 && changes 193 1000 && changes 793 1000) = true := by decide

def roots (fine : Bool) : List Bounds :=
 if fine then TerminalProtonComparison.refinedBrackets else ProtonComparison.refinedBrackets

-- Take the reciprocal extrema in opposite orders for the subtraction.
def base (fine corrected : Bool) : Except String Bounds := do
 let e ← LeptonRatios.atIndex (roots fine) 0
 let m ← LeptonRatios.atIndex (roots fine) 1
 let inv := fun (x : Rat) => LeptonRatios.divide unitQ (multiply x x)
 let lo ← inv e.2
 let hi ← inv e.1
 if corrected then
   let ml ← inv m.2
   let mh ← inv m.1
   return (multiply third (subtract lo mh),multiply third (subtract hi ml))
 return (multiply third lo,multiply third hi)

def retained (order : Nat) (transport : Bool) : Except String Rat := do
 let inverse ← AlphaRatio.inverseFineStructure (some (.integer (.ofNat order)))
 let alpha ← LeptonRatios.divide unitQ (BoundaryGrowth.asFraction inverse)
 let leading := multiply (normalize 53 30 (by decide)) (multiply alpha alpha)
 let factor := if transport then add unitQ (multiply (normalize 2 135 (by decide)) alpha) else unitQ
 return subtract unitQ (multiply leading factor)

def dressed (fine corrected : Bool) (order : Nat) (transport : Bool) : Except String Bounds := do
 let b ← base fine corrected
 let r ← retained order transport
 unless zero.blt r do throw "nonpositive retention"
 return (multiply b.1 r,multiply b.2 r)

def insideTarget (result : Except String Bounds) : Except String (Bool × Bool) := do
 compareBounds (← result) (← codata)

theorem earlierIdentity : base false true = ProtonComparison.protonRatioInterval := rfl
theorem retentionIdentity : retained 4 true = TerminalProton.retention := rfl
theorem laterIdentity : dressed true true 4 true = TerminalProtonComparison.protonRatioInterval := rfl
theorem pureScale :
 (pureRatio.map fun x => HistoricalScale.within (x,x) (normalize 18452357 10000 (by decide))
    (normalize 18452358 10000 (by decide))) = .ok true := rfl
theorem pureRoundedAccuracy :
 (pureRatio.map fun x => HistoricalScale.aboveByPPM (x,x) (normalize 183615 100 (by decide))
    (normalize 4850 1 (by decide)) (normalize 4950 1 (by decide))) = .ok true := rfl
theorem refinedEarlierMiss : insideTarget (base true true) = .ok (false,false) := rfl
theorem coarserSuccessorFits : insideTarget (dressed false true 4 true) = .ok (true,true) := rfl
theorem needsMuonTerm : insideTarget (dressed true false 4 true) = .ok (false,false) := rfl

def orderResults (fine transport : Bool) : Except String (List (Bool × Bool)) :=
 [1,2,3,4].mapM fun k => insideTarget (dressed fine true k transport)
def fits := List.replicate 4 (true,true)
def misses := List.replicate 4 (false,false)
theorem leadingCoarse : orderResults false false = .ok misses := rfl
theorem leadingFine : orderResults true false = .ok misses := rfl
theorem fullCoarse : orderResults false true = .ok fits := rfl
theorem fullFine : orderResults true true = .ok fits := rfl
-- Apply each historical inner classification to identical row values.
-- The paired replay also checks the exact returned labels and errors.
def retainedLabel : Except String String → Bool
 | .ok _ => true
 | .error _ => false

def labels (centre width : String) : Bool × Bool :=
 let row : SFT.Host.Canonical.Value := .object [("value",.text centre),("standard_uncertainty",.text width)]
 let record : SFT.Host.Canonical.Value := .object [("source",.object [("row",row)])]
 (retainedLabel (ProtonComparisonMeasurement.protonClassificationRow row),
  retainedLabel (TerminalProtonMeasurement.classificationFromRecord record))

theorem archivedLabels : labels "1836.152673426" "0.000000032" = (true,true) := rfl
theorem bothContained : labels "1836.24" "0.1" = (false,true) := rfl
theorem bothDistant : labels "100" "0.1" = (true,false) := rfl
theorem earlierOnly : labels "1836.3254488124" "0.000000001" = (false,false) := rfl
end SFT.Physics.HistoricalProton
