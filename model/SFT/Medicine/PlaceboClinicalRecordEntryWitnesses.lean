import SFT.Medicine.PlaceboClinicalRecord
namespace SFT.Medicine.PlaceboClinicalRecordEntryWitnesses
open PlaceboClinicalRecord
def eightCheck : Bool := fields.length==8 && distinctFields fields
def pairsCheck : Bool := pairs.length==28
def objectiveCheck : Bool := !reportOnlyIsObjective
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

def witnesses : List Witness := [⟨"eight","Eight clinical fields remain distinct.",eightCheck⟩,⟨"pairs","Every field pair is distinguished.",pairsCheck⟩,⟨"objective","Report alone is not objective physiology.",objectiveCheck⟩]
theorem eightCheckPassed : eightCheck=true := rfl
theorem pairsCheckPassed : pairsCheck=true := rfl
theorem objectiveCheckPassed : objectiveCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Medicine.PlaceboClinicalRecordEntryWitnesses
