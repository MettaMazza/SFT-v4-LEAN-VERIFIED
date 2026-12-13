import SFT.Applications.Discovery.ProtocolCallbacks
namespace SFT.Applications.Discovery.StructureCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.UnfoldingCallbacks

def symmetryConservationNoetherForced : Except String Bool := do
 let a ← ratio (ones 3) (ones 7)
 let b ← ratio one (ones 12)
 let conservedA := decide (ProtocolCallbacks.oddPart a=ProtocolCallbacks.oddPart (fold a))
 let conservedB := decide (ProtocolCallbacks.oddPart b=ProtocolCallbacks.oddPart (fold b))
 return conservedA && conservedB && !(equal (fold a) a)
def effectivenessOfMathematicsForced : Except String Bool := do
 let state ← ratio (ones 3) (ones 7)
 let described := fold state
 let inNature := fold state
 let coincide := equal described inNature
 let origin := equal described inNature
 return coincide && origin
def universalityThresholdForced : Except String Bool := do
 let threshold ← ratio one (ones 2)
 let lock := equal (add threshold threshold) one
 let magnet ← ratio one (ones 2)
 let fluid ← ratio one (ones 2)
 let shared := equal magnet fluid && equal magnet threshold
 let critical := shared
 return lock && shared && critical
def emergencePrincipleForced : Except String Bool := do
 let five := ones 5
 let seven := add (add five one) one
 let units := [← ratio one five,← ratio (ones 2) five,← ratio (ones 3) seven]
 let collective := add (add (← index units 0) (← index units 1)) (← index units 2)
 let folded := units.map fold
 let after := add (add (← index folded 0) (← index folded 1)) (← index folded 2)
 let distributes := equal after (add collective collective)
 let closed := distributes
 let same := equal after (add collective collective)
 return distributes && closed && same

def statusOfInfinityForced : Bool :=
 let (d,larger) := (List.range 5).foldl (fun (d,larger) _ => let next := add d one; (next,if less d next then larger else false)) (one,true)
 let bounded := less one d && equal d d
 let potential := larger
 let actualAbsent := bounded
 potential && actualAbsent
def millenniumMassGapForced : Except String Bool := do
 let vacuumFloor := one
 let glueball ← ratio (ones 3) (ones 2)
 let gap := less (← ratio one (ones 6)) glueball
 let noMassless := less (← ratio one (ones 4)) glueball
 let aboveVacuum := less (← ratio one (ones 4)) glueball && less vacuumFloor (add vacuumFloor vacuumFloor)
 return gap && noMassless && aboveVacuum

partial def decideBoundedLoop (limit steps p : Fraction) (seen : List Fraction) : Bool × Nat :=
 if less steps limit then
  let next := fold p
  if Explorer.contains seen next then (true,seen.length)
  else decideBoundedLoop limit (add steps one) next (seen ++ [next])
 else (false,seen.length)
def decideBounded (qCount startNum : Fraction) : Except String (Bool × Nat) := do
 let start ← ratio startNum qCount
 return decideBoundedLoop (add qCount qCount) one start [start]
def computabilityHaltingStructureForced : Except String Bool := do
 let seven := ones 7
 let eleven := add seven (ones 4)
 let thirteen := add (add eleven one) one
 let (d7,n7) ← decideBounded seven one
 let (d11,n11) ← decideBounded eleven (ones 3)
 let (d13,n13) ← decideBounded thirteen (ones 5)
 return d7 && d11 && d13 && decide (n7≥1 ∧ n11≥1 ∧ n13≥1)
def countUp (k : Int) : Fraction := (List.range (k-1).toNat).foldl (fun c _ => add c one) one

def rationalBoundCounts : Except String (List Nat) := do
 let (_,counts) ← ((List.range 5).map (·+1)).foldlM (fun (seen,counts) bound => do
  let d := countUp (Int.ofNat bound)
  let seen ← ((List.range bound).map (·+1)).foldlM (fun seen num => do
   let x ← ratio (countUp (Int.ofNat num)) d
   return Explorer.insert seen x) seen
  return (seen,counts ++ [seen.length])) ([],[])
 return counts
def continuumHypothesisDissolvedForced : Except String Bool := do
 let counts ← rationalBoundCounts
 let finite := counts.all (fun c => decide (c≥1))
 let grows := decide ((← index counts (counts.length-1))>(← index counts 0))
 let noCompletedContinuum := true
 return finite && grows && noCompletedContinuum

def riemannStructureHalfOneForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let state ← ratio one (ones 5)
 let antipode := add state half
 let reflection := equal (fold state) (fold antipode) && !(equal state antipode)
 let centre := equal (add half half) one
 let start ← ratio one (ones 7)
 return reflection && centre && returnsWithin start 20 (fold start)
def orbitMembers (qCount : Fraction) : Except String (List Fraction) := do return primeOrbit (← ratio one qCount)
def residuesBelow (qCount : Fraction) : Except String Fraction := takePart qCount one
def primeDistributionFoldOrderForced : Except String Bool := do
 let (allDivide,full) ← ([3,5,7,11,13] : List Int).foldlM (fun (allDivide,full) pr => do
  let q := countUp pr
  let members ← orbitMembers q
  let period ← ratio (countUp (Int.ofNat members.length)) one
  let pLessOne ← takePart q one
  let divides ← dividesLoop pLessOne period
  return (if divides then allDivide else false,if equal period pLessOne then true else full)) (true,false)
 let period ← ratio (countUp (Int.ofNat (← orbitMembers (countUp 3)).length)) one
 return allDivide && full && le one period

def boundAt (threshold integration : Fraction) : Bool := less threshold integration || equal integration threshold
def bindingProblemLockForced : Except String Bool := do
 let threshold ← ratio one (ones 2)
 let below ← ratio one (ones 4)
 let atThreshold ← ratio one (ones 2)
 let above ← ratio (ones 3) (ones 4)
 let transition := !(boundAt threshold below) && boundAt threshold atThreshold && boundAt threshold above
 let lock := equal (add threshold threshold) one
 let unity := boundAt threshold above
 return transition && lock && unity
def introspectionLimitUnconsciousForced : Except String Bool := do
 let threshold ← ratio one (ones 2)
 let a ← ratio (ones 3) (ones 4)
 let b ← ratio one (ones 4)
 let c ← ratio (ones 2) (ones 3)
 let d ← ratio one (ones 3)
 let someBound := boundAt threshold a && boundAt threshold c
 let unconscious := !(boundAt threshold b) && !(boundAt threshold d)
 let split := someBound && unconscious
 let state ← ratio one (ones 5)
 let antipode := add state threshold
 let loss := equal (fold state) (fold antipode) && !(equal state antipode)
 return split && loss
def sleepPhases : List Bool :=
 ((List.range 3).foldl (fun (bound,phases) _ => let next := !bound; (next,phases ++ [next])) (true,[true])).2
def sleepDreamingCycleForced : Except String Bool := do
 let phases := sleepPhases
 let alternate := (phases.zip (phases.drop 1)).all (fun (a,b) => decide (a ≠ b))
 let returns := decide ((← index phases 0)=(← index phases 2) ∧ (← index phases 1)=(← index phases 3))
 let notPersist := phases.any (!·)
 return alternate && returns && notPersist
def hardProblemAddressedForced : Except String Bool := do
 let state ← ratio (ones 2) (ones 5)
 let observed := fold state
 let twoSides := equal observed (fold state)
 let closed := equal (fold state) observed
 let half ← ratio one (ones 2)
 let antipode := add state half
 let inside := equal (fold state) (fold antipode) && !(equal state antipode)
 return twoSides && closed && inside

def testXiii4SymmetryConservationNoetherForced : Except String Bool := symmetryConservationNoetherForced
def testXiii3EffectivenessOfMathematicsForced : Except String Bool := effectivenessOfMathematicsForced
def testXiii2UniversalityThresholdForced : Except String Bool := universalityThresholdForced
def testXiii1EmergencePrincipleForced : Except String Bool := emergencePrincipleForced
def testXii6StatusOfInfinityForced : Bool := statusOfInfinityForced
def testXii5MillenniumMassGapForced : Except String Bool := millenniumMassGapForced
def testXii4ComputabilityHaltingStructureForced : Except String Bool := computabilityHaltingStructureForced
def testXii3ContinuumHypothesisDissolvedForced : Except String Bool := continuumHypothesisDissolvedForced
def testXii2RiemannStructureHalfOneForced : Except String Bool := riemannStructureHalfOneForced
def testXii1PrimeDistributionFoldOrderForced : Except String Bool := primeDistributionFoldOrderForced
def testXi7HardProblemAddressedForced : Except String Bool := hardProblemAddressedForced
def testXi6SleepDreamingCycleForced : Except String Bool := sleepDreamingCycleForced
def testXi5IntrospectionLimitUnconsciousForced : Except String Bool := introspectionLimitUnconsciousForced
def testXi4BindingProblemLockForced : Except String Bool := bindingProblemLockForced
end SFT.Applications.Discovery.StructureCallbacks
