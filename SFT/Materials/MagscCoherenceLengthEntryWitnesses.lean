import SFT.Materials.MagscCoherenceLength
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscCoherenceLengthEntryWitnesses
open MagscCoherenceLength
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"coherence","Two.",test (coherence 2 4 "type-II") (fun x => x.2.2.2 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscCoherenceLengthEntryWitnesses
