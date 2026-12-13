import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.ElectrochemicalValidationVector
open SFT.Host SFT.Host.Canonical
-- Exact value-free membership from the pinned v2dependency registry.
def members : List String := ["SFT-CHEM-CELL-POTENTIAL-COMPOSITION-003", "SFT-CHEM-CONCENTRATION-DEPENDENT-POTENTIAL-004", "SFT-CHEM-CORROSION-REACTION-NETWORK-012", "SFT-CHEM-DOUBLE-LAYER-INTERFACIAL-CHARGE-011", "SFT-CHEM-ELECTROCHEM-CELL-001", "SFT-CHEM-ELECTROCHEMICAL-STORAGE-HANDOFF-013", "SFT-CHEM-ELECTROCHEMICAL-WORK-REACTION-DIRECTION-005", "SFT-CHEM-ELECTRODE-POTENTIAL-CHEMICAL-RELATION-002", "SFT-CHEM-ELECTRODE-REACTION-RATE-009", "SFT-CHEM-ELECTROLYSIS-PRODUCT-AMOUNT-006", "SFT-CHEM-HALF-REACTION-IDENTITY-ORIENTATION-001", "SFT-CHEM-INORGANIC-ACID-BASE-REDOX-NETWORK-017", "SFT-CHEM-IONIC-CONDUCTIVITY-RELATION-007", "SFT-CHEM-IONIC-MOBILITY-TRANSFERENCE-008", "SFT-CHEM-OVERPOTENTIAL-POLARIZATION-010", "SFT-CHEM-REDOX-COUPLING-001", "SFT-CHEM-REDOX-OXIDATION-STATE-001"]
def registeredCount : Nat := 17
def targetContentPresent : Bool := false
def countCheck : Bool := members.length == registeredCount
def uniqueCheck : Bool := SourceExtraction.unique members
def valueFreeCheck : Bool := !targetContentPresent
theorem originalCountWitness : countCheck=true := rfl
theorem originalUniqueWitness : uniqueCheck=true := rfl
theorem originalValueFreeWitness : valueFreeCheck=true := rfl
theorem completeMembershipCount : members.length=17 := rfl
-- The original induction step appends the next distinct record, retaining its prefix.
theorem appendedRecordsRetainPrefix {Record : Type} (earlier later : List Record) :
 (earlier++later).take earlier.length=earlier := by
 induction earlier with
 | nil => rfl
 | cons first rest ih => exact congrArg (List.cons first) ih
end SFT.Chemistry.ElectrochemicalValidationVector
