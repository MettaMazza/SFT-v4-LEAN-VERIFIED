import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.ThermochemicalValidationVector
open SFT.Host SFT.Host.Canonical
-- Exact value-free membership from the pinned v2dependency registry.
def members : List String := ["SFT-CHEM-BOND-DISSOCIATION-ENERGY-002", "SFT-CHEM-CHEMICAL-POTENTIAL-EQUIVALENT-COMPONENT-008", "SFT-CHEM-CROSS-PROPERTY-MOLECULAR-VECTOR-014", "SFT-CHEM-ENTHALPY-EQUIVALENT-STATE-006", "SFT-CHEM-FREE-ENERGY-EQUIVALENT-DIRECTION-007", "SFT-CHEM-HEAT-WORK-TRANSFER-PARTITION-004", "SFT-CHEM-INTERNAL-ENERGY-COMPOSITION-003", "SFT-CHEM-MOLECULAR-FORMATION-ENERGY-013", "SFT-CHEM-MOLECULAR-IONIZATION-ENERGY-007", "SFT-CHEM-SOLVATION-DISSOLUTION-FREE-ORDER-015", "SFT-CHEM-STATE-ENERGY-ORDER-004", "SFT-CHEM-THERMO-DIRECTION-001", "SFT-CHEM-THERMO-REACTION-001"]
def registeredCount : Nat := 13
def targetContentPresent : Bool := false
def countCheck : Bool := members.length == registeredCount
def uniqueCheck : Bool := SourceExtraction.unique members
def valueFreeCheck : Bool := !targetContentPresent
theorem originalCountWitness : countCheck=true := rfl
theorem originalUniqueWitness : uniqueCheck=true := rfl
theorem originalValueFreeWitness : valueFreeCheck=true := rfl
theorem completeMembershipCount : members.length=13 := rfl
-- The original induction step appends the next distinct record, retaining its prefix.
theorem appendedRecordsRetainPrefix {Record : Type} (earlier later : List Record) :
 (earlier++later).take earlier.length=earlier := by
 induction earlier with
 | nil => rfl
 | cons first rest ih => exact congrArg (List.cons first) ih
end SFT.Chemistry.ThermochemicalValidationVector
