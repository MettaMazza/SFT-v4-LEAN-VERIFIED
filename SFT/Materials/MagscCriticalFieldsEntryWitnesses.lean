import SFT.Materials.MagscCriticalFields
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscCriticalFieldsEntryWitnesses
open MagscCriticalFields
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"fields","Width three.",test (critical 2 5 ["Meissner","mixed","normal"]) (fun x => x.2.2.2 == 3)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscCriticalFieldsEntryWitnesses
