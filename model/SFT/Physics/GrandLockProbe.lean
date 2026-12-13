import SFT.Physics.GrandLockHeadline
import SFT.Physics.RunningConvergenceMeasurement
namespace SFT.Physics.GrandLockProbe
open UnifiedConstantsFoundation GrandLockVector SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def changedNames (original successor : Fields) : List String :=
 (original.filter fun (name,value)=>match lookup successor name with
  | none=>true
  | some other=> !fieldEqual value other).map Prod.fst
def sourceProbeWithHeld : Except String ((List String × List String) × (Fields × Fields)) := do
 let (original, originalHeld) ← generatorProbeVector (.integer 3)
 let (successor, successorHeld) ← generatorProbeVector (.integer 4)
 pure ((changedNames original successor,original.map Prod.fst),(originalHeld,successorHeld))
def sourceProbe : Except String (List String × List String) :=
 sourceProbeWithHeld.map Prod.fst
def heldValuesEqual (original successor : Fields) : Bool :=
 RunningConvergenceMeasurement.sameValue
   (UnifiedConstantsCertificate.fieldsValue original)
   (UnifiedConstantsCertificate.fieldsValue successor)
def heldProbe : Except String Bool :=
 sourceProbeWithHeld.map fun (_, (original,successor)) => heldValuesEqual original successor
#print axioms sourceProbeWithHeld
#print axioms heldValuesEqual
#print axioms heldProbe
theorem originalCompletePerturbation : sourceProbe.map (fun (changed,all)=>changed==all) = .ok true := rfl
#print axioms changedNames
#print axioms sourceProbe
#print axioms originalCompletePerturbation
end SFT.Physics.GrandLockProbe
