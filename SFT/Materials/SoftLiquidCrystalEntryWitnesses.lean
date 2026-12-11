import SFT.Materials.SoftLiquidCrystal
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftLiquidCrystalEntryWitnesses
open SoftLiquidCrystal
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"lc","order",test (liquid ["a","b"] [3,2] "nematic" ["defect"]) (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftLiquidCrystalEntryWitnesses
