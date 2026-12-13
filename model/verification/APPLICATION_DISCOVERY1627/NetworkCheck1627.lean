import SFT.Applications.Discovery.NetworkCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.NetworkCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "hubbleTensionCalibrationRatioForced" (← lift hubbleTensionCalibrationRatioForced)
 require "threeBodyPeriodicOnBoundedDenominatorsForced" (← lift threeBodyPeriodicOnBoundedDenominatorsForced)
 require "selfTravelsWholeAcrossUniversesForced" (← lift selfTravelsWholeAcrossUniversesForced)
 require "networkCommunicationAndTravelForced" (← lift networkCommunicationAndTravelForced)
 require "foldUniversesEntangledThroughCompositesForced" (← lift foldUniversesEntangledThroughCompositesForced)
 require "zeroPointPerpetualCycleForced" (← lift zeroPointPerpetualCycleForced)
 require "stringModesOnFoldNoLandscapeForced" (← lift stringModesOnFoldNoLandscapeForced)
 require "quantumGravityOneLatticeFiniteForced" (← lift quantumGravityOneLatticeFiniteForced)
 require "quantumCommunicationBoundsForced" (← lift quantumCommunicationBoundsForced)
 require "entanglementNoSignallingForced" (← lift entanglementNoSignallingForced)
 require "measurementDefiniteOutcomeAndBornForced" (← lift measurementDefiniteOutcomeAndBornForced)
 require "calibration correction1/12" (equal (← lift hubbleCorrection) (fraction 1 12))
 require "three-body initial coordinates" (sameList (← lift threeBodyState) [fraction 1 7,fraction 2 7,fraction 4 7])
 let state ← lift threeBodyState
 require "three-body boundary check3 false" (!(PeriodChargeCallbacks.jointLoop 3 state []))
 require "three-body boundary check4 true" (PeriodChargeCallbacks.jointLoop 4 state [])
 require "original orders2,4,4" (sourceOrder2 3 = 2 && sourceOrder2 5 = 4 && sourceOrder2 15 = 4)
 require "order alreadyOne" (order2Loop 15 9 1 = 9)
