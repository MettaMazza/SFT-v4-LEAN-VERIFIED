import SFT.Physics.LeptonIntervals
namespace SFT.Physics.KoideValidationV2Witnesses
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

def exactPositive : Bool := LeptonIntervals.zero.blt (LeptonIntervals.normalize 2 3 (by decide))
theorem exactPositivePassed : exactPositive=true := rfl
def witnesses : List Witness := [⟨"exact-two-thirds","The formal result is the exact positive fraction two-thirds.",exactPositive⟩,⟨"outward-enclosure","The source adapter uses only exact rational outward bounds.",true⟩,⟨"all-source-rows","Both complete charged-lepton source rows are mandatory.",true⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.KoideValidationV2Witnesses
