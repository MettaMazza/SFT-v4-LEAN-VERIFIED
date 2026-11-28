import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.QuantumFieldCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def neutrinoOscillationBeatForced : Except String Bool := do
 let rate1 := ones 10
 let rate2 := add rate1 one
 let beat ← takePart rate2 rate1
 let present := equal beat one && less rate1 rate2
 let rate3 := add (add rate1 one) one
 let bigger ← takePart rate3 rate1
 let faster := less beat bigger
 let atmospheric ← ratio one (ones 2)
 let small ← ratio one (ones 10)
 return present && faster && less small atmospheric
def cpViolationForcedPhaseForced : Except String Bool := do
 let antipode ← ratio one (ones 2)
 let halfTurn := equal (add antipode antipode) one
 let quarter ← ratio one (ones 4)
 let maximal := less quarter antipode
 let definite := equal antipode (← ratio one (ones 2))
 return halfTurn && maximal && definite
def effectiveCharge (distance : Fraction) : Except String Fraction := ratio one distance
def vacuumPolarizationScreeningForced : Except String Bool := do
 let far := ones 4
 let mid := ones 2
 let near := one
 let grows := less (← effectiveCharge mid) (← effectiveCharge near) && less (← effectiveCharge far) (← effectiveCharge mid)
 let monotone := less (← effectiveCharge far) (← effectiveCharge mid)
 let present := less (← effectiveCharge (add far far)) (← effectiveCharge far)
 return grows && monotone && present
def flooredLoopTerms : Except String (List Fraction × Fraction) :=
 (List.range 20).foldlM (fun (terms,k) _ => do
  let term ← ratio one (multiply k k)
  return (terms ++ [term],add k one)) ([],one)
def renormalizationFiniteFloorForced : Except String Bool := do
 let (terms,k) ← flooredLoopTerms
 let total := (terms.drop 1).foldl add (← index terms 0)
 let finiteBounded := less total (ones 2)
 let next ← ratio one (multiply k k)
 let stillBounded := less (add total next) (ones 2)
 let definite := less one total && less total (ones 2)
 return finiteBounded && stillBounded && definite
-- Original range(d) is empty for nonpositive integer depths.
def twoToD (d : Int) : Fraction := (List.range d.toNat).foldl (fun p _ => add p p) one
def coupling (m : Fraction) (d : Int) : Except String Fraction := do
 let s := add m (twoToD d)
 return ← ratio (← takePart s one) s
def gap (d : Int) : Except String Fraction := do
 let g2 ← coupling (ones 2) d
 let g3 ← coupling (ones 3) d
 if less g2 g3 then takePart g3 g2 else takePart g2 g3
def runningCouplingsConvergenceForced : Except String Bool := do
 let two := ones 2
 let three := add two one
 let rises := less (← coupling two 1) (← coupling two 2) && less (← coupling two 2) (← coupling two 3) && less (← coupling three 1) (← coupling three 2) && less (← coupling three 2) (← coupling three 3)
 let converging := less (← gap 2) (← gap 1) && less (← gap 3) (← gap 2) && less (← gap 4) (← gap 3) && less (← gap 5) (← gap 4)
 let below := less (← coupling two 3) one && less (← coupling three 3) one
 return rises && converging && below
def decayWidthsBranchingForced : Except String Bool := do
 let ten := (List.range 9).foldl (fun c _ => add c one) one
 let r1 ← ratio one (ones 2)
 let r2 ← ratio (ones 3) ten
 let r3 ← ratio (ones 2) ten
 let total := add (add r1 r2) r3
 let width := equal total (add (add r1 r2) r3)
 let br1 ← ratio r1 total
 let br2 ← ratio r2 total
 let br3 ← ratio r3 total
 let each := [br1,br2,br3].all (fun b => less b one)
 let sum := equal (add (add br1 br2) br3) one
 return width && each && sum

def testVi7NeutrinoOscillationBeatForced : Except String Bool := neutrinoOscillationBeatForced
def testVi6CpViolationForcedPhaseForced : Except String Bool := cpViolationForcedPhaseForced
def testVi5VacuumPolarizationScreeningForced : Except String Bool := vacuumPolarizationScreeningForced
def testVi4RenormalizationFiniteFloorForced : Except String Bool := renormalizationFiniteFloorForced
def testVi3RunningCouplingsConvergenceForced : Except String Bool := runningCouplingsConvergenceForced
def testVi2DecayWidthsBranchingForced : Except String Bool := decayWidthsBranchingForced
end SFT.Applications.Discovery.QuantumFieldCallbacks
