import SFT.Applications.Discovery.SelfModelCallbacks
import SFT.Applications.Discovery.PhysicsRootCallbacks
namespace SFT.Applications.Discovery.RelationsCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.ParticleCallbacks
open SFT.Applications.Discovery.ChargeCallbacks

def couplingEqualsThresholdEqualsCharged (m : Fraction) : Except String Bool := do
 let g ← criticalCoupling m
 let charged := (← channelSplit m).1
 let threshold ← takePart one (← ratio one m)
 return equal g charged && equal charged threshold
def couplingFromColourCount (m : Int) : Except String Bool := do
 let n := fraction (Int.ofNat (chargeKinds m)) 1
 return equal (← criticalCoupling (fraction m 1)) (← ratio (← takePart n one) n)
def mixingTimesCouplingIsNeutral (m : Fraction) : Except String Bool := do return equal (multiply (← mixingRatio m) (← criticalCoupling m)) (← ratio one m)
def across (fn : Int → Except String Bool) : Except String Bool := (List.range 10).allM (fun i => fn (Int.ofNat (i+2)))
def u4Holds : Except String Bool := across (fun m => couplingEqualsThresholdEqualsCharged (fraction m 1))
def u5Holds : Except String Bool := across couplingFromColourCount
def u6Holds : Except String Bool := across (fun m => mixingTimesCouplingIsNeutral (fraction m 1))
def forcedColourCount : Nat := SelfModelCallbacks.strongM
def measuredColourCount : Nat := 3
def predictionTestColour : Bool := decide (forcedColourCount=measuredColourCount)
def forcedGenerationCount : Nat := chargeKinds 3
def generationCountForced : Bool := decide (forcedGenerationCount=3)
def forcedCouplingStructure (m : Fraction) : Except String (Fraction × Fraction) := do
 let g ← criticalCoupling m
 let mixing ← if less (fraction 2 1) m then ratio one (← takePart m one) else pure one
 return (g,mixing)
def couplingStructureForced : Except String Bool := (List.range 6).allM (fun i => do
 let m := fraction (Int.ofNat (i+2)) 1
 let (g,mixing) ← forcedCouplingStructure m
 if !(equal g (← takePart one (← ratio one m))) then return false
 if less (fraction 2 1) m then return equal mixing (← ratio one (← takePart m one))
 return true)
def forcedEmCoupling : Except String Fraction := criticalCoupling (fraction 2 1)
def emCouplingForced : Except String Bool := do return equal (← forcedEmCoupling) (← takePart one (← ratio one (fraction 2 1)))

def ewSource (level : Int) : Fraction := (List.range (level+1).toNat).foldl (fun s _ => add s one) one
def ewChargedCoupling (level : Int) : Except String Fraction := let s := ewSource level; do ratio (← takePart s one) s
def ewNeutralCoupling : Except String Fraction := ratio one (add one one)
def forcedSin2ThetaWBare : Except String Fraction := do
 let c ← ewNeutralCoupling
 let n ← ewNeutralCoupling
 ratio (multiply n n) (add (multiply c c) (multiply n n))
def forcedSin2ThetaWRunning (level : Int) : Except String Fraction := do
 let c ← ewChargedCoupling level
 let n ← ewNeutralCoupling
 ratio (multiply n n) (add (multiply c c) (multiply n n))
def forcedMw2OverMz2 (level : Int) : Except String Fraction := do
 let c ← ewChargedCoupling level
 let n ← ewNeutralCoupling
 ratio (multiply c c) (add (multiply c c) (multiply n n))
def decreasing (xs : List Fraction) : Bool := (xs.zip (xs.drop 1)).all (fun (a,b) => less b a)
def increasing (xs : List Fraction) : Bool := (xs.zip (xs.drop 1)).all (fun (a,b) => less a b)
def ewMixingRunsDown : Except String Bool := do
 let vals ← (List.range 16).mapM (fun k => forcedSin2ThetaWRunning (Int.ofNat k))
 let half ← ratio one (add one one)
 return equal (← forcedSin2ThetaWBare) half && equal (← index vals 0) half && decreasing vals
def measuredSin2ThetaWZScale : Except String Fraction := ratio (fraction 23113 1) (fraction 100000 1)
def mixingCrossing (target : Fraction) : List Nat → Fraction → Except String Bool
 | [],_ => .ok false
 | k::ks,prev => do
  let current ← forcedSin2ThetaWRunning (Int.ofNat k)
  if le current target then return less target prev
  mixingCrossing target ks current
def predictionTestEwMixing : Except String Bool := do
 let prev ← forcedSin2ThetaWBare
 mixingCrossing (← measuredSin2ThetaWZScale) ((List.range 59).map (·+1)) prev

def forcedDepthScaleRatio (k : Nat) : Except String Fraction := ratio (fraction (Int.ofNat (PhysicsRootCallbacks.numLevels (k+1))) 1) (fraction (Int.ofNat (PhysicsRootCallbacks.numLevels k)) 1)
def forcedScaleRatioAtDepth (k : Int) : Fraction := (List.range k.toNat).foldl (fun r _ => multiply r (add one one)) one
def forcedMixingAtDepth (k : Int) : Except String Fraction := forcedSin2ThetaWRunning k
def forcedLevelAtDepth (d : Nat) : Nat := PhysicsRootCallbacks.numLevels d
def forcedMixingAtFoldDepth (d : Nat) : Except String Fraction := forcedSin2ThetaWRunning (Int.ofNat (forcedLevelAtDepth d))
def scaleRatioStructureForced : Except String Bool := do
 let depths := (List.range 7).map (·+1)
 let ratios ← depths.mapM forcedDepthScaleRatio
 let two := add one one
 let spacings := depths.map PhysicsRootCallbacks.levelSpacing
 return ratios.all (fun r => equal r two) && (← (spacings.zip (spacings.drop 1)).allM (fun (a,b) => do return equal b (← ratio a two)))
def mixingRunsOnForcedScaleAxis : Except String Bool := do
 let depths := List.range 12
 let ratios := depths.map (fun k => forcedScaleRatioAtDepth (Int.ofNat k))
 let two := add one one
 let ratioOk := (ratios.zip (ratios.drop 1)).all (fun (a,b) => equal b (multiply a two)) && equal (← index ratios 0) one
 let mix ← depths.mapM (fun k => forcedMixingAtDepth (Int.ofNat k))
 return ratioOk && decreasing mix && equal (← index mix 0) (← ratio one two)
def onshellIdentityForced : Except String Bool := do
 let depths := List.range 16
 let sumsOne ← depths.allM (fun k => do return equal (add (← forcedMw2OverMz2 (Int.ofNat k)) (← forcedSin2ThetaWRunning (Int.ofNat k))) one)
 let mr ← depths.mapM (fun k => forcedMw2OverMz2 (Int.ofNat k))
 return sumsOne && increasing mr && equal (← index mr 0) (← ratio one (add one one))
def levelDepthMapForced : Except String Bool := do
 let depths := List.range 7
 let axisOk := depths.all (fun d => decide (forcedLevelAtDepth d=PhysicsRootCallbacks.numLevels d))
 let mix ← depths.mapM forcedMixingAtFoldDepth
 return axisOk && decreasing mix && equal (← index mix 0) (← ratio (fraction 9 1) (fraction 25 1))

def couplingRunning (m : Fraction) (d : Nat) : Except String Fraction := do
 let lvl := PhysicsRootCallbacks.numLevels d
 let s := add m (fraction (Int.ofNat lvl) 1)
 ratio (← takePart s one) s
def couplingGap (d : Nat) : Except String Fraction := do
 let gs ← couplingRunning (fraction 3 1) d
 let ge ← couplingRunning (fraction 2 1) d
 if less ge gs then takePart gs ge else takePart ge gs
def couplingGapClosedForm (d : Nat) : Except String Fraction :=
 let l := PhysicsRootCallbacks.numLevels d
 ratio one (fraction (Int.ofNat ((2+l)*(3+l))) 1)
def accumulatedSeparation (depthCount : Int) : Except String Presence := (List.range depthCount.toNat).foldlM (fun s d => do
 let g ← couplingGapClosedForm d
 return match s with | none => some g | some s => some (add s g)) none
