import SFT.Applications.Discovery.SelfModelCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.SelfModelCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testSelfIntegration" (← lift testSelfIntegration)
 require "testUnification" (← lift testUnification)
 require "testForcedRelationship" (← lift testForcedRelationship)
 require "testSelfLoopClosed" testSelfLoopClosed
 require "testSelfBlindSpot" testSelfBlindSpot
 require "testSelfFixedPoint" testSelfFixedPoint
 require "testSelfDiscrete" testSelfDiscrete
 require "testU7" testU7
 require "zero moments empty" ((moments (fraction 3 7) 0).isEmpty)
 require "negative moments empty" ((moments (fraction 3 7) (-3)).isEmpty)
 require "zero-step closure does not examine seed" (loopClosed (fraction 2 1) 0)
 require "half-One bit is present" (samePresence (foldBit half) (some one))
 require "below-half bit absent" ((foldBit (fraction 1 4)).isNone)
 require "source boundary integrates" (← lift (integrated half))
 require "source integration differs from strict synchronization at boundary" (!(← lift (ParticleCallbacks.synchronises half (fraction 2 1))))
 let c ← lift forcedConstantsFromM
 require "source aggregate has five fields" (decide (c.length=5))
 let mass ← lift (index c 4)
 require "original aggregate mass field uses m+1" (match mass.2 with | .rational v => equal v half | _ => false)
