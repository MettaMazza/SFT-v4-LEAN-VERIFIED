import SFT.Applications.Discovery.ChargeCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.ChargeCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testRunning" (← lift testRunning)
 require "testFluxTube" (← lift testFluxTube)
 require "testSymmetryBreaking" (← lift testSymmetryBreaking)
 require "testStrongFieldEq" (← lift testStrongFieldEq)
 require "testStrongLuminal" (← lift testStrongLuminal)
 require "testWeakForceLaw" (← lift testWeakForceLaw)
 require "testBetaSlope" (← lift testBetaSlope)
 require "testWeakMassRatio" (← lift testWeakMassRatio)
 require "testMixing" (← lift testMixing)
 require "testMasslessMassiveSplit" (← lift testMasslessMassiveSplit)
 require "testMassiveRange" (← lift testMassiveRange)
 require "testConfinement" (← lift testConfinement)
 require "testSelfCoupling" testSelfCoupling
 require "testWeakCurrents" testWeakCurrents
 require "negative levels retain matter" (samePresence (accumulatedSource (some one) (some one) (-3)) (some one))
 require "zero weak ticks retains One" (samePresence (← lift (weakForceAt 0 one)) (some one))
 require "negative weak ticks retains One" (samePresence (← lift (weakForceAt (-2) one)) (some one))
 require "massless reach bypasses unused invalid floor" ((← lift (mediatorReach none (-1) 0)).isNone)
 require "negative floor rejects two-argument non-rational denominator" (match mediatorReach (some half) (-1) with | .error _ => true | .ok _ => false)
 require "negative tick cap returned unchanged" (match ← lift (mediatorReach (some half) 20 (-4)) with | some (t,total) => decide (t = -4) && samePresence total (some one) | none => false)
 require "half mass crosses strict floor at tick21" (match ← lift (mediatorReach (some half)) with | some (t,total) => decide (t = 21) && samePresence total (some one) | none => false)
 require "zero reach ticks conserves One" (match ← lift (mediatorReach (some half) 20 0) with | some (t,total) => decide (t = 0) && samePresence total (some one) | none => false)
 require "unit mass preserves strict take guard" (match mediatorReach (some one) with | .error _ => true | .ok _ => false)
 require "unit generator preserves critical coupling guard" (match channelSplit one with | .error _ => true | .ok _ => false)
 require "zero integration steps division guard" (match separationWork one (fraction 2 1) 0 with | .error _ => true | .ok _ => false)
 require "negative integration steps empty sum" ((← lift (separationWork one (fraction 2 1) (-1))).isNone)
 require "negative correction rounds empty" ((← lift (strongFieldCorrections (some one) (-1))).isEmpty)
 require "source admissibility only tests upper bound" (fieldValueAdmissible (some (fraction (-1) 1)))
