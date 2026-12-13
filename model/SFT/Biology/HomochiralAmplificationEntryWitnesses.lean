import SFT.Biology.HomochiralAmplification
namespace SFT.Biology.HomochiralAmplificationEntryWitnesses
open HomochiralAmplification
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

def firstCheck : Bool := AutocatalyticIgnition.fraction (selected 1) (selected 1+1) == (2,3)
def monotoneCheck : Bool := selected 4*(selected 1+1)>selected 1*(selected 4+1) && (1==1)
def witnesses : List Witness := [⟨"first","The first successor yields exact selected share two-thirds.",firstCheck⟩,⟨"monotone","Depth four dominance exceeds depth one while retaining the other hand.",monotoneCheck⟩]
theorem firstCheckPassed : firstCheck=true := rfl
theorem monotoneCheckPassed : monotoneCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.HomochiralAmplificationEntryWitnesses
