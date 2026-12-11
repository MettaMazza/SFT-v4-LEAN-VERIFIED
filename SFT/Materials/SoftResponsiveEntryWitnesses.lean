import SFT.Materials.SoftResponsive
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftResponsiveEntryWitnesses
open SoftResponsive
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"response","stimulus",test (responsive "heat" "compact" "expanded" 2 3 ["before","stimulus","after"]) (fun x => x.2.2.2.2.2.2.1 == 3/2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftResponsiveEntryWitnesses
