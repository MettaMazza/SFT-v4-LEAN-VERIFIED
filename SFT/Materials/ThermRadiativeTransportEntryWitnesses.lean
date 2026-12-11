import SFT.Materials.ThermRadiativeTransport
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ThermRadiativeTransportEntryWitnesses
open ThermRadiativeTransport
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ThermLedgerLaws
def witnesses : List Witness := [⟨"radiative","Reflected two, transmitted three and absorbed five close incident ten.",test (radiation 10 2 3 5 "infrared-band" "toward") (fun x => x.2.2.2.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermRadiativeTransportEntryWitnesses
