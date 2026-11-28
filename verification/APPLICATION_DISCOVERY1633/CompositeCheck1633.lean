import SFT.Applications.Discovery.CompositeCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CompositeCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "continuumLimitExhibited" (← lift continuumLimitExhibited)
 require "compositeSector8Confining" (← lift compositeSector8Confining)
 require "compositeSector12Confining" (← lift compositeSector12Confining)
 require "compositeSector18Confining" (← lift compositeSector18Confining)
 require "compositeSector24Confining" (← lift compositeSector24Confining)
 require "compositeSector30Confining" (← lift compositeSector30Confining)
 require "second orbit order3/7,6/7,5/7" (sameList (sourceOrbit (fraction 3 7) 10) [fraction 3 7,fraction 6 7,fraction 5 7])
 require "closure checks denominator after append" (!(closureLoop 7 1 (fraction 1 5) [] true))
 require "repeat breaks before denominator check" (closureLoop 7 1 (fraction 1 5) [fraction 2 5] true)
 require "One breaks before denominator check" (closureLoop 7 1 half [] true)
 require "zero loop budget retains source flag" (closureLoop 7 0 (fraction 1 5) [] true)
 require "unused orbit predicate bounded fallback" (orbitConfined (fraction 1 5) one)
 require "complement pair count5and14" (← lift do return decide ((← complementPairs (fraction 11 1)).length=5) && decide ((← complementPairs (fraction 29 1)).length=14))
 let (vals,sps) ← lift (continuumLimitX3 11)
 require "all exact continuum values6+6a" ((vals.zip sps).all (fun (v,a) => equal v (add (fraction 6 1) (multiply (fraction 6 1) a))))
 require "continuum empty signed range" (← lift do return (← continuumLimitX3 (-1)).1.isEmpty)
 IO.FS.writeFile "work/composite_values1633.tsv" (append (intercalate "\t" (vals.map fractionText)) "\n")
