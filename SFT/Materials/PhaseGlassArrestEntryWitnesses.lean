import SFT.Materials.PhaseGlassArrest
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseGlassArrestEntryWitnesses
open PhaseGlassArrest
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"arrest","Observation two closing before relaxation five forces kinetic arrest.",test (arrest 5 2 ["glass","glass"]) (fun x => x.status.startsWith "kinetically-arrested")⟩,⟨"boundary","Equal observation and relaxation counts remain a distinct boundary.",test (arrest 3 3 ["a","b"]) (fun x => x.status == "relaxation-boundary-equality")⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseGlassArrestEntryWitnesses
