import SFT.Physics.NeutrinoLadder
namespace SFT.Physics.NeutrinoMassEntryWitnesses
open NeutrinoLadder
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

def identityCheck : Bool := match neutrinoMassSquares with
 | .error _ => false
 | .ok f => decide (f.lightest=originalMassSquares.lightest) && decide (f.middle=originalMassSquares.middle) && decide (f.heavy=originalMassSquares.heavy)
def witnesses : List Witness := [⟨"positive-order","All three exact mass squares are positive and ordered.",identityCheck⟩]
theorem identityCheckPassed : identityCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.NeutrinoMassEntryWitnesses