def couplingEmGapStrong (d : Nat) : Except String Fraction :=
 let l := PhysicsRootCallbacks.numLevels d
 ratio (fraction (Int.ofNat (1+l)) 1) (fraction (Int.ofNat (2*(3+l))) 1)
def couplingEmGapWeak (d : Nat) : Except String Fraction :=
 let l := PhysicsRootCallbacks.numLevels d
 ratio (fraction (Int.ofNat l) 1) (fraction (Int.ofNat (2*(2+l))) 1)
def couplingsConverge : Except String Bool := do
 let depths := List.range 10
 let gaps ← depths.mapM couplingGap
 let gs ← depths.mapM (couplingRunning (fraction 3 1))
 let ge ← depths.mapM (couplingRunning (fraction 2 1))
 return decreasing gaps && increasing gs && increasing ge
def gapClosedFormMatchesEngine : Except String Bool := do
 let depths := List.range 12
 let agrees ← depths.allM (fun d => do return equal (← couplingGapClosedForm d) (← couplingGap d))
 let cf ← depths.mapM couplingGapClosedForm
 return agrees && decreasing cf
def accumulatedSeparationConverges : Except String Bool := do
 let sums ← ((List.range 13).map (·+1)).mapM (fun n => do
  match ← accumulatedSeparation (Int.ofNat n) with | none => throw "absence is not ordered" | some s => pure s)
 let bound ← ratio one (fraction 5 1)
 return increasing sums && sums.all (fun s => less s bound)
def threeCouplingStructureForced : Except String Bool := do
 let depths := List.range 10
 let em ← ratio one (add one one)
 let sg ← depths.mapM (couplingRunning (fraction 3 1))
 let wg ← depths.mapM (couplingRunning (fraction 2 1))
 let se ← sg.mapM (fun s => takePart s em)
 let we ← wg.mapM (fun w => takePart w em)
 let seMatch ← depths.allM (fun d => do return equal (← couplingEmGapStrong d) (← index se d))
 let weMatch ← depths.allM (fun d => do return equal (← couplingEmGapWeak d) (← index we d))
 return seMatch && weMatch && increasing se && increasing we
def speedScaleInvariant : Except String Bool := do return equal (← gwSpeed (fraction 1 1000) (fraction 1 2000)) (← gwSpeed (fraction 1 1000000) (fraction 1 2000000))
def forcesOnlyDimensionlessRatios : Except String Bool := do
 let invariant ← speedScaleInvariant
 let dimensionless := equal (← forcedSin2ThetaWBare) (← ratio one (add one one)) && samePresence (← accumulatedSeparation 1) (some (← ratio one (fraction 12 1)))
 return invariant && dimensionless

def testPredictionColour : Bool := decide (forcedColourCount=3) && predictionTestColour
def testT2GenerationCount : Bool := generationCountForced
def testU4 : Except String Bool := u4Holds
def testU5 : Except String Bool := u5Holds
def testU6 : Except String Bool := u6Holds
def testB1CouplingStructure : Except String Bool := couplingStructureForced
def testB2Arbiter : Except String Bool := do return (← emCouplingForced) && (← testB1CouplingStructure)
def testB3EwMixing : Except String Bool := do return (← ewMixingRunsDown) && (← predictionTestEwMixing)
def testB4ScaleRatio : Except String Bool := scaleRatioStructureForced
def testB5RunningCurve : Except String Bool := mixingRunsOnForcedScaleAxis
def testB6Onshell : Except String Bool := onshellIdentityForced
def testB7LevelDepthMap : Except String Bool := levelDepthMapForced
def testB8CouplingConvergence : Except String Bool := couplingsConverge
def testB9GapClosedForm : Except String Bool := gapClosedFormMatchesEngine
def testB10AccumulatedSeparation : Except String Bool := accumulatedSeparationConverges
def testB11ThreeCoupling : Except String Bool := threeCouplingStructureForced
def testB12ScaleInvariance : Except String Bool := forcesOnlyDimensionlessRatios
end SFT.Applications.Discovery.RelationsCallbacks
