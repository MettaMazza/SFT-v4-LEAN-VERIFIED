import SFT.Materials.MagscHysteresisLoop
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscHysteresisLoopEntryWitnesses
open MagscHysteresisLoop
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"loop","Closed.",test (loopResponse [(1,2,"forward"),(2,3,"forward"),(2,2,"reverse"),(1,2,"reverse")]) (fun x => x.2.1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscHysteresisLoopEntryWitnesses
