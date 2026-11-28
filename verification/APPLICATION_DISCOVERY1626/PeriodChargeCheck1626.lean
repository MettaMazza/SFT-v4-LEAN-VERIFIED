import SFT.Applications.Discovery.PeriodChargeCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.PeriodChargeCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "G14" (← lift testG14NBodyPeriodicOnBoundedDenominatorsForced)
 require "G13" (← lift testG13FineStructureInverseForcedCore)
 require "G12" testG12MuonG2ExcessScalesAsMassSquaredForced
 for n in [4,5,10] do
  let state ← lift (jointState n)
  require "exact joint coordinates" (sameList state ((List.range n).map (fun i => fraction (Int.ofNat (i+1)) 11)))
  require "repeat not observed before step10" (!(jointLoop 10 state []))
  require "repeat observed at step10" (jointLoop 11 state [])
 require "empty state domain" (← lift do return (← jointState 0).isEmpty)
 require "index guard beyond ten" (match jointState 11 with | .error _ => true | .ok _ => false)
 require "zero iterations false" (!(jointLoop 0 [] []))
 require "inverse alpha exact" (equal (← lift inverseAlpha) (fraction 34259 250))
 require "generation charge" (equal (← lift chargePerGeneration) (fraction 8 3))
