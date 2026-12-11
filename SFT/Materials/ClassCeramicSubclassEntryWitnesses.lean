import SFT.Materials.ClassCeramicSubclass
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassCeramicSubclassEntryWitnesses
open ClassCeramicSubclass
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"ceramic","Structural and functional roles stay distinct.",test (ceramic ["load"] ["dielectric"] "oxide" "sintered") (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassCeramicSubclassEntryWitnesses
