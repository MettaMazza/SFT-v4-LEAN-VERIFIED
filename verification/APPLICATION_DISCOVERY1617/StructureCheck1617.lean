import SFT.Applications.Discovery.StructureCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.StructureCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testXiii4SymmetryConservationNoetherForced" (← lift testXiii4SymmetryConservationNoetherForced)
 require "testXiii3EffectivenessOfMathematicsForced" (← lift testXiii3EffectivenessOfMathematicsForced)
 require "testXiii2UniversalityThresholdForced" (← lift testXiii2UniversalityThresholdForced)
 require "testXiii1EmergencePrincipleForced" (← lift testXiii1EmergencePrincipleForced)
 require "testXii6StatusOfInfinityForced" testXii6StatusOfInfinityForced
 require "testXii5MillenniumMassGapForced" (← lift testXii5MillenniumMassGapForced)
 require "testXii4ComputabilityHaltingStructureForced" (← lift testXii4ComputabilityHaltingStructureForced)
 require "testXii3ContinuumHypothesisDissolvedForced" (← lift testXii3ContinuumHypothesisDissolvedForced)
 require "testXii2RiemannStructureHalfOneForced" (← lift testXii2RiemannStructureHalfOneForced)
 require "testXii1PrimeDistributionFoldOrderForced" (← lift testXii1PrimeDistributionFoldOrderForced)
 require "testXi7HardProblemAddressedForced" (← lift testXi7HardProblemAddressedForced)
 require "testXi6SleepDreamingCycleForced" (← lift testXi6SleepDreamingCycleForced)
 require "testXi5IntrospectionLimitUnconsciousForced" (← lift testXi5IntrospectionLimitUnconsciousForced)
 require "testXi4BindingProblemLockForced" (← lift testXi4BindingProblemLockForced)
 require "bounded cycle q7 has three states" (decide ((← lift (decideBounded (fraction 7 1) one))=(true,3)))
 require "bounded cycle q11 has ten states" (decide ((← lift (decideBounded (fraction 11 1) (fraction 3 1)))=(true,10)))
 require "bounded cycle q13 has twelve states" (decide ((← lift (decideBounded (fraction 13 1) (fraction 5 1)))=(true,12)))
 require "unit state detects repeat" (decide ((← lift (decideBounded one one))=(true,1)))
 require "source loop strict limit preserves no-step result" (decide ((← lift (decideBounded half (fraction 1 4)))=(false,1)))
 require "zero denominator preserves error" (match decideBounded (fraction 0 1) one with | .error _ => true | .ok _ => false)
 require "source count_up below One retains One" (equal (countUp 0) one && equal (countUp (-2)) one)
 require "rational bound counts are1,2,4,6,10" (decide ((← lift rationalBoundCounts)=[1,2,4,6,10]))
 require "prime orbit orders exactly2,4,3,10,12" (decide ((← [3,5,7,11,13].mapM (fun q => do let xs ← lift (orbitMembers (countUp q)); pure xs.length))=[2,4,3,10,12]))
 require "sleep phase ordering retained" (decide (sleepPhases=[true,false,true,false]))
 require "half threshold inclusive" (boundAt half half)
 require "below threshold rejected" (!(boundAt half (fraction 1 4)))
 require "above threshold accepted" (boundAt half (fraction 3 4))
 let rows ← ([3,5,7,11,13] : List Int).mapM (fun q => do
  let members ← lift (orbitMembers (countUp q))
  pure (intercalate "\t" [Reports.n q.toNat,Reports.n members.length,intercalate "," (members.map fractionText)]))
 IO.FS.writeFile "work/structure_orbits1617.tsv" (append (intercalate "\n" rows) "\n")
 IO.FS.writeFile "work/structure_counts1617.tsv" (append (intercalate "\t" ((← lift rationalBoundCounts).map Reports.n)) "\n")
