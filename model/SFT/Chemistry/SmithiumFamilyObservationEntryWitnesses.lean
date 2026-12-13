import SFT.Chemistry.SmithiumFamilyObservation
namespace SFT.Chemistry.SmithiumFamilyObservationEntryWitnesses
open SmithiumFamilyObservation
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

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
