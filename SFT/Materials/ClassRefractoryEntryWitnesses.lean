import SFT.Materials.ClassRefractory
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassRefractoryEntryWitnesses
open ClassRefractory
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"refractory","Exact survival part retained.",test (refractory 5 4 ["phase-a"] "sample") (fun x => x.2.2.2.2.1 == 4/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassRefractoryEntryWitnesses
