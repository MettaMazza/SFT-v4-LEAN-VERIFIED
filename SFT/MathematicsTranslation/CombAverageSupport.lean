import SFT.MathematicsTranslation.CombEnumeration

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

private theorem strictlyBelowTotal (p q : Nat) (w : List Nat) (nonempty : w ≠ [])
    (below : ∀ x ∈ w, q*x < p) : q*w.sum < p*w.length := by
  induction w with
  | nil => exact (nonempty rfl).elim
  | cons a tail ih =>
    have first := below a (by simp)
    have rest : q*tail.sum ≤ p*tail.length := by
      by_cases empty : tail = []
      · simp [empty]
      · exact Nat.le_of_lt (ih empty (fun x hx => below x (by simp [hx])))
    simp only [List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_succ]
    omega

theorem averageForcesWitness (p q : Nat) (w : List Nat) (nonempty : w ≠ [])
    (total : p*w.length ≤ q*w.sum) : ∃ x ∈ w, p ≤ q*x := by
  by_cases h : ∃ x ∈ w, p ≤ q*x
  · exact h
  · have below : ∀ x ∈ w, q*x < p := by
      intro x hx
      exact Nat.lt_of_not_ge (fun ge => h ⟨x,hx,ge⟩)
    have smaller := strictlyBelowTotal p q w nonempty below
    omega

theorem binaryAverageMember : ∃ w ∈ words [0,1] 3, 2 ≤ w.sum := by
  let weights := (words [0,1] 3).map List.sum
  obtain ⟨x,hx,hbound⟩ := averageForcesWitness 3 2 weights (by decide +kernel) (by decide +kernel)
  obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hx
  exact ⟨w,hw,by omega⟩

end SFT.MathematicsTranslation.Comb
