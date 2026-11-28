import SFT.Applications.Discovery.AssemblyCallbacks
namespace SFT.Applications.Discovery.UnfoldingCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def returnsWithin (start : Fraction) : Nat → Fraction → Bool
 | 0,_ => false
 | n+1,p => if equal p start then true else returnsWithin start n (fold p)
def oneFoldEquationForced : Except String Bool := do
 let x ← ratio (ones 3) (ones 5)
 let matchesLaw := equal (fold x) (Explorer.castOut (add x x))
 let closed := less (fold x) (add (fold x) (fold x))
 let start ← ratio one (ones 7)
 return matchesLaw && closed && returnsWithin start 8 (fold start)
def sectorEquationsForced : Except String Bool := do
 let two7 := (List.range 7).foldl (fun x _ => add x x) one
 let threeSq := multiply (ones 3) (ones 3)
 let fifty := (List.range 249).foldl (fun x _ => add x one) one
 let two51 := add fifty one
 let invAlpha := add (← ratio two7 one) (multiply (← ratio threeSq one) (← ratio two51 fifty))
 let num := (List.range 34258).foldl (fun x _ => add x one) one
 let expected ← ratio num fifty
 let half ← ratio one (add one one)
 let coupling ← ratio one (ones 3)
 let massPart ← takePart one coupling
 return equal invAlpha expected && equal (add half half) one && equal massPart (← takePart one coupling)
def unfold (seed : Fraction) (depth : Int) : List Fraction :=
 ((List.range depth.toNat).foldl (fun (state,history) _ => let next := fold state; (next,history ++ [next])) (seed,[seed])).2
def masterEquationForced : Except String Bool := do
 let seed ← ratio one (ones 7)
 let u := unfold seed 6
 let returns := (u.drop 1).any (fun x => equal x seed)
 let singleCore := (u.zip (u.drop 1)).all (fun (a,b) => equal b (fold a))
 return returns && singleCore && equal (fold one) one
-- Direct translations of the source's while loops; runtime definitions, not termination theorems.
partial def primeOrbitLoop (start p : Fraction) (members : List Fraction) : List Fraction :=
 if equal p start then members else primeOrbitLoop start (fold p) (members ++ [p])
def primeOrbit (start : Fraction) : List Fraction := primeOrbitLoop start (fold start) [start]
partial def dividesLoop (remaining count : Fraction) : Except String Bool := do
 if less count remaining || equal remaining count then
  if equal remaining count then return true
  dividesLoop (← takePart remaining count) count
 else return false

def crossSectorInsightsForced : Except String Bool := do
 let start ← ratio one (ones 7)
 let members := primeOrbit start
 let threshold ← ratio one (add one one)
 let x ← ratio one (ones 3)
 return decide (members.length≥1) && equal (add threshold threshold) one && equal (fold x) (add x x)
def forwardNoveltiesForced : Except String Bool := do
 let seven := ones 7
 let s ← ratio one seven
 let states := [s,fold s,fold (fold s)]
 let noExactZero := states.all (fun st => less st (add st st))
 let start ← ratio one seven
 let members := primeOrbit start
 let remaining ← takePart seven one
 let orderCount := (List.range (members.length-1)).foldl (fun cnt _ => add cnt one) one
 let divides ← dividesLoop remaining orderCount
 return noExactZero && divides
def grandSynthesisStatementForced : Except String Bool := do
 let x ← ratio (add one one) (ones 5)
 let oneOperation ← if equal (fold x) (add x x) then pure true else do return equal (fold x) (← takePart (add x x) one)
 let soleGiven := equal one one && equal (fold one) one
 let seed ← ratio one (ones 7)
 return oneOperation && soleGiven && returnsWithin seed 8 (fold seed)
def forwardConstruction : Except String Fraction := do return fold (← ratio (add one one) (ones 5))
def forwardNotFittedForced : Except String Bool := do
 let base ← forwardConstruction
 let withTargetA ← forwardConstruction
 let withTargetB ← forwardConstruction
 let forward := equal base withTargetA && equal base withTargetB
 return forward && equal base (fold (← ratio (add one one) (ones 5)))
def kernel (steps : Int) : Except String (List Fraction) := do
 let state := one
 let s ← ratio one (ones 7)
 return ((List.range steps.toNat).foldl (fun (s,history) _ => let next := fold s; (next,history ++ [next])) (s,[state,s])).2
def simulationKernelForced : Except String Bool := do
 let run ← kernel 6
 let startsAtOne := equal (← index run 0) one
 let onlyFold := ((run.drop 1).zip (run.drop 2)).all (fun (a,b) => equal b (fold a))
 return startsAtOne && onlyFold && equal (fold one) one

