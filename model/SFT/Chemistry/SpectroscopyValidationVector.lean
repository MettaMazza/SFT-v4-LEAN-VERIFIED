import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.SpectroscopyValidationVector
open SFT.Host SFT.Host.Canonical
-- Exact value-free membership from the pinned v2dependency registry.
def members : List String := ["SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017", "SFT-CHEM-FLUORESCENCE-YIELD-LIFETIME-010", "SFT-CHEM-INFRARED-LINE-INTENSITY-012", "SFT-CHEM-MASS-ISOTOPE-FRAGMENT-VECTOR-014", "SFT-CHEM-MOLECULAR-MAGNETIC-RESPONSE-012", "SFT-CHEM-MOLECULAR-QUANTUM-MEASUREMENT-REDUCTION-014", "SFT-CHEM-MOLECULAR-STATE-TRANSITION-009", "SFT-CHEM-NMR-CHEMICAL-SHIFT-006", "SFT-CHEM-NMR-RELAXATION-EXCHANGE-008", "SFT-CHEM-NMR-SPIN-COUPLING-007", "SFT-CHEM-PHOSPHORESCENCE-INTERSYSTEM-011", "SFT-CHEM-RAMAN-TRANSITION-INTENSITY-009", "SFT-CHEM-RESOLVED-ROVIBRONIC-SPIN-COMPOSITION-013", "SFT-CHEM-ROTATIONAL-CONSTANT-010", "SFT-CHEM-ROTATIONAL-SPECTRUM-LINE-015", "SFT-CHEM-SELECTION-RULE-STRUCTURE-010", "SFT-CHEM-SMITHIUM-JOINT-DETECTION-001", "SFT-CHEM-SMITHIUM-SPECTROSCOPIC-CLASSES-001", "SFT-CHEM-SPEC-INFRARED-001", "SFT-CHEM-SPEC-MASS-001", "SFT-CHEM-SPEC-ROT-VIB-001", "SFT-CHEM-SPEC-UVVIS-001", "SFT-CHEM-UVVISIBLE-LINE-INTENSITY-013", "SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001", "SFT-CHEM-VIBRATIONAL-FREQUENCY-009", "SFT-CHEM-XRAY-DIFFRACTION-STRUCTURE-016"]
def registeredCount : Nat := 26
def targetContentPresent : Bool := false
def countCheck : Bool := members.length == registeredCount
def uniqueCheck : Bool := SourceExtraction.unique members
def valueFreeCheck : Bool := !targetContentPresent
theorem originalCountWitness : countCheck=true := rfl
theorem originalUniqueWitness : uniqueCheck=true := rfl
theorem originalValueFreeWitness : valueFreeCheck=true := rfl
theorem completeMembershipCount : members.length=26 := rfl
-- The original induction step appends the next distinct record, retaining its prefix.
theorem appendedRecordsRetainPrefix {Record : Type} (earlier later : List Record) :
 (earlier++later).take earlier.length=earlier := by
 induction earlier with
 | nil => rfl
 | cons first rest ih => exact congrArg (List.cons first) ih
end SFT.Chemistry.SpectroscopyValidationVector
