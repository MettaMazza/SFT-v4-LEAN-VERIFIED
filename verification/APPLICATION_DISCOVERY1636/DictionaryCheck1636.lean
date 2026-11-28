import SFT.Applications.Discovery.Dictionary
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.Dictionary
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "original token alternatives" ((words "PH1b/D9e EM2 RB3 R11 C1 QA5 M17").filter matchesLabel == ["PH1b","D9e","EM2","RB3","R11","C1"])
 require "whole-word boundaries" ((words "xR1 R1x EM2a U3").filter matchesLabel == ["U3"])
 let ctx := context []
 require "R11 mapsQ14" (labelToId ctx "R11" == some "Q14")
 require "RB3 mapsE5" (labelToId ctx "RB3" == some "E5")
 require "consistency root mapsC1" (labelToId ctx "C1" == some "C1")
 require "unknown label absent" ((labelToId ctx "ZZ99").isNone)
 require "unknown reference empty" ((referencedLabels ctx "missing").isEmpty)
 require "unknown confirmation false" (!(← lift (← confirmed ctx "missing")))
 require "foundation confirmation" (← lift (← confirmed ctx "Q1"))
 require "source stack cycle returnsTrue" (← lift (← reachesDefinitions ctx "missing" ["missing"]))
 require "consistency reachesdefinitions" (← lift (← reachesDefinitions ctx "C1"))
