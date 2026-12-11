import SFT.Materials.ElecFiniteBarrierTunnelling
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ElecFiniteBarrierTunnellingEntryWitnesses
open ElecFiniteBarrierTunnelling
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ElecLedgerLaws
def witnesses : List Witness := [⟨"barrier","Carrier closes.",test (barrier 5 2 3 4) (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ElecFiniteBarrierTunnellingEntryWitnesses
