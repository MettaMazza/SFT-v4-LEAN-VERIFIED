import SFT.Materials.PhaseFractionLedger
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseFractionLedgerEntryWitnesses
open PhaseFractionLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"three-phase-ledger","Counts two, three and five force exact parts one-fifth, three-tenths and one-half.",test (ledger [("a",2),("b",3),("c",5)]) (fun x => (x.fractions.lookup "c") == some (1/2))⟩,⟨"one","All phase parts recompose the One.",test (ledger [("a",2),("b",3),("c",5)]) (·.recomposes)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseFractionLedgerEntryWitnesses
