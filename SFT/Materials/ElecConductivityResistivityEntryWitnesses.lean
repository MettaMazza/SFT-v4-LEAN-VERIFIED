import SFT.Materials.ElecConductivityResistivity
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecConductivityResistivityEntryWitnesses
open ElecConductivityResistivity
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"reciprocal","Exact reciprocal closure.",test (conductivity 2 4 2) (fun x => x.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecConductivityResistivityEntryWitnesses
