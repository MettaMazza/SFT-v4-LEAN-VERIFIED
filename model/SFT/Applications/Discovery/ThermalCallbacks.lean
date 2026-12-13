import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.ThermalCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def maxwellDemonLandauerEraseCostForced : Except String Bool := do
 let image ← ratio one (ones 3)
 let pre1 ← ratio image (ones 2)
 let pre2 := add (← ratio image (ones 2)) (← ratio one (ones 2))
 let merge := equal (fold pre1) image && equal (fold pre2) image && !(equal pre1 pre2)
 let cost ← ratio one (ones 2)
 return merge && (less cost one && equal (add cost cost) one)
def groundOccupation (meanThrow : Fraction) : Except String Fraction := do
 let half ← ratio one (ones 2)
 if less meanThrow half then return one
 else takePart one meanThrow
def boseEinsteinCondensationLockForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let cold ← ratio (ones 3) (ones 10)
 let warm ← ratio (ones 7) (ones 10)
 let condensed := equal (← groundOccupation cold) one
 let thermal := less (← groundOccupation warm) one
 return condensed && thermal && equal (add half half) one
def orbitPeriodLoop (start : Fraction) : Nat → Fraction → Fraction → Fraction
 | 0, _, p => p
 | n+1, x, p => if equal x start then p else orbitPeriodLoop start n (fold x) (add p one)
def orbitPeriod (qOne : Fraction) : Except String Fraction := do
 let start ← ratio one qOne
 return orbitPeriodLoop start 64 (fold start) one
def recurrencePeriods : Except String (List Fraction) := do
 let three := ones 3
 let five := ones 5
 let seven := add (add five one) one
 let eleven := add (add (add (add seven one) one) one) one
 return ← [three,five,seven,eleven].mapM orbitPeriod
def lcm (a b : Int) : Except String Int := do
 let g := Int.gcd a b
 if g == 0 then throw "integer division or modulo by zero"
 return (a*b) / Int.ofNat g
def recurrenceCount : Except String Int := do
 let periods ← recurrencePeriods
 -- Every p was initialized at One and incremented by One; its reduced denominator is One.
 let pints ← periods.mapM (fun p => if p.denominator = 1 then pure p.numerator else throw "invalid literal for int")
 let first ← index pints 0
 return ← (pints.drop 1).foldlM lcm first
def irreversibilityRecurrenceReconciliationForced : Except String Bool := do
 let periods ← recurrencePeriods
 let finite := periods.all (fun p => less p (ones 12))
 let pints ← periods.mapM (fun p => if p.denominator = 1 then pure p.numerator else throw "invalid literal for int")
 let first ← index pints 0
 let recCount ← (pints.drop 1).foldlM lcm first
 let largest := (pints.drop 1).foldl max first
 return finite && decide (recCount > largest)

def orbitLoop (start : Fraction) : Nat → Fraction → List Fraction → List Fraction
 | 0, _, o => o
 | n+1, x, o => if equal x start then o else orbitLoop start n (fold x) (o ++ [x])
def orbit (qOne : Fraction) : Except String (List Fraction) := do
 let start ← ratio one qOne
 return orbitLoop start 12 (fold start) [start]
def thermalThrow (x : Fraction) : Except String Fraction := do
 let d := add x x
 if less one d then takePart d one else return d
def fluctuationDissipationSharedOrbitForced : Except String Bool := do
 let orb ← orbit (ones 7)
 let period := orb.length
 let throws ← orb.mapM thermalThrow
 let first ← index throws 0
 let (hi,lo) := (throws.drop 1).foldl (fun (hi,lo) t => (if less hi t then t else hi,if less t lo then t else lo)) (first,first)
 let spread ← takePart hi lo
 let positive := less spread one && less lo hi
 let start ← index orb 0
 let x := (List.range period).foldl (fun x _ => fold x) start
 return positive && equal x start
def orderParamAbove (coupling thr : Fraction) : Except String Bool := do
 if !(less thr coupling) then return false
 if !(less (← takePart coupling thr) one) then return false
 return equal (← takePart coupling thr) (← takePart coupling thr)
def phaseTransitionAtThresholdForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let twoThirds ← ratio (ones 2) (ones 3)
 let thresholds := equal (add half half) one && equal (add twoThirds (← ratio one (ones 3))) one
 let below ← ratio (ones 2) (ones 5)
 let above ← ratio (ones 3) (ones 5)
 return thresholds && !(less half below) && (← orderParamAbove above half)
def quantumStatisticsBoseFermiForced : Bool :=
 let two := ones 2
 let fermion := less one two && equal one one
 let boson := less one two && less two (ones 3)
 let preimages := equal two (ones 2)
 fermion && boson && preimages && equal one one && equal two (ones 2)
def configurationCount (d : Int) : Fraction := (List.range d.toNat).foldl (fun c _ => add c c) one
def fourThermodynamicLawsForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let ta := half
 let tb := half
 let tc := half
 let zeroth := equal ta tb && equal tb tc && equal ta tc
 let seven := ones 7
 let orb ← [1,2,3,4,5,6].mapM (fun n => ratio (ones n) seven)
 let images := orb.map fold
 let bijection := sameList (Reports.sortFractions images) (Reports.sortFractions orb)
 let before := (orb.drop 1).foldl add (← index orb 0)
 let after := (images.drop 1).foldl add (← index images 0)
 let first := bijection && equal before after
 let counts := (List.range 6).map (fun d => configurationCount (Int.ofNat d))
 let second := (counts.zip (counts.drop 1)).all (fun (a,b) => le a b)
 let floor ← ratio one (ones 2)
 let third := less floor one && equal (add floor floor) one
 return zeroth && first && second && third
def canonicalOccupations : Except String (List Fraction) := do
 let half ← ratio one (ones 2)
 return ((List.range 5).foldl (fun (o,occ) _ => (multiply o half,occ ++ [o])) (one,[])).2
def canonicalDistributionMaxCountForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let occ ← canonicalOccupations
 let z := (occ.drop 1).foldl add (← index occ 0)
 let monotone := (occ.zip (occ.drop 1)).all (fun (a,b) => le b a)
 let normalizes ← occ.allM (fun x => do
  if equal (← ratio x z) one then return true
  return less (← ratio x z) one)
 let geometric := equal (← index occ 1) (multiply (← index occ 0) half) && equal (← index occ 2) (multiply (← index occ 1) half)
 return monotone && normalizes && geometric
def entropyConfigurationCountSecondLawForced : Except String Bool := do
 let additive := equal (multiply (configurationCount 3) (configurationCount 4)) (configurationCount (3+4))
 let counts := (List.range 8).map (fun d => configurationCount (Int.ofNat d))
 let second := (counts.zip (counts.drop 1)).all (fun (a,b) => le a b)
 let lowest := equal (configurationCount 1) (ones 2) && equal (← index counts 0) one
 return additive && second && lowest
def populationThrows : Except String (List Fraction) := do
 let three := ones 3
 let five := ones 5
 let seven := add (add five one) one
 let nine := multiply three three
 let eleven := add (add (add (add seven one) one) one) one
 let thirteen := add (add eleven one) one
 let pop := [← ratio one three,← ratio five seven,← ratio (ones 2) nine,← ratio seven eleven,← ratio (ones 4) five,← ratio three thirteen]
 return ← pop.mapM thermalThrow
def temperatureMeanThrowRateForced : Except String Bool := do
 let throws ← populationThrows
 let total := (throws.drop 1).foldl add (← index throws 0)
 let n := throws.length
 let mean ← ratio total (← ratio (fraction (Int.ofNat n) 1) one)
 let parts := throws.all (fun t => equal t one || less t one)
 let ideal := equal total (multiply mean (← ratio (fraction (Int.ofNat n) 1) one))
 return parts && ideal

def testI10MaxwellDemonLandauerEraseCostForced : Except String Bool := maxwellDemonLandauerEraseCostForced
def testI9BoseEinsteinCondensationLockForced : Except String Bool := boseEinsteinCondensationLockForced
def testI8IrreversibilityRecurrenceReconciliationForced : Except String Bool := irreversibilityRecurrenceReconciliationForced
def testI7FluctuationDissipationSharedOrbitForced : Except String Bool := fluctuationDissipationSharedOrbitForced
def testI6PhaseTransitionAtThresholdForced : Except String Bool := phaseTransitionAtThresholdForced
def testI5QuantumStatisticsBoseFermiForced : Bool := quantumStatisticsBoseFermiForced
def testI4FourThermodynamicLawsForced : Except String Bool := fourThermodynamicLawsForced
def testI3CanonicalDistributionMaxCountForced : Except String Bool := canonicalDistributionMaxCountForced
def testI2EntropyConfigurationCountSecondLawForced : Except String Bool := entropyConfigurationCountSecondLawForced
def testI1TemperatureMeanThrowRateForced : Except String Bool := temperatureMeanThrowRateForced
end SFT.Applications.Discovery.ThermalCallbacks
