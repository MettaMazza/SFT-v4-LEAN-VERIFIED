import SFT.Applications.Discovery.MaterialCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.MaterialCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testIi11MechanicalPropertiesLatticeBondForced" (← lift testIi11MechanicalPropertiesLatticeBondForced)
 require "testIi10TopologicalMatterWindingProtectionForced" (← lift testIi10TopologicalMatterWindingProtectionForced)
 require "testIi9QuantumHallWindingCountForced" (← lift testIi9QuantumHallWindingCountForced)
 require "testIi8MagnetismHandednessAlignmentForced" (← lift testIi8MagnetismHandednessAlignmentForced)
 require "testIi7SuperfluidityNeutralLockForced" (← lift testIi7SuperfluidityNeutralLockForced)
 require "testIi6SuperconductivityPairLockForced" (← lift testIi6SuperconductivityPairLockForced)
 require "testIi5SemiconductorJunctionRectificationForced" (← lift testIi5SemiconductorJunctionRectificationForced)
 require "testIi4ElectronicBandsClassificationForced" (← lift testIi4ElectronicBandsClassificationForced)
 require "testIi3PhononDispersionHeatCapacityForced" (← lift testIi3PhononDispersionHeatCapacityForced)
 require "testIi2QuasicrystalAperiodicFoldTilingForced" (← lift testIi2QuasicrystalAperiodicFoldTilingForced)
 require "testIi1CrystallographicRestrictionForced" testIi1CrystallographicRestrictionForced
 require "Hall fillings odd denominators" (← lift do return sameList (← hallFillings) [fraction 1 3,fraction 2 5,fraction 3 7,fraction 1 5])
 require "even denominator rejected" (!(denomIsOdd half))
 require "reduced denominator used" (denomIsOdd (fraction 2 6))
 require "forward boundary inclusive" (← lift (forwardConducts (fraction 1 3)))
 require "opposing bias retains false" (!(opposingConducts one))
 require "phonon zero denominator guard" (match restoring (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "phonon exact sequence" (← lift do return sameList (← phononRestorings) [half,fraction 1 4,fraction 1 8,fraction 1 16,fraction 1 32])
 require "Fibonacci full twelve additions" (sameList fibonacciSequence ([1,1,2,3,5,8,13,21,34,55,89,144,233,377].map (fun n => fraction n 1)))
 require "Fibonacci word length34" (decide (fibonacciWord.length=34))
 require "original candidate lengths1,2,17" (decide (candidateLengths=[1,2,17]))
 require "repeating block accepted" (← lift (repeatsWithBlock ['a','b','a','b'] 4 2))
 require "nonrepeating block rejected" (!(← lift (repeatsWithBlock ['a','b','b','a'] 4 2)))
 require "block zero division guard" (match repeatsWithBlock ['a'] 1 0 with | .error _ => true | .ok _ => false)
 IO.FS.writeFile "work/material_values1623.tsv" (append (intercalate "\n" [intercalate "\t" ["fibonacci",intercalate "," (fibonacciSequence.map fractionText)],intercalate "\t" ["ratios",intercalate "," ((← lift fibonacciRatios).map fractionText)],intercalate "\t" ["gaps",intercalate "," ((← lift fibonacciGaps).map fractionText)],intercalate "\t" ["word",String.ofList fibonacciWord]]) "\n")
