import SFT.Materials.OptWaveguideConfinement
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptWaveguideConfinementEntryWitnesses
open OptWaveguideConfinement
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"guide","Exact guided part three fifths.",test (guide 5 3 2 "core" "cladding" ["input","output"]) (fun x => x.2.2.2.2.2.2.1 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptWaveguideConfinementEntryWitnesses
