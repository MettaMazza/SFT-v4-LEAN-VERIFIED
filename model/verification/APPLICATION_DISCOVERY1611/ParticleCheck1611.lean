import SFT.Applications.Discovery.ParticleCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.ParticleCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testConstants" (← lift testConstants)
 require "testParticles" (← lift testParticles)
 require "testColourCharge" (← lift testColourCharge)
 require "testColourNeutral" (← lift testColourNeutral)
 require "testMediatorCount" (← lift testMediatorCount)
 require "testCriticalCoupling" (← lift testCriticalCoupling)
 require "testChirality" testChirality
 require "zero-mode product is the singleton empty state" (decide ((← lift (occupationStates 0))=[[]]))
 require "zero modes do not have both Boolean values" (!(← lift (modeValuesBinary 0)))
 require "negative repeat rejected" (match occupationStates (-1) with | .error _ => true | .ok _ => false)
 require "negative Pascal depth retains One row" ((pascalRow (-2)).length == 1 && equal (← lift (multiplicity (-2) 0)) one)
 require "negative Python index selects trailing One" (equal (← lift (multiplicity 4 (-1))) one)
 require "negative Python index selects second-last four" (equal (← lift (multiplicity 4 (-2))) (fraction 4 1))
 require "too-negative index rejects" (match multiplicity 4 (-6) with | .error _ => true | .ok _ => false)
 require "past-end index rejects" (match multiplicity 4 5 with | .error _ => true | .ok _ => false)
 require "binary product preserves lexicographic source order" (decide ((← lift (occupationStates 2))=[[false,false],[false,true],[true,false],[true,true]]))
 require "signed group division positive divisor" (decide ((← lift (neutralGroups 3 (-4)))=(-2,2)))
 require "signed group division negative divisor" (decide ((← lift (neutralGroups (-3) 4))=(-2,-2)))
 require "signed group division both negative" (decide ((← lift (neutralGroups (-3) (-4)))=(1,-1)))
 require "zero divisor preserves error" (match neutralGroups 0 4 with | .error _ => true | .ok _ => false)
 require "nonpositive fibre empty" ((mfoldFibre 0).isEmpty && (mfoldFibre (-3)).isEmpty)
 require "negative internal depth retains One" (equal (internalStates (fraction 3 1) (-1)) one)
 require "half boundary is upper hand" (SFT.Host.Text.equal (handedness half) "upper")
 require "singlet-only mediator strict take guard" (match mediatorCount one with | .error _ => true | .ok _ => false)
 require "source finite catalogue has seven entries" (decide ((← lift forcedConstants).length=7))
 require "negative callback bound is empty success" (← lift (testParticles (-1)))
 let samples ← lift closureSamples
 line (append "closure sample count " (SFT.Applications.Discovery.Reports.n samples.length))
