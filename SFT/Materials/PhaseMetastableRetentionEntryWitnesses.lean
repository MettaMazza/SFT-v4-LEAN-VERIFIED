import SFT.Materials.PhaseMetastableRetention
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseMetastableRetentionEntryWitnesses
open PhaseMetastableRetention
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"retention","A held state persists for three observations before escape.",test (retention ["held","held","held","escaped"] 3) (fun x => x.count == 3)⟩,⟨"escape","The first post-retention state is explicitly reconstructed.",test (retention ["held","held","escaped"] 2) (fun x => x.escape == "escaped")⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseMetastableRetentionEntryWitnesses
