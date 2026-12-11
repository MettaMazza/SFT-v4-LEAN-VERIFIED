import SFT.Materials.ProcThinFilm
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ProcThinFilmEntryWitnesses
open ProcThinFilm
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ProcLedgerLaws
def witnesses : List Witness := [⟨"film","growth",test (thinFilm "substrate" ["l1","l2"] ["i1","i2"] ["nucleate","grow"] "deposition") (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ProcThinFilmEntryWitnesses
