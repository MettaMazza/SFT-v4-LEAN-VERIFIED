import SFT.MathematicsTranslation.CombEnumeration

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation
open CombEnumeration

-- The source programs expose only the scalar. The review can also expose each attaining mask.
def attainingMasks (masks : List Nat) (valid : Nat → Bool) (size : Nat → Nat) (best : Nat) :=
  masks.filter fun m => valid m && (size m == best)

private theorem filteredMember (p : Nat → Bool) (xs : List Nat) (x : Nat) :
    x ∈ xs.filter p ↔ x ∈ xs ∧ p x = true := by
  induction xs with
  | nil => exact ⟨(fun h => nomatch h), (fun h => nomatch h.1)⟩
  | cons y ys ih =>
    cases hy : p y with
    | false =>
      rw [List.filter_cons_of_neg (by rw [hy]; decide)]
      constructor
      · intro h
        exact ⟨List.Mem.tail _ (ih.mp h).1, (ih.mp h).2⟩
      · intro ⟨h,hp⟩
        cases h with
        | head => rw [hy] at hp; cases hp
        | tail _ h => exact ih.mpr ⟨h,hp⟩
    | true =>
      rw [List.filter_cons_of_pos hy]
      constructor
      · intro h
        cases h with
        | head => exact ⟨.head _,hy⟩
        | tail _ h => exact ⟨.tail _ (ih.mp h).1,(ih.mp h).2⟩
      · intro ⟨h,hp⟩
        cases h with
        | head => exact .head _
        | tail _ h => exact .tail _ (ih.mpr ⟨h,hp⟩)

private theorem rangeMembers (n x : Nat) (tail : List Nat) :
    x ∈ List.range.loop n tail ↔ x < n ∨ x ∈ tail := by
  induction n generalizing tail with
  | zero =>
    exact ⟨Or.inr, fun h => h.elim (fun hn => (Nat.not_lt_zero _ hn).elim) id⟩
  | succ n ih =>
    constructor
    · intro h
      cases (ih (n :: tail)).mp h with
      | inl k => exact .inl (Nat.lt_succ_of_lt k)
      | inr k =>
        cases k with
        | head => exact .inl (Nat.lt_succ_self _)
        | tail _ hm => exact .inr hm
    · intro h
      apply (ih (n :: tail)).mpr
      cases h with
      | inr k => exact .inr (.tail _ k)
      | inl k =>
        cases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ k) with
        | inl lt => exact .inl lt
        | inr eq => cases eq; exact .inr (.head _)

theorem attainingMasks_exact (masks : List Nat) (valid : Nat → Bool) (size : Nat → Nat)
    (best m : Nat) : m ∈ attainingMasks masks valid size best ↔
    m ∈ masks ∧ valid m = true ∧ size m = best := by
  constructor
  · intro h
    obtain ⟨hm,hp⟩ := (filteredMember _ _ _).mp h
    change (valid m && (size m == best)) = true at hp
    cases hv : valid m <;> rw [hv] at hp
    · cases hp
    · exact ⟨hm,rfl,Nat.eq_of_beq_eq_true hp⟩
  · intro ⟨hm,hv,hs⟩
    apply (filteredMember _ _ _).mpr
    refine ⟨hm,?_⟩
    change (valid m && (size m == best)) = true
    rw [hv,hs]
    have reflBeq (n : Nat) : (n == n) = true := by
      induction n with
      | zero => rfl
      | succ n ih => exact ih
    exact reflBeq best

def fourLabelSubsets := (List.range 5).flatMap fun k => choose k (List.range 4)
def feasible (m : Nat) := pairwise incomparable (selected fourLabelSubsets m)
def cardinality (m : Nat) := (selected fourLabelSubsets m).length
def maximalMasks := attainingMasks (List.range (2^fourLabelSubsets.length)) feasible cardinality 6

theorem maximalMasks_exact (m : Nat) : m ∈ maximalMasks ↔
    m < 2^fourLabelSubsets.length ∧ feasible m = true ∧ cardinality m = 6 := by
  let n := 2^fourLabelSubsets.length
  have masks := attainingMasks_exact (List.range n) feasible cardinality 6 m
  constructor
  · intro h
    obtain ⟨hm,hf,hc⟩ := masks.mp h
    exact ⟨((rangeMembers n m []).mp hm).elim id (fun h => nomatch h),hf,hc⟩
  · intro ⟨hm,hf,hc⟩
    exact masks.mpr ⟨(rangeMembers n m []).mpr (.inl hm),hf,hc⟩

theorem middleLayerRetained : 2016 ∈ maximalMasks :=
  (maximalMasks_exact 2016).2 (by decide +kernel)

end SFT.Translation1750.ExtremalSetReview
