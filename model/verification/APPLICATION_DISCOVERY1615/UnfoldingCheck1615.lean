import SFT.Applications.Discovery.UnfoldingCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.UnfoldingCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testXvii4ForcedStatusOfSpaceForced" (← lift testXvii4ForcedStatusOfSpaceForced)
 require "testXvii3ForcedStatusOfTimeForced" (← lift testXvii3ForcedStatusOfTimeForced)
 require "testXvii2WhyThreeDimensionsSharpenedForced" testXvii2WhyThreeDimensionsSharpenedForced
 require "testXvii1WhyTheFoldUniquelyForced" (← lift testXvii1WhyTheFoldUniquelyForced)
 require "testC3AccessibleArtifactForced" (← lift testC3AccessibleArtifactForced)
 require "testC2UnfoldingSequenceForced" (← lift testC2UnfoldingSequenceForced)
 require "testC1SimulationKernelForced" (← lift testC1SimulationKernelForced)
 require "testB4ForwardNotFittedForced" (← lift testB4ForwardNotFittedForced)
 require "testB3GrandSynthesisStatementForced" (← lift testB3GrandSynthesisStatementForced)
 require "testB2ForwardNoveltiesForced" (← lift testB2ForwardNoveltiesForced)
 require "testB1CrossSectorInsightsForced" (← lift testB1CrossSectorInsightsForced)
 require "testA3MasterEquationForced" (← lift testA3MasterEquationForced)
 require "testA2SectorEquationsForced" (← lift testA2SectorEquationsForced)
 require "testA1OneFoldEquationForced" (← lift testA1OneFoldEquationForced)
 require "prime orbit retains original member order" (sameList (primeOrbit (fraction 1 7)) [fraction 1 7,fraction 2 7,fraction 4 7])
 require "unison orbit is singleton" (sameList (primeOrbit one) [one])
 require "eight-step return test checks before folding" (returnsWithin (fraction 1 7) 3 (fold (fraction 1 7)) && !(returnsWithin (fraction 1 7) 2 (fold (fraction 1 7))))
 require "zero return budget remains false" (!(returnsWithin one 0 one))
 require "zero unfold depth retains seed" (sameList (unfold (fraction 1 7) 0) [fraction 1 7])
 require "negative unfold depth retains seed" (sameList (unfold (fraction 1 7) (-1)) [fraction 1 7])
 require "kernel seeds even with zero steps" (sameList (← lift (kernel 0)) [one,fraction 1 7])
 require "negative kernel steps retains seeds" (sameList (← lift (kernel (-2))) [one,fraction 1 7])
 require "six steps produces eight kernel states" (decide ((← lift (kernel 6)).length=8))
 require "divides loop exact equal boundary" (← lift (dividesLoop (fraction 3 1) (fraction 3 1)))
 require "divides loop retained subtraction path" (← lift (dividesLoop (fraction 6 1) (fraction 3 1)))
 require "divides loop rejects residual less than count" (!(← lift (dividesLoop (fraction 5 1) (fraction 3 1))))
 require "stage index preserves first match" (decide ((← lift (stageIndex "a" ["a","a"] 0))=0))
 require "stage index absence raises error" (match stageIndex "missing" stages 0 with | .error _ => true | .ok _ => false)
 require "original stability predicate includes two" (stableOrbits 2)
 IO.FS.writeFile "work/unfolding_kernel1615.tsv" (append (intercalate "\t" ((← lift (kernel 6)).map fractionText)) "\n")
 IO.FS.writeFile "work/unfolding_stages1615.txt" (append (intercalate "\n" stages) "\n")
