import SFT.Materials.ElecMixedTransport
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecMixedTransportEntryWitnesses
open ElecMixedTransport
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"mixed","Parts close.",test (mixed 2 3) (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecMixedTransportEntryWitnesses
