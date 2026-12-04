import SFT.Medicine.PlaceboAvailableState
namespace SFT.Medicine.PlaceboAvailableStateEntryWitnesses
open PlaceboAvailableState
def preservedCheck : Bool := stateSetPreserved
def noCreationCheck : Bool := !newStateCreated && SFT.Host.Text.equal unavailableCure "structurally-absent"
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"preserved","Both route orders preserve the same available state set.",preservedCheck⟩,⟨"no-creation","The unavailable cure remains structural absence.",noCreationCheck⟩]
theorem preservedCheckPassed : preservedCheck=true := rfl
theorem noCreationCheckPassed : noCreationCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Medicine.PlaceboAvailableStateEntryWitnesses
