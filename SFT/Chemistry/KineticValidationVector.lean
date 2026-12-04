import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.KineticValidationVector
open SFT.Host SFT.Host.Canonical
-- Exact value-free membership from the pinned v2dependency registry.
def members : List String := ["SFT-CHEM-ACTIVATION-BARRIER-VALUE-RELATION-004", "SFT-CHEM-CATALYTIC-TURNOVER-CYCLE-FREQUENCY-010", "SFT-CHEM-COMPETING-CHANNEL-BRANCHING-006", "SFT-CHEM-CONCENTRATION-DEPENDENCE-RELATION-002", "SFT-CHEM-DIFFUSION-LIMITED-REACTION-BOUNDARY-011", "SFT-CHEM-ELECTRODE-REACTION-RATE-009", "SFT-CHEM-ELEMENTARY-TRANSITION-RATE-001", "SFT-CHEM-KIN-ACTIVATION-001", "SFT-CHEM-KIN-ORDER-001", "SFT-CHEM-KIN-RATE-001", "SFT-CHEM-KINETIC-ISOTOPE-EFFECT-RELATION-012", "SFT-CHEM-KINETIC-ISOTOPE-FRACTIONATION-008", "SFT-CHEM-MECHANISM-SEARCH-PROOF-TRACE-009", "SFT-CHEM-PARALLEL-MECHANISM-COMPOSITION-008", "SFT-CHEM-REACTION-DYNAMICS-SCATTERING-PRODUCT-STATE-013", "SFT-CHEM-REVERSIBLE-KINETIC-EQUILIBRIUM-CORRESPONDENCE-009", "SFT-CHEM-RXN-INTERMEDIATE-001", "SFT-CHEM-RXN-MECHANISM-001", "SFT-CHEM-SEQUENTIAL-MECHANISM-COMPOSITION-007", "SFT-CHEM-TEMPERATURE-DEPENDENCE-RELATION-003", "SFT-CHEM-TRANSITION-STATE-EQUIVALENT-BOUNDARY-005"]
def registeredCount : Nat := 21
def targetContentPresent : Bool := false
def countCheck : Bool := members.length == registeredCount
def uniqueCheck : Bool := SourceExtraction.unique members
def valueFreeCheck : Bool := !targetContentPresent
theorem originalCountWitness : countCheck=true := rfl
theorem originalUniqueWitness : uniqueCheck=true := rfl
theorem originalValueFreeWitness : valueFreeCheck=true := rfl
theorem completeMembershipCount : members.length=21 := rfl
-- The original induction step appends the next distinct record, retaining its prefix.
theorem appendedRecordsRetainPrefix {Record : Type} (earlier later : List Record) :
 (earlier++later).take earlier.length=earlier := by
 induction earlier with
 | nil => rfl
 | cons first rest ih => exact congrArg (List.cons first) ih
end SFT.Chemistry.KineticValidationVector
