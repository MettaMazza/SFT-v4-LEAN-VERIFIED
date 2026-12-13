import SFT.Host.RationalArithmetic
import SFT.Materials.PhaseFractionLedger
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.PhaseFractionLedgerEntryWitnesses
open PhaseFractionLedger
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"three-phase-ledger","Counts two, three and five force exact parts one-fifth, three-tenths and one-half.",test (ledger [("a",2),("b",3),("c",5)]) (fun x => (x.fractions.lookup "c") == some (1/2))⟩,⟨"one","All phase parts recompose the One.",test (ledger [("a",2),("b",3),("c",5)]) (·.recomposes)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseFractionLedgerEntryWitnesses

#print axioms SFT.Materials.PhaseFractionLedgerEntryWitnesses.allWitnessesPass
