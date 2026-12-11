import SFT.Materials.SurfTribofilm
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SurfTribofilmEntryWitnesses
open SurfTribofilm
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SurfLedgerLaws
def witnesses : List Witness := [⟨"tribofilm","coverage",test (film 5 3 2 "film" "substrate" ["initial","formed"]) (fun x => x.2.2.2.2.2.2.1 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SurfTribofilmEntryWitnesses
