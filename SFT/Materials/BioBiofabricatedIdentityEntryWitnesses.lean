import SFT.Materials.BioBiofabricatedIdentity
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.BioBiofabricatedIdentityEntryWitnesses
open BioBiofabricatedIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.BioLedgerLaws
def witnesses : List Witness := [⟨"biofabrication","custody",test (provenanceLedger 5 3 "cell-derived" ["input","fabrication","output"] "viable") (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.BioBiofabricatedIdentityEntryWitnesses
