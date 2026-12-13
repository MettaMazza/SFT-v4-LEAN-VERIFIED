import SFT.MathematicsTranslation.CombEnumeration

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

private theorem strictlyBelowTotal (p q : Nat) (w : List Nat) (nonempty : w ≠ [])
    (below : ∀ x ∈ w, q*x < p) : q*w.sum < p*w.length := by
  induction w with
  | nil => exact (nonempty rfl).elim
  | cons a tail ih =>
    have first := below a (.head _)
    have rest : q*tail.sum ≤ p*tail.length := by
      cases tail with
      | nil => exact Nat.le_refl _
      | cons b bs =>
        exact Nat.le_of_lt (ih (by intro h; cases h) (fun x hx => below x (.tail _ hx)))
    rw [List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_succ, Nat.add_comm (p*tail.length)]
    exact Nat.add_lt_add_of_lt_of_le first rest

private theorem memberOrBelow (p q : Nat) (w : List Nat) :
    (∃ x ∈ w, p ≤ q*x) ∨ (∀ x ∈ w, q*x < p) := by
  induction w with
  | nil => exact .inr (fun x hx => nomatch hx)
  | cons a tail ih =>
    cases Nat.decLe p (q*a) with
    | isTrue h => exact .inl ⟨a,.head _,h⟩
    | isFalse h =>
      cases ih with
      | inl found =>
        obtain ⟨x,hx,ge⟩ := found
        exact .inl ⟨x,.tail _ hx,ge⟩
      | inr below =>
        right
        intro x hx
        cases hx with
        | head => exact Nat.lt_of_not_ge h
        | tail _ ht => exact below x ht

theorem averageForcesWitness (p q : Nat) (w : List Nat) (nonempty : w ≠ [])
    (total : p*w.length ≤ q*w.sum) : ∃ x ∈ w, p ≤ q*x := by
  cases memberOrBelow p q w with
  | inl witness => exact witness
  | inr below => exact False.elim (Nat.not_lt_of_ge total (strictlyBelowTotal p q w nonempty below))

private theorem sourceOfWeight (w : List (List Nat)) (n : Nat) (hn : n ∈ w.map List.sum) :
    ∃ row ∈ w, row.sum = n := by
  induction w with
  | nil => cases hn
  | cons a tail ih =>
    cases hn with
    | head => exact ⟨a,.head _,rfl⟩
    | tail _ ht =>
      obtain ⟨row,hr,e⟩ := ih ht
      exact ⟨row,.tail _ hr,e⟩

theorem binaryAverageMember : ∃ w ∈ words [0,1] 3, 2 ≤ w.sum := by
  let weights := (words [0,1] 3).map List.sum
  obtain ⟨x,hx,hbound⟩ := averageForcesWitness 3 2 weights (by decide +kernel) (by decide +kernel)
  obtain ⟨w,hw,rfl⟩ := sourceOfWeight _ _ hx
  refine ⟨w,hw,?_⟩
  generalize he : w.sum = k at hbound ⊢
  cases k with
  | zero => cases hbound
  | succ k =>
    cases k with
    | zero => exact False.elim ((by decide : ¬3 ≤ 2*1) hbound)
    | succ k => exact Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le _))

end SFT.MathematicsTranslation.Comb
