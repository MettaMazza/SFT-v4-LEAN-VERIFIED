import SFT.Materials.ClassParticleLoadTransfer
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassParticleLoadTransferEntryWitnesses
open ClassParticleLoadTransfer
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"particle","Exact particle load part retained.",test (particle 8 3 4 1 "dispersed") (fun x => x.2.2.2.2.2.1 == 3/8)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassParticleLoadTransferEntryWitnesses
