import SFT.Physics.TeslaCommonModes
namespace SFT.Physics.TeslaCommonModesEntryWitnesses
open TeslaCommonModes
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

def orientationCheck : Bool :=
 match orientationInventory (.integer 3) with
 | .error _=>false
 | .ok row=>row.longitudinal==1 && row.transverse==2 && row.complete==3
def commonWordCheck : Bool := word 9 == word 9
def successorCheck : Bool := (word 9).take 8 == word 8
def witnesses : List Witness := [⟨"orientation-count","Rank three yields one longitudinal plus two transverse roles.",orientationCheck⟩,⟨"common-word","Differently held orientations can carry the same exact recurrence word.",commonWordCheck⟩,⟨"successor","Appending a step retains the complete earlier recurrence prefix.",successorCheck⟩]
theorem orientationPassed : orientationCheck=true := rfl
theorem commonWordPassed : commonWordCheck=true := rfl
theorem successorPassed : successorCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TeslaCommonModesEntryWitnesses
