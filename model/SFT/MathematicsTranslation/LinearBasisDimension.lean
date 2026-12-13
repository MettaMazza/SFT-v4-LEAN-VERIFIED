import Std
namespace SFT.MathematicsTranslation.Linear.BasisDimension

/-- Accumulate the two ordered columns component by component. -/
def coordinateImage (a b : Nat) : List Nat :=
  List.zipWith (fun x y => a * x + b * y) [1,0] [1,1]

theorem coordinateFormula (a b : Nat) : coordinateImage a b = [a+b,b] := by
  change [a*1+b*1,a*0+b*1] = _
  rw [Nat.mul_one, Nat.mul_one, Nat.mul_zero, Nat.zero_add]

private theorem cancelRight (a c k : Nat) : a+k = c+k → a = c := by
  induction k with
  | zero => exact fun h => h
  | succ k ih => exact fun h => ih (Nat.succ.inj h)

theorem uniqueCoordinates (a b c d : Nat)
    (h : coordinateImage a b = coordinateImage c d) : a = c ∧ b = d := by
  rw [coordinateFormula, coordinateFormula] at h
  have hs : a+b = c+d := congrArg (fun xs => xs.headD 0) h
  have hb : b = d := congrArg (fun xs => xs.tail.headD 0) h
  cases hb
  exact ⟨cancelRight a c b hs, rfl⟩

theorem imageCriterion (x y : Nat) :
    (∃ a b, coordinateImage a b = [x,y]) ↔ y ≤ x := by
  constructor
  · intro ⟨a,b,h⟩
    rw [coordinateFormula] at h
    have hs : a+b = x := congrArg (fun xs => xs.headD 0) h
    have hb : b = y := congrArg (fun xs => xs.tail.headD 0) h
    cases hs
    cases hb
    exact Nat.le_add_left _ _
  · intro h
    have inverse (u v : Nat) (hu : v ≤ u) : u-v+v = u := by
      induction v generalizing u with
      | zero => rfl
      | succ v ih =>
        cases u with
        | zero => exact False.elim (Nat.not_succ_le_zero _ hu)
        | succ u =>
          rw [Nat.succ_sub_succ]
          exact congrArg Nat.succ (ih u (Nat.le_of_succ_le_succ hu))
    exact ⟨x-y, y, by rw [coordinateFormula, inverse x y h]⟩

theorem registeredObservation : coordinateImage 1 2 = [3,2] := rfl
end SFT.MathematicsTranslation.Linear.BasisDimension
