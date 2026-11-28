import SFT.Applications.Discovery.RelationsCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.RelationsCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testU4" (← lift testU4)
 require "testU5" (← lift testU5)
 require "testU6" (← lift testU6)
 require "testB1CouplingStructure" (← lift testB1CouplingStructure)
 require "testB2Arbiter" (← lift testB2Arbiter)
 require "testB3EwMixing" (← lift testB3EwMixing)
 require "testB4ScaleRatio" (← lift testB4ScaleRatio)
 require "testB5RunningCurve" (← lift testB5RunningCurve)
 require "testB6Onshell" (← lift testB6Onshell)
 require "testB7LevelDepthMap" (← lift testB7LevelDepthMap)
 require "testB8CouplingConvergence" (← lift testB8CouplingConvergence)
 require "testB9GapClosedForm" (← lift testB9GapClosedForm)
 require "testB10AccumulatedSeparation" (← lift testB10AccumulatedSeparation)
 require "testB11ThreeCoupling" (← lift testB11ThreeCoupling)
 require "testB12ScaleInvariance" (← lift testB12ScaleInvariance)
 require "testPredictionColour" testPredictionColour
 require "testT2GenerationCount" testT2GenerationCount
 require "empty partial sum remains absent" ((← lift (accumulatedSeparation 0)).isNone)
 require "negative partial sum remains absent" ((← lift (accumulatedSeparation (-4))).isNone)
 require "first separation is one twelfth" (samePresence (← lift (accumulatedSeparation 1)) (some (fraction 1 12)))
 require "negative source level leaves One" (equal (ewSource (-1)) one)
 require "negative source level preserves strict take error" (match ewChargedCoupling (-1) with | .error _ => true | .ok _ => false)
 require "zero depth has running level One" (decide (forcedLevelAtDepth 0=1))
 require "fold-depth zero mixing is nine twenty-fifths" (equal (← lift (forcedMixingAtFoldDepth 0)) (fraction 9 25))
 require "running level zero mixing is half" (equal (← lift (forcedSin2ThetaWRunning 0)) half)
 require "negative iterative scale depth leaves One" (equal (forcedScaleRatioAtDepth (-2)) one)
 require "empty measurement search false" (!(← lift (mixingCrossing half [] half)))
 require "first below-target hit uses strict previous comparison" (!(← lift (mixingCrossing half [1] half)))
 require "original measured fraction retained" (equal (← lift measuredSin2ThetaWZScale) (fraction 23113 100000))
 let rows ← (List.range 12).mapM (fun d => do
  let strong ← lift (couplingRunning (fraction 3 1) d)
  let weak ← lift (couplingRunning (fraction 2 1) d)
  let gap ← lift (couplingGap d)
  let mixing ← lift (forcedMixingAtFoldDepth d)
  pure (intercalate "\t" [Reports.n d,fractionText strong,fractionText weak,fractionText gap,fractionText mixing]))
 IO.FS.writeFile "work/relations_rows1612.tsv" (append (intercalate "\n" rows) "\n")
