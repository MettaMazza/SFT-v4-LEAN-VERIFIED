import SFT.Applications.Discovery.LeptonCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.LeptonCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "leptonMassesTwoInvariants" (← lift leptonMassesTwoInvariants)
 require "chargedLeptonRatiosForced" (← lift chargedLeptonRatiosForced)
 require "generationCoveringDepth" (← lift generationCoveringDepth)
 require "coveringDepthPrinciple" (← lift coveringDepthPrinciple)
 require "secondInvariantForced" (← lift secondInvariantForced)
 require "leptonCubicForcedEntire" (← lift leptonCubicForcedEntire)
 require "secondInvariantSharpened" (← lift secondInvariantSharpened)
 require "below3and4 no ordered triple" (← lift do return (← validOrdered 3).isNone && (← validOrdered 4).isNone)
 require "at5 ordered triple" (← lift do return (← validOrdered 5).isSome)
 require "source strict equality guard preserved" (match strictDifferenceUnder one one half with | .error _ => true | .ok _ => false)
 require "covering exact3and5" (coveringLoop 2 (fraction 27 1) 1 = 5 && coveringLoop 3 (fraction 27 1) 1 = 3)
 let (i2,denom) ← lift sharpenedInvariant
 require "sharpened exact fractions" (equal i2 (fraction 3 1454) && equal denom (fraction 1454 3))
 match ← lift cubicRoots with
 | none => throw (IO.userError "missing cubic roots")
 | some roots =>
  require "three refined roots" (roots.length = 3 && RelationsCallbacks.increasing roots)
  IO.FS.writeFile "work/cubic_roots1631.tsv" (append (intercalate "\t" (roots.map fractionText)) "\n")
