import SFT.Materials.CompElectronicStructure
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompElectronicStructureEntryWitnesses
open CompElectronicStructure
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"electronic","correspondence",test (electronic ["site"] ["o1","o2"] [1,2] "exact") (fun x => x.2.2.2.2.1 == 3)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompElectronicStructureEntryWitnesses
