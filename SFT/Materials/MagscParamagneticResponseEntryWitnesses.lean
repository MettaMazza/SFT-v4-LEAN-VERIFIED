import SFT.Materials.MagscParamagneticResponse
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscParamagneticResponseEntryWitnesses
open MagscParamagneticResponse
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"para","Half.",test (susceptibility 2 4 "parallel") (fun x => x.2.2.2 == 1/2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscParamagneticResponseEntryWitnesses
