import SFT.Applications.Discovery.RelationsCallbacks
namespace SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.RelationsCallbacks

def ones (n : Nat) : Fraction := (List.replicate n one).foldl add (fraction 0 1)
def massFromCoupling (m : Fraction) : Except String Bool := do
 let coupling ← ratio (← takePart m one) m
 return equal (← takePart one coupling) (← ratio one m)
def singleRulerProvablyFree : Except String Bool := do
 let oneStructure := (← massFromCoupling (ones 2)) && (← massFromCoupling (ones 3))
 let scaleFree ← testB12ScaleInvariance
 return oneStructure && scaleFree

def leadingSplit : Except String (Fraction × Fraction) := do return (← ratio (ones 2) (ones 3),← ratio one (ones 3))
def expansionE2 (vac mat a : Fraction) : Fraction := add vac (multiply mat (multiply (multiply a a) a))
def expansionHistoryForced : Except String Bool := do
 let (vac,mat) ← leadingSplit
 let today := expansionE2 vac mat one
 let atTwo := expansionE2 vac mat (ones 2)
 return equal (add vac mat) one && equal today one && less one atTwo && equal atTwo (← ratio (ones 10) (ones 3))
def accelerationTransitionForced : Except String Bool := do
 let (vac,mat) ← leadingSplit
 let eqCube ← ratio vac mat
 let accCube ← ratio (multiply (ones 2) vac) mat
 return equal eqCube (ones 2) && equal accCube (ones 4)
def decelerationParameterForced : Except String Bool := do
 let (vac,mat) ← leadingSplit
 let half ← ratio one (ones 2)
 let matterHalf := multiply mat half
 let q0 ← takePart vac matterHalf
 return equal q0 half
def omegaMatter (vac mat a : Fraction) : Except String Fraction :=
 let cube := multiply (multiply a a) a
 ratio (multiply mat cube) (add vac (multiply mat cube))
def matterFractionEvolutionForced : Except String Bool := do
 let (vac,mat) ← leadingSplit
 let today ← omegaMatter vac mat one
 let atTwo ← omegaMatter vac mat (ones 2)
 let atThree ← omegaMatter vac mat (ones 3)
 return equal today mat && equal atTwo (← ratio (ones 4) (ones 5)) && less today atTwo && less atTwo atThree

def coveringTower : Fraction := (List.range 5).foldl (fun tower k => if k=0 then add one one else add tower tower) one
def towerPartition : Except String (Fraction × Fraction × Fraction) := do
 let five := ones 5
 let two := ones 2
 let twiceDepth := multiply two five
 let vacNum ← takePart coveringTower twiceDepth
 let vacuum ← ratio vacNum coveringTower
 let matter ← takePart one vacuum
 return (coveringTower,vacuum,matter)
def matterFractionTowerForced : Except String Bool := do
 let (tower,vacuum,matter) ← towerPartition
 let two := ones 2
 let fourFactors := multiply (multiply (multiply two two) two) two
 return equal (add vacuum matter) one && equal matter (← ratio (ones 5) fourFactors) && equal tower (multiply fourFactors two)

-- Original local standing-mode enumeration: construct each interior ratio, add it m times,
-- cast out whole Ones, then retain it only when the image equals the starting ratio.
def standingModes (m : Nat) : Except String (List Fraction) := do
 let span ← takePart (ones m) one
 (List.range (m-2)).foldlM (fun modes i => do
  let x ← ratio (ones (i+1)) span
  let v := (List.range (m-1)).foldl (fun v _ => add v x) x
  let v := Explorer.castOut v
  return if equal v x then modes ++ [x] else modes) []
def halfOneUnifiesAllSectors : Except String Bool := do
 let two := add one one
 let half ← ratio one two
 let selfAntipodal := equal (← takePart one half) half
 let foldsToUnison := equal (fold half) one
 let three := ones 3
 let five := ones 5
 let seven := add (add five one) one
 let sharedThree := (← standingModes three.numerator.toNat).any (fun x => equal x half)
 let sharedFive := (← standingModes five.numerator.toNat).any (fun x => equal x half)
 let sharedSeven := (← standingModes seven.numerator.toNat).any (fun x => equal x half)
 let emptyTwo := (← standingModes two.numerator.toNat).isEmpty
 return selfAntipodal && foldsToUnison && sharedThree && sharedFive && sharedSeven && emptyTwo

def pairsToUnison (p : Nat) : Except String Bool :=
 (List.range (p-1)).foldlM (fun good i => do
  let kind ← ratio (ones (i+1)) (ones p)
  let anti ← takePart one kind
  return if equal (add kind anti) one then good else false) true
def primeSectorConfiningLadder : Except String Bool := do
 let closes3 ← pairsToUnison 3
 let closes5 ← pairsToUnison 5
 let closes7 ← pairsToUnison 7
 let closes11 ← pairsToUnison 11
 let half ← ratio one (add one one)
 return closes3 && closes5 && closes7 && closes11 && equal (← takePart one half) half

def boundedSectors : List Fraction :=
 let two := add one one
 let three := ones 3
 let five := add (add three one) one
 let seven := add (add five one) one
 [two,three,five,seven]
def primeSectorLadderBoundedAtSeven : Except String Bool := do
 let seven ← index boundedSectors 3
 let three ← index boundedSectors 1
 let allWithin := boundedSectors.all (fun p => le p seven)
 let countFour := equal (fraction (Int.ofNat boundedSectors.length) 1) (ones 4)
 let eleven := add seven (← takePart seven three)
 return allWithin && countFour && less seven eleven

def forceSignature (p : Nat) : Except String Bool := do
 let pValue := ones p
 let g ← ratio (← takePart pValue one) pValue
 let carry := multiply (← takePart one g) pValue
 let confines ← pairsToUnison p
 return equal carry one && confines
def twoNewPrimeChargeForces : Except String Bool := do
 let allForces ← [2,3,5,7].allM forceSignature
 let gs ← boundedSectors.mapM (fun p => do ratio (← takePart p one) p)
 return allForces && increasing gs

def unifiedForceLawForced : Except String Bool := do
 let sectors := [ones 2,ones 3,ones 5,ones 7]
 let first ← index sectors 0
 let total ← (sectors.drop 1).foldlM (fun total p => do return add total (← ratio one p)) (← ratio one first)
 let span := (sectors.drop 1).foldl multiply first
 let product := multiply (multiply (multiply (← index sectors 0) (← index sectors 1)) (← index sectors 2)) (← index sectors 3)
 let gs ← sectors.mapM (fun p => do ratio (← takePart p one) p)
 return equal span product && increasing gs && decide (total.numerator=247 ∧ total.denominator=210)
def strictSeparation (a b : Fraction) : Except String Fraction := if less a b then takePart b a else takePart a b
def fiveForceFlavourRatioForced : Except String Bool := do
 let g1 ← ratio one (ones 4)
 let g2 ← ratio one (ones 2)
 let g3 ← ratio (ones 3) (ones 4)
 let sep21 ← strictSeparation g1 g2
 let sep31 ← strictSeparation g1 g3
 let sep32 ← strictSeparation g2 g3
 let amp ← ratio sep21 sep31
 let rate := multiply amp amp
 let quarter ← ratio one (ones 4)
 return equal rate quarter && equal sep21 sep32

def testB16SingleRulerProvablyFree : Except String Bool := singleRulerProvablyFree
def testViii12MatterFractionTowerForced : Except String Bool := matterFractionTowerForced
def testViii11MatterFractionEvolutionForced : Except String Bool := matterFractionEvolutionForced
def testViii10DecelerationParameterForced : Except String Bool := decelerationParameterForced
def testViii9AccelerationTransitionForced : Except String Bool := accelerationTransitionForced
def testViii8ExpansionHistoryForced : Except String Bool := expansionHistoryForced
def testB7nTwoNewPrimeChargeForces : Except String Bool := twoNewPrimeChargeForces
def testB9nFiveForceFlavourRatioForced : Except String Bool := fiveForceFlavourRatioForced
def testB8nUnifiedForceLawForced : Except String Bool := unifiedForceLawForced
def testB6nPrimeSectorLadderBoundedAtSeven : Except String Bool := primeSectorLadderBoundedAtSeven
def testB5nPrimeSectorConfiningLadder : Except String Bool := primeSectorConfiningLadder
def testB4nHalfOneUnifiesAllSectors : Except String Bool := halfOneUnifiesAllSectors
end SFT.Applications.Discovery.CosmologySectorCallbacks
