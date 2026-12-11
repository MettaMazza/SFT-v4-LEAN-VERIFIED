import SFT.Materials.ProcCastingHistory
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ProcCastingHistoryEntryWitnesses
open ProcCastingHistory
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ProcLedgerLaws
def witnesses : List Witness := [⟨"casting","history",test (casting 5 4 1 ["gate","cavity"] ["pour","solid"]) (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ProcCastingHistoryEntryWitnesses
