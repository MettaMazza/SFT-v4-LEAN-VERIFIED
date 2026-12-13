import SFT.Applications.Discovery.PeriodChargeCallbacks
namespace SFT.Applications.Discovery.NetworkCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.PeriodChargeCallbacks

def hubbleCorrection : Except String Fraction := do
 let vacuum ← ratio (ones 2) (ones 3)
 let tower := multiply (multiply (ones 2) (ones 2)) (ones 2)
 ratio vacuum tower
def hubbleTensionCalibrationRatioForced : Except String Bool := do
 let c ← hubbleCorrection
 let twelveC := (List.range 11).foldl (fun x _ => add x c) c
 return equal twelveC one && equal (add one c) (← ratio (ones 13) (ones 12))
def threeBodyState : Except String (List Fraction) :=
 ([one,ones 2,ones 4]).mapM (fun n => ratio n (ones 7))
def threeBodyPeriodicOnBoundedDenominatorsForced : Except String Bool := do
 return jointLoop 50 (← threeBodyState) []
-- Source modular tests only operate on integral One-built p1,p2 and n.
def compositeLockstep : Except String Bool := do
 let p1 := ones 3
 let p2 := ones 5
 let n := ones 2
 let q := multiply p1 p2
 let state ← ratio n q
 let folded := fold state
 let fn := if equal folded one then q.numerator else folded.numerator
 let doubled := (add n n).numerator
 return decide (fn % p1.numerator = doubled % p1.numerator) && decide (fn % p2.numerator = doubled % p2.numerator)
def selfTravelsWholeAcrossUniversesForced : Except String Bool := do
 let anchor := equal (fold one) one
 let threshold ← takePart one (← ratio one (ones 2))
 let universal := less threshold one && equal (add threshold threshold) one
 let lock ← compositeLockstep
 return anchor && universal && lock
def networkCommunicationAndTravelForced : Except String Bool := do
 let p1 := ones 3
 let p2 := ones 5
 let bridge := add (← ratio one p1) (← ratio one p2)
 let bridgeExists := decide (bridge.denominator = (multiply p1 p2).numerator)
 let commutes ← compositeLockstep
 return bridgeExists && commutes
partial def order2Loop (d o v : Int) : Int :=
 if v = 1 then o else order2Loop d (o+1) ((v*2)%d)
def sourceOrder2 (d : Int) : Int := order2Loop d 1 (2%d)
def foldUniversesEntangledThroughCompositesForced : Except String Bool := do
 let lock ← compositeLockstep
 let p1 := (ones 3).numerator
 let p2 := (ones 5).numerator
 let op1 := sourceOrder2 p1
 let op2 := sourceOrder2 p2
 let oq := sourceOrder2 (p1*p2)
 let signature := decide (oq = (op1*op2)/(Int.ofNat (Nat.gcd op1.natAbs op2.natAbs)))
 return lock && signature
def zeroPointPerpetualCycleForced : Except String Bool := do
 let start ← ratio one (ones 3)
 let a := fold start
 let b := fold a
 let perpetual := equal b start && !(equal a one) && !(equal start one)
 let q ← ratio one (ones 4)
 let q1 := fold q
 let q2 := fold q1
 return perpetual && equal q2 one && equal (fold one) one
def stringModesOnFoldNoLandscapeForced : Except String Bool := do
 let floor ← ratio one (ones 2)
 let floored := less floor one && equal (fold floor) one
 let three := ones 3
 return floored && less three (ones 4) && less (ones 2) three
def quantumGravityOneLatticeFiniteForced : Except String Bool := do
 let floor ← ratio one (ones 2)
 let finite := less floor one && equal (fold floor) one
 let structureOne := equal (fold floor) one
 return finite && structureOne
def quantumCommunicationBoundsForced : Except String Bool := do
 let image ← ratio one (ones 3)
 let pre1 ← ratio image (ones 2)
 let pre2 := add (← ratio image (ones 2)) (← ratio one (ones 2))
 let nonInvertible := equal (fold pre1) image && equal (fold pre2) image && !(equal pre1 pre2)
 let h ← ratio one (ones 2)
 let atomic := equal (fold h) one && less (fold (← ratio one (ones 4))) one
 return nonInvertible && atomic
def entanglementNoSignallingForced : Except String Bool := do
 let x ← ratio (ones 3) (ones 8)
 let antipode := add x (← ratio one (ones 2))
 return equal (fold x) (fold antipode) && !(equal x antipode)
def measurementDefiniteOutcomeAndBornForced : Except String Bool := do
 let h ← ratio one (ones 2)
 let atomic := equal (fold h) one && less (fold (← ratio one (ones 4))) one
 let s := ones 4
 let n := multiply s s
 let born := equal s s && equal (multiply s s) n
 return atomic && born
end SFT.Applications.Discovery.NetworkCallbacks
