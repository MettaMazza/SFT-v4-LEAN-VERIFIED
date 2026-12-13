import SFT.Applications.Discovery.FrontierCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.FrontierCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testG17ProteinFoldingDescentToFixedPointForced" (← lift testG17ProteinFoldingDescentToFixedPointForced)
 require "testG16ForcedForwardPredictionsConsolidated" (← lift testG16ForcedForwardPredictionsConsolidated)
 require "testG15NavierStokesNoBlowupVorticityBoundedForced" (← lift testG15NavierStokesNoBlowupVorticityBoundedForced)
 require "One reaches before fold" (reachesFixedPoint one)
 require "One never labelled trapped" (!(cyclesTrapped one))
 require "source final-step check excluded" (!(reachesLoop 1 half))
 require "source next iteration detects One" (reachesLoop 2 half)
 require "zero iterations retain false" (!(reachesLoop 0 one) && !(trappedLoop 0 (fraction 1 3) []))
 require "repeat detected after two cycle transitions" (trappedLoop 3 (fraction 1 3) [])
 require "no repeat yet after two checks" (!(trappedLoop 2 (fraction 1 3) []))
 require "negative floor retains empty range" (← lift do return equal (← gradientAtFloor (-1)) (fraction 3 4))
 let gradients ← ([3,5,7] : List Int).mapM (fun d => lift (gradientAtFloor d))
 require "source gradient values6,24,96" (sameList gradients [fraction 6 1,fraction 24 1,fraction 96 1])
 IO.FS.writeFile "work/frontier_values1625.tsv" (append (intercalate "\t" (gradients.map fractionText)) "\n")
