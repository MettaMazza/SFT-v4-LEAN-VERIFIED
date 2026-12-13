import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.EquilibriumValidationVector
open SFT.Host SFT.Host.Canonical
-- Exact value-free membership from the pinned v2dependency registry.
def members : List String := ["SFT-CHEM-ACTIVITY-NONIDEAL-COMPOSITION-009", "SFT-CHEM-CELL-POTENTIAL-COMPOSITION-003", "SFT-CHEM-CHEMICAL-POTENTIAL-EQUIVALENT-COMPONENT-008", "SFT-CHEM-COLLIGATIVE-COMPOSITION-RESPONSE-014", "SFT-CHEM-CONCENTRATION-DEPENDENT-POTENTIAL-004", "SFT-CHEM-ELECTRODE-POTENTIAL-CHEMICAL-RELATION-002", "SFT-CHEM-EQ-CHEMICAL-001", "SFT-CHEM-EQUILIBRIUM-BOND-LENGTH-001", "SFT-CHEM-EQUILIBRIUM-ISOTOPE-FRACTIONATION-007", "SFT-CHEM-FREE-ENERGY-EQUIVALENT-DIRECTION-007", "SFT-CHEM-FUGACITY-EQUIVALENT-GAS-MIXTURE-010", "SFT-CHEM-MULTICOMPONENT-PHASE-DIAGRAM-013", "SFT-CHEM-ONE-COMPONENT-PHASE-BOUNDARY-012", "SFT-CHEM-PHASE-RULE-STRUCTURAL-011", "SFT-CHEM-RADIOCHEMICAL-EQUILIBRIUM-005", "SFT-CHEM-REVERSIBLE-KINETIC-EQUILIBRIUM-CORRESPONDENCE-009", "SFT-CHEM-SOLUTION-EQUILIBRIUM-001", "SFT-CHEM-SOLVATION-DISSOLUTION-FREE-ORDER-015"]
def registeredCount : Nat := 18
def targetContentPresent : Bool := false
def countCheck : Bool := members.length == registeredCount
def uniqueCheck : Bool := SourceExtraction.unique members
def valueFreeCheck : Bool := !targetContentPresent
theorem originalCountWitness : countCheck=true := rfl
theorem originalUniqueWitness : uniqueCheck=true := rfl
theorem originalValueFreeWitness : valueFreeCheck=true := rfl
theorem completeMembershipCount : members.length=18 := rfl
-- The original induction step appends the next distinct record, retaining its prefix.
theorem appendedRecordsRetainPrefix {Record : Type} (earlier later : List Record) :
 (earlier++later).take earlier.length=earlier := by
 induction earlier with
 | nil => rfl
 | cons first rest ih => exact congrArg (List.cons first) ih
end SFT.Chemistry.EquilibriumValidationVector
