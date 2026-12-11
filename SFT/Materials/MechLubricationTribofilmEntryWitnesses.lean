import SFT.Materials.MechLubricationTribofilm
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechLubricationTribofilmEntryWitnesses
open MechLubricationTribofilm
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"film","Two held-film states remain counted.",test (film ["bare-contact","film-held","film-held","film-broken"]) (fun x => x.2.1 == some 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechLubricationTribofilmEntryWitnesses
