import SFT.Materials.MagscMagnetoresistance
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscMagnetoresistanceEntryWitnesses
open MagscMagnetoresistance
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"mr","Three halves.",test (magnetoresistance 4 6 3 "parallel") (fun x => x.2.2.2.2.2 == 3/2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscMagnetoresistanceEntryWitnesses
