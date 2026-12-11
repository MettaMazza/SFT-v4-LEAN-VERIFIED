import Std
namespace SFT.MathematicsTranslation.Linear.BasisDimension

/-- The source accumulates each component of the two ordered columns. -/
def coordinateImage (a b : Nat) : List Nat :=
  (List.range 2).map fun i => a * ([1,0] : List Nat)[i]! + b * ([1,1] : List Nat)[i]!

theorem coordinateFormula (a b : Nat) : coordinateImage a b = [a+b,b] := by
  simp [coordinateImage, List.range_succ]

theorem uniqueCoordinates (a b c d : Nat)
    (h : coordinateImage a b = coordinateImage c d) : a = c ∧ b = d := by
  simp only [coordinateFormula, List.cons.injEq] at h
  omega

theorem imageCriterion (x y : Nat) :
    (∃ a b, coordinateImage a b = [x,y]) ↔ y ≤ x := by
  constructor
  · rintro ⟨a,b,h⟩
    simp only [coordinateFormula, List.cons.injEq] at h
    omega
  · intro h
    exact ⟨x-y,y,by rw [coordinateFormula, Nat.sub_add_cancel h]⟩

theorem registeredObservation : coordinateImage 1 2 = [3,2] := rfl

end SFT.MathematicsTranslation.Linear.BasisDimension
