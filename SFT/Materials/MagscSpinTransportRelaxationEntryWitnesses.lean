import SFT.Materials.MagscSpinTransportRelaxation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscSpinTransportRelaxationEntryWitnesses
open MagscSpinTransportRelaxation
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"spin","Three fifths.",test (relaxation 5 3 2 "parallel") (fun x => x.2.2.2.2.2 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscSpinTransportRelaxationEntryWitnesses
