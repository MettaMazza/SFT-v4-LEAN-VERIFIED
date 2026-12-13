import SFT.Applications.Discovery.AnchorCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.AnchorCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "cessationLockReleasesAnchorPersistsForced" (← lift cessationLockReleasesAnchorPersistsForced)
 require "feltSelfFixedPointForced" (← lift feltSelfFixedPointForced)
 require "limitOfSelfKnowledgeForced" (← lift limitOfSelfKnowledgeForced)
 require "unityOfExperienceForced" (← lift unityOfExperienceForced)
 require "streamOfExperienceForced" (← lift streamOfExperienceForced)
 require "darkBaryonFractionForced" (← lift darkBaryonFractionForced)
 require "darkMatterGaugeInertForced" (← lift darkMatterGaugeInertForced)
 require "arrowOfTimeAndInitialConditionForced" (← lift arrowOfTimeAndInitialConditionForced)
 require "strongFieldGravityForced" (← lift strongFieldGravityForced)
 require "protonStabilityForced" (← lift protonStabilityForced)
 require "baryonToPhotonRatioForced" (← lift baryonToPhotonRatioForced)
 require "baryonAsymmetryForcedNonzero" (← lift baryonAsymmetryForcedNonzero)
 require "generationBoundStrictThree" (← lift generationBoundStrictThree)
 let start := fraction 1 5
 require "cessation exact four-state orbit" (sameList (cessationOrbit 5 start start []) [fraction 1 5,fraction 2 5,fraction 4 5,fraction 3 5])
 require "cessation source early return" ((cessationOrbit 5 start start []).length = 4)
 require "cessation zero budget" ((cessationOrbit 0 start start []).isEmpty)
 require "stream eight transitions nine states" ((streamOrbit start).2.length = 9)
 require "stream original exact sequence" (sameList (streamOrbit start).2 [fraction 1 5,fraction 2 5,fraction 4 5,fraction 3 5,fraction 1 5,fraction 2 5,fraction 4 5,fraction 3 5,fraction 1 5])
 let (volume,tower,dark,matter) ← lift darkBaryonValues
 require "volume tower dark matter values" (sameList [volume,tower,dark,matter] [fraction 27 1,fraction 32 1,fraction 27 5,fraction 32 5])
