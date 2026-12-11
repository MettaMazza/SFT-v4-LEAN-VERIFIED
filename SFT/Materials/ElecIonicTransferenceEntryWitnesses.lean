import SFT.Materials.ElecIonicTransference
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecIonicTransferenceEntryWitnesses
open ElecIonicTransference
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"ions","Parts close.",test (ionic [("lithium",2),("vacancy",3)]) (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecIonicTransferenceEntryWitnesses
