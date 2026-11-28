import SFT.Applications.Discovery.MassCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.MassCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "unisonOrderForced" (← lift unisonOrderForced)
 require "discriminatingPredictionForced" (← lift discriminatingPredictionForced)
 require "fermionMassPartForced" (← lift fermionMassPartForced)
 require "generationSplittingForced" (← lift generationSplittingForced)
 require "interSectorPatternForced" (← lift interSectorPatternForced)
 require "neutrinoMassSmallerForced" (← lift neutrinoMassSmallerForced)
 require "mixingMoreDiagonalQuarkThanLepton" (← lift mixingMoreDiagonalQuarkThanLepton)
 require "mixingMagnitudesForced" (← lift mixingMagnitudesForced)
 require "generationDepthConstantForced" (← lift generationDepthConstantForced)
 require "mixingMatricesForced" (← lift mixingMatricesForced)
 require "mixingRowRelationForced" (← lift mixingRowRelationForced)
 require "withinGenerationMassRatioForced" (← lift withinGenerationMassRatioForced)
 require "chargedLeptonMassPartsForced" (← lift chargedLeptonMassPartsForced)
 require "combinedLadderConsistent" (← lift combinedLadderConsistent)
 require "generationRatioFamily" (← lift generationRatioFamily)
 require "reachRatioShapeForced" (← lift reachRatioShapeForced)
 require "koideValueForced" (← lift koideValueForced)
 require "generation positions exact" (sameList (← lift generationPositions) [fraction 1 3,fraction 2 3,one])
 require "massless direction" (← lift do return (← generationMassPart one).isNone)
 require "mass domain guard" (match generationMassPart (fraction 2 1) with | .error _ => true | .ok _ => false)
 require "matrix empty mass domain" (← lift do return (← mixingMatrixFull [] [one]).isEmpty)
 require "matrix empty channel domain" (← lift do return decide ((← mixingMatrixFull [one] []).length = 1))
 require "tripling exact depths" (triplingDepth (fraction 1 9) = 2 && triplingDepth one = 1)
 require "combined depth boundary20" ((combinedDepth (fraction 1 (2*3^20))).isNone)
 require "combined depth boundary19" (combinedDepth (fraction 1 (2*3^19)) = some 19)
 require "source tolerance" (← lift do return samePresence (← predictionTolerance ((List.range 15).map (·+1)) (← RelationsCallbacks.forcedSin2ThetaWBare)) (some (fraction 241 81797)))
 require "gap original negative denominator accepted" (← lift do return equal (← gapToUnison (fraction (-3) 1) 0) (fraction (-1) 2))
 let reaches ← ([2,3,4,5] : List Nat).mapM (fun d => do
  let s := fraction (Int.ofNat (2*3^d)) 1
  let mps ← lift (do return [← GravityCallbacks.ratio (← takePart s one) s,half,← GravityCallbacks.ratio one s])
  mps.mapM (fun m => lift (reachAt m)))
 IO.FS.writeFile "work/mass_reaches1630.txt" (toString reaches)
