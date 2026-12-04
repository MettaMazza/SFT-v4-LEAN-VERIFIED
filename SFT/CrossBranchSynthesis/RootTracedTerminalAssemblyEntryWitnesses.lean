import SFT.CrossBranchSynthesis.RootTracedTerminalAssembly
namespace SFT.CrossBranchSynthesis.RootTracedTerminalAssemblyEntryWitnesses
open RootTracedTerminalAssembly
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"input","The frozen input identity is valid.",inputCheck⟩,⟨"graph","Exactly one root and no trace failure exist.",graphCheck⟩,⟨"edges","Every dependency edge belongs to the complete frozen graph.",edgesCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.RootTracedTerminalAssemblyEntryWitnesses