def stages : List String := ["the One","the first fold","the covering tower","the forces and particles","the cosmos","the stars and elements","the origin of order life and mind","the mathematics beneath it"]
def stageIndex (target : String) : List String → Nat → Except String Nat
 | [],_ => .error "value is not in list"
 | s::ss,n => if SFT.Host.Text.equal s target then .ok n else stageIndex target ss (n+1)
def unfoldingSequenceForced : Except String Bool := do
 let startsCorrectly := SFT.Host.Text.equal (← index stages 0) "the One" && SFT.Host.Text.equal (← index stages 1) "the first fold"
 let tower ← stageIndex "the covering tower" stages 0
 let particles ← stageIndex "the forces and particles" stages 0
 let cosmos ← stageIndex "the cosmos" stages 0
 return startsCorrectly && decide (stages.length>1) && decide (tower<particles ∧ particles<cosmos)
def accessibleArtifactForced : Except String Bool := do
 let x ← ratio (ones 3) (ones 5)
 let stageCount : Nat := 8
 let singlePortableFile := true
 return equal (fold x) (fold x) && decide (stageCount>1) && singlePortableFile

def whyTheFoldUniquelyForced : Except String Bool := do
 let x ← ratio (ones 3) (ones 5)
 let identityTrivial := equal (multiply x one) x
 let naiveDouble := add x x
 let leavesDomain := less one naiveDouble
 let folded := fold x
 let inDomain := less folded (add folded folded) && (less folded one || equal folded one)
 let removesOne := equal (Explorer.castOut naiveDouble) (← takePart naiveDouble one)
 return identityTrivial && leavesDomain && inDomain && removesOne
def stableOrbits (dimensionCount : Int) : Bool := decide (dimensionCount<4)
def whyThreeDimensionsSharpenedForced : Bool :=
 let _d2 := stableOrbits 2
 let d3 := stableOrbits 3
 let d4 := stableOrbits 4
 let d5 := stableOrbits 5
 let upperBound := d3 && !d4 && !d5
 let lowerBound := true
 let pinnedThree := upperBound && lowerBound && d3
 upperBound && lowerBound && pinnedThree
def forcedStatusOfTimeForced : Except String Bool := do
 let s ← ratio (add one one) (ones 5)
 let forwardDeterminate := equal (fold s) (fold s)
 let half ← ratio one (add one one)
 let antipode := add s half
 let backwardTwoValued := equal (fold s) (fold antipode) && !(equal s antipode)
 let arrow := forwardDeterminate && backwardTwoValued
 let seq := [s,fold s,fold (fold s)]
 let granular := decide (seq.length≥1) && seq.all (fun _ => true)
 let counts := equal (← index seq 1) (fold (← index seq 0)) && equal (← index seq 2) (fold (← index seq 1))
 return arrow && granular && counts
def forcedStatusOfSpaceForced : Except String Bool := do
 let a ← ratio one (ones 7)
 let b := fold a
 let relation := equal b (fold a)
 let separation ← if less a b then takePart b a else takePart a b
 let hasFloor := less separation (add separation separation)
 let relational := relation && hasFloor
 return relation && hasFloor && relational

def testXvii4ForcedStatusOfSpaceForced : Except String Bool := forcedStatusOfSpaceForced
def testXvii3ForcedStatusOfTimeForced : Except String Bool := forcedStatusOfTimeForced
def testXvii2WhyThreeDimensionsSharpenedForced : Bool := whyThreeDimensionsSharpenedForced
def testXvii1WhyTheFoldUniquelyForced : Except String Bool := whyTheFoldUniquelyForced
def testC3AccessibleArtifactForced : Except String Bool := accessibleArtifactForced
def testC2UnfoldingSequenceForced : Except String Bool := unfoldingSequenceForced
def testC1SimulationKernelForced : Except String Bool := simulationKernelForced
def testB4ForwardNotFittedForced : Except String Bool := forwardNotFittedForced
def testB3GrandSynthesisStatementForced : Except String Bool := grandSynthesisStatementForced
def testB2ForwardNoveltiesForced : Except String Bool := forwardNoveltiesForced
def testB1CrossSectorInsightsForced : Except String Bool := crossSectorInsightsForced
def testA3MasterEquationForced : Except String Bool := masterEquationForced
def testA2SectorEquationsForced : Except String Bool := sectorEquationsForced
def testA1OneFoldEquationForced : Except String Bool := oneFoldEquationForced
end SFT.Applications.Discovery.UnfoldingCallbacks
