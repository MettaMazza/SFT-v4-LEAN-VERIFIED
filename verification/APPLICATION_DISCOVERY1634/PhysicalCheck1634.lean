import SFT.Applications.Discovery.PhysicalPrograms
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.PhysicalPrograms
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "diracFullSquaresToRelativistic" (← lift diracFullSquaresToRelativistic)
 require "testDirac" testDirac
 require "stationaryStatesAreForcedSpectrum" (← lift stationaryStatesAreForcedSpectrum)
 require "potentialShiftsSpectrum" (← lift potentialShiftsSpectrum)
 require "freeDispersionQuadratic" (← lift freeDispersionQuadratic)
 require "testVarianceUncertainty" (← lift testVarianceUncertainty)
 require "testRelativity" (← lift testRelativity)
 require "testSpacetime" (← lift testSpacetime)
 require "testInteraction" (← lift testInteraction)
 require "testPropagation" testPropagation
 require "testMagnitude" (← lift testMagnitude)
 require "gamma speed guard" (match gammaSquared one with | .error _ => true | .ok _ => false)
 require "coincident squared difference absent" (← lift do return (← sqDiff one one).isNone)
 require "boost lightlike absent" (← lift do return (← boostedIntervalSquare one one (fraction 1 2)).isNone)
 require "lightlike interval absent" (← lift do return (← interval one one one).2.isNone)
 require "original subunit bracket guard" (match interval (fraction 1 5) (fraction 1 10) one with | .error _ => true | .ok _ => false)
 require "difference equal source returnsOne" (← lift do return equal (← differenceFrequency (fraction 1 3) (fraction 1 3)) one)
 require "negative cascade no transitions" (sameList (harmonicCascade half (-1)) [half])
 require "negative propagation no translation" (sameProfile (propagationEvolve [some one,none] (-1)) [some one,none])
 require "spread zero-spacing guard" (match spreadProduct one one (fraction 0 1) 1 with | .error _ => true | .ok _ => false)
 require "dispersion zero-size guard" (match latticeDispersion one (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "empty generator total absent" (← lift do return (← diracFullSquare []).isNone)
 require "empty stationary range" (← lift (stationaryStatesAreForcedSpectrum one (-1)))
 require "exact float-derived source comparison bins" (equal (magnitudeTargetFloor (Float.sqrt 2)) (fraction 1414213 1000000) && equal (magnitudeTargetFloor 0.396994335) (fraction 396994 1000000))
