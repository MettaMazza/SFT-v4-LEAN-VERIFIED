import SFT.Mathematics.ExactRatioRelations
namespace SFT.Mathematics.HeldShorterPart
open SFT.Foundation.ExactOperations

/-- The side is retained as a label, never as a signed magnitude. -/
inductive Side where
 | first | second

set_option genInjectivity false in
structure HeldSeparation where
 side : Side
 first : PositiveFraction
 second : PositiveFraction

theorem HeldSeparation.mk.inj {x0 x1 x2 y0 y1 y2} (h : HeldSeparation.mk x0 x1 x2 = HeldSeparation.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem HeldSeparation.mk.inj_iff {x0 x1 x2 y0 y1 y2} : HeldSeparation.mk x0 x1 x2 = HeldSeparation.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact HeldSeparation.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def noLonger (a b : PositiveFraction) : Prop :=
 a.numerator*b.denominator ≤ b.numerator*a.denominator

def shorter (h : HeldSeparation) : PositiveFraction :=
 if h.first.numerator*h.second.denominator ≤ h.second.numerator*h.first.denominator then h.first else h.second

def heldSide (h : HeldSeparation) : Side := h.side

theorem selectedFromGenerated (h : HeldSeparation) :
 shorter h=h.first ∨ shorter h=h.second := by
 unfold shorter
 split
 · exact Or.inl rfl
 · exact Or.inr rfl

theorem positiveSeparation (h : HeldSeparation) : 0<(shorter h).numerator :=
 (shorter h).positive

theorem shorterThanFirst (h : HeldSeparation) : noLonger (shorter h) h.first := by
 unfold shorter
 split
 · exact Nat.le_refl _
 · next hn => exact Nat.le_of_lt (Nat.lt_of_not_ge hn)

theorem shorterThanSecond (h : HeldSeparation) : noLonger (shorter h) h.second := by
 unfold shorter
 split
 · next he => exact he
 · exact Nat.le_refl _

theorem sideRetained (h : HeldSeparation) : heldSide h=h.side := rfl

theorem sideDoesNotChangeMagnitude (side : Side) (h : HeldSeparation) :
 shorter { h with side := side }=shorter h := rfl

theorem tiePreservesExactValue (h : HeldSeparation)
 (tie : h.first.numerator*h.second.denominator=h.second.numerator*h.first.denominator) :
 (shorter h).numerator*h.second.denominator=
 h.second.numerator*(shorter h).denominator := by
 unfold shorter
 split
 · exact tie
 · rfl

#print axioms Side
#print axioms HeldSeparation
#print axioms noLonger
#print axioms shorter
#print axioms heldSide
#print axioms selectedFromGenerated
#print axioms positiveSeparation
#print axioms shorterThanFirst
#print axioms shorterThanSecond
#print axioms sideRetained
#print axioms sideDoesNotChangeMagnitude
#print axioms tiePreservesExactValue
end SFT.Mathematics.HeldShorterPart
