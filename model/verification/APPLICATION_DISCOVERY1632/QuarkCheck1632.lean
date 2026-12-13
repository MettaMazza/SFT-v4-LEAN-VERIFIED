import SFT.Applications.Discovery.QuarkCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.QuarkCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "quarkInvariantsFromColourChannels" (← lift quarkInvariantsFromColourChannels)
 require "lightestQuarkColourLift" (← lift lightestQuarkColourLift)
 require "neutrinoMasssquaredLadder" (← lift neutrinoMasssquaredLadder)
 require "quarkSecondInvariantDual" (← lift quarkSecondInvariantDual)
 require "ckmMagnitudesForced" (← lift ckmMagnitudesForced)
 require "cpPhaseForcedMaximal" (← lift cpPhaseForcedMaximal)
 require "ckmThirdEntryClosed" (← lift ckmThirdEntryClosed)
 require "pmnsLargeAnglesSeparations" (← lift pmnsLargeAnglesSeparations)
 require "pmnsReactorAngleClosed" (← lift pmnsReactorAngleClosed)
 require "anchorDepthForced" anchorDepthForced
 require "dual invariants383and3071" (← lift do return equal (← dualInvariant 7) (fraction 1 383) && equal (← dualInvariant 10) (fraction 1 3071))
 require "fold power One" (isFoldPower one)
 require "fold power belowOne rejected" (!(isFoldPower half))
 require "fold power six rejected" (!(isFoldPower (fraction 6 1)))
 require "source negative-depth empty doubling" (equal (ewSourceOnAxis (-1)) (fraction 3 1))
 require "source exact63depth scan" (forcedAnchorDepth == [1])
 require "unused tolerance arguments preserved" (← lift do return equal (← sourceGtRatio (fraction 3 1) (fraction 2 1) 0 0) (fraction 3 2))
 let md ← lift (masses6000 (fraction 1 8) (fraction 1 383))
 let cab ← lift (cabibboValue md)
 IO.FS.writeFile "work/quark_values1632.tsv" (append (intercalate "\t" ((md ++ [cab]).map fractionText)) "\n")
