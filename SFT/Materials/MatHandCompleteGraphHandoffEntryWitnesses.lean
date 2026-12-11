import SFT.Materials.MatHandCompleteGraphHandoff
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MatHandCompleteGraphHandoffEntryWitnesses
open SFT.Chemistry
open MatHandCompleteGraphHandoff
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"value-free","The owner registry contains no target outcomes.",!targetPresent⟩,⟨"one-owner","Every frozen claim has one owner.",uniqueOwners == baseCount⟩,⟨"root-trace","Every frozen claim reaches the root theorem.",reachable == baseCount⟩,⟨"paired-or-complete","The law has its registered pair or complete graph.",!paired.isEmpty || graphCase⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.MatHandCompleteGraphHandoffEntryWitnesses
