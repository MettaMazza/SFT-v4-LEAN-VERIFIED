import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.PolymerValidationVector
open SFT.Host SFT.Host.Canonical
-- Exact value-free membership from the pinned v2dependency registry.
def members : List String := ["SFT-CHEM-CHAIN-GROWTH-POLYMERIZATION-NETWORK-005", "SFT-CHEM-COPOLYMER-SEQUENCE-COMPOSITION-007", "SFT-CHEM-CROSSLINK-GELATION-BOUNDARY-009", "SFT-CHEM-DEGREE-OF-POLYMERIZATION-001", "SFT-CHEM-MASS-WEIGHTED-MOLECULAR-SIZE-003", "SFT-CHEM-NUMBER-AVERAGE-MOLECULAR-SIZE-002", "SFT-CHEM-POLYMER-ARCHITECTURE-008", "SFT-CHEM-POLYMER-CHAIN-001", "SFT-CHEM-POLYMER-CONFORMATION-SIZE-010", "SFT-CHEM-POLYMER-DEGRADATION-NETWORK-012", "SFT-CHEM-POLYMER-DISPERSITY-004", "SFT-CHEM-POLYMER-DISTRIBUTION-001", "SFT-CHEM-POLYMER-MATERIALS-HANDOFF-013", "SFT-CHEM-POLYMER-PHASE-TRANSITION-011", "SFT-CHEM-STEP-GROWTH-POLYMERIZATION-NETWORK-006"]
def registeredCount : Nat := 15
def targetContentPresent : Bool := false
def countCheck : Bool := members.length == registeredCount
def uniqueCheck : Bool := SourceExtraction.unique members
def valueFreeCheck : Bool := !targetContentPresent
theorem originalCountWitness : countCheck=true := rfl
theorem originalUniqueWitness : uniqueCheck=true := rfl
theorem originalValueFreeWitness : valueFreeCheck=true := rfl
theorem completeMembershipCount : members.length=15 := rfl
-- The original induction step appends the next distinct record, retaining its prefix.
theorem appendedRecordsRetainPrefix {Record : Type} (earlier later : List Record) :
 (earlier++later).take earlier.length=earlier := by
 induction earlier with
 | nil => rfl
 | cons first rest ih => exact congrArg (List.cons first) ih
end SFT.Chemistry.PolymerValidationVector
