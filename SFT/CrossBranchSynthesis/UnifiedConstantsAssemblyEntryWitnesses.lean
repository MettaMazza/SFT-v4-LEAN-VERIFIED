import SFT.CrossBranchSynthesis.UnifiedConstantsAssembly
namespace SFT.CrossBranchSynthesis.UnifiedConstantsAssemblyEntryWitnesses
open UnifiedConstantsAssembly
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"root","The frozen model has one dependency root.",rootCheck⟩,⟨"trace","Every pre-Synthesis claim reaches that root.",traceCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.UnifiedConstantsAssemblyEntryWitnesses
