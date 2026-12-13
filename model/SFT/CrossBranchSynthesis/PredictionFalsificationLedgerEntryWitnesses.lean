import SFT.CrossBranchSynthesis.PredictionFalsificationLedger
namespace SFT.CrossBranchSynthesis.PredictionFalsificationLedgerEntryWitnesses
open PredictionFalsificationLedger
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

def witnesses : List Witness := [⟨"counts","Frozen ledger counts are positive and bounded by the complete census.",countsCheck⟩,⟨"controls","Every frozen claim has passing controls.",controlsCheck⟩,⟨"direction","Outcomes do not rewrite predictions.",directionCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.PredictionFalsificationLedgerEntryWitnesses
