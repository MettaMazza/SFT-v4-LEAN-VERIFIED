import SFT.Chemistry.SmithiumFamilyObservation
namespace SFT.Chemistry.SmithiumFamilyObservationEntryWitnesses
open SmithiumFamilyObservation
structure Witness where
 name : String
 statement : String
 passed : Bool
def familyCheck : Bool := formalFamily.length == 7 && distinctFamily
def standingCheck : Bool := SmithiumJointDetection.jointDetectionRecord.currentStatus == "standing-unobserved-prediction"
def noFabricationCheck : Bool :=
 SmithiumLifetimeBoundary.lifetimeIdentifiabilityRecord.numericLifetime == "unselected-standing-measurement" &&
 match SmithiumSpectroscopicClasses.spectroscopicClassRecord with
 | .error _ => false
 | .ok r => r.wavelength == "unselected-standing-measurement"
def witnesses : List Witness := [⟨"formal-family","All seven formal claim identities are distinct.",familyCheck⟩,⟨"standing-status","The complete protocol retains unobserved status.",standingCheck⟩,⟨"no-numerical-fabrication","Lifetime and wavelength remain explicitly unselected.",noFabricationCheck⟩]
theorem familyCheckPassed : familyCheck = true := rfl
theorem standingCheckPassed : standingCheck = true := rfl
theorem noFabricationCheckPassed : noFabricationCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumFamilyObservationEntryWitnesses
