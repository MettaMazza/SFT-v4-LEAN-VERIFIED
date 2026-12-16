import SFT.MathematicsTranslation.CombRamseyFaces

namespace SFT.MathematicsTranslation.Comb.RamseyPredecessor
open CombEnumeration

def triangleAt (n m : Nat) :=
  let vertices := List.range n
  let colors := colorEdges (choose 2 vertices) m
  (choose 3 vertices).any (monochrome colors)

theorem fiveCycleEdges :
    selected (choose 2 (List.range 5)) 665 = [[0,1],[0,4],[1,2],[2,3],[3,4]] := by decide +kernel

theorem fiveAvoids : triangleAt 5 665 = false := by decide +kernel

private theorem rangeAll (f : Nat → Bool) (n : Nat) (acc : List Nat)
    (h : (List.range.loop n acc).all f = true) :
    (∀ i, i < n → f i = true) ∧ acc.all f = true := by
  induction n generalizing acc with
  | zero => exact ⟨fun i hi => False.elim (Nat.not_lt_zero i hi),h⟩
  | succ n ih =>
    obtain ⟨prior,rest⟩ := ih (n::acc) h
    change (f n && acc.all f) = true at rest
    have both : f n = true ∧ acc.all f = true := by
      revert rest <;> cases f n <;> cases acc.all f <;> decide
    refine ⟨fun i hi => ?_,both.2⟩
    cases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with
    | inl e => cases e; exact both.1
    | inr l => exact prior i l

theorem sixForces (m : Nat) (h : m < 32768) : triangleAt 6 m = true := by
  exact (rangeAll (triangleAt 6) 32768 [] RamseyCertificate.primaryRamsey).1 m h

theorem precedingBoundary :
    (∃ m < 1024, triangleAt 5 m = false) ∧
    (∀ m < 32768, triangleAt 6 m = true) :=
  ⟨⟨665,by decide,fiveAvoids⟩, sixForces⟩

end SFT.MathematicsTranslation.Comb.RamseyPredecessor
