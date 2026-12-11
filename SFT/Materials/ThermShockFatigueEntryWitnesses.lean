import SFT.Materials.ThermShockFatigue
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ThermShockFatigueEntryWitnesses
open ThermShockFatigue
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ThermLedgerLaws
def witnesses : List Witness := [⟨"shock","The first retained crack occurs on the second complete thermal cycle.",test (shock [2,5,3] ["heating","cooling","heating"] [none,some 1,some 2] 5) (fun x => x.2.2.2.2.1 == some 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermShockFatigueEntryWitnesses
