import SFT.CrossBranchSynthesis.PrimeVacuumIdentity
import SFT.CrossBranchSynthesis.PriorInput
namespace SFT.CrossBranchSynthesis.PrimeVacuumIdentityEntryWitnesses
open PrimeVacuumIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"rows","Independent order and Fold iteration agree.",rowsCheck⟩,⟨"input","The pre-Synthesis surface is intact.",PriorInput.inputCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.PrimeVacuumIdentityEntryWitnesses
