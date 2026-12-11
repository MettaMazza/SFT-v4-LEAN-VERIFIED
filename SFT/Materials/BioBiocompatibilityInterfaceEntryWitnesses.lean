import SFT.Materials.BioBiocompatibilityInterface
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.BioBiocompatibilityInterfaceEntryWitnesses
open BioBiocompatibilityInterface
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.BioLedgerLaws
def witnesses : List Witness := [⟨"compatibility","partition",test (compatibility 5 4 1 "sample" "cell-contact" "held") (fun x => x.2.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.BioBiocompatibilityInterfaceEntryWitnesses
