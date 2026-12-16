import SFT.Host.NatFraction
import SFT.MathematicsTranslation.CombExtremalFamilies

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation.CombEnumeration

private def pick {α : Type} (xs : List α) (m k : Nat) :=
  ((xs.zipIdx k).filter (fun p => maskBit m p.2)).map Prod.fst

private theorem pickCons {α : Type} (x : α) (xs : List α) (m k : Nat) :
    pick (x::xs) m k = if maskBit m k then x :: pick xs m (k+1) else pick xs m (k+1) := by
  unfold pick
  rw [List.zipIdx_cons,List.filter.eq_2]
  cases maskBit m k <;> rfl

private theorem inOriginal {α : Type} (x : α) (xs : List α) (m k : Nat)
    (h : x ∈ pick xs m k) : x ∈ xs := by
  induction xs generalizing k with
  | nil => cases h
  | cons y ys ih =>
    rw [pickCons] at h
    cases eq : maskBit m k with
    | false => rw [eq] at h; exact .tail _ (ih _ h)
    | true =>
      rw [eq] at h
      change x ∈ y :: pick ys m (k+1) at h
      cases h with
      | head => exact .head _
      | tail _ h => exact .tail _ (ih _ h)

private theorem indexed {α : Type} (xs : List α) (unique : xs.Nodup) (m k i : Nat) (hi : i < xs.length) :
    xs[i] ∈ pick xs m k ↔ maskBit m (i+k) = true := by
  induction xs generalizing k i with
  | nil => exact False.elim (Nat.not_lt_zero _ hi)
  | cons x xs ih =>
    obtain ⟨fresh,tail⟩ := List.pairwise_cons.mp unique
    rw [pickCons]
    cases i with
    | zero =>
      rw [Nat.zero_add]
      change x ∈ _ ↔ _
      cases h : maskBit m k with
      | true => exact ⟨fun _ => rfl,fun _ => .head _⟩
      | false => exact ⟨fun t => False.elim (fresh x (inOriginal x xs m (k+1) t) rfl),fun e => nomatch e⟩
    | succ i =>
      have lt := Nat.lt_of_succ_lt_succ hi
      rw [List.getElem_cons_succ,Nat.succ_add]
      have step := ih tail (k+1) i lt
      cases h : maskBit m k with
      | false => exact step
      | true =>
        change xs[i] ∈ x :: pick xs m (k+1) ↔ _
        constructor
        · intro t
          have remove (a : α) (ys : List α) (ne : x ≠ a) (p : a ∈ x::ys) : a ∈ ys := by
            cases p with
            | head => exact False.elim (ne rfl)
            | tail _ p => exact p
          exact step.mp (remove _ _ (fresh _ (List.getElem_mem lt)) t)
        · intro t; exact .tail _ (step.mpr t)

-- The selected mask reads the low bit after i successive shifts.
theorem memberAtBit {α : Type} (xs : List α) (unique : xs.Nodup) (m i : Nat) (hi : i < xs.length) :
    xs[i] ∈ selected xs m ↔ maskBit m i = true :=
  indexed xs unique m 0 i hi

private theorem shift (m i : Nat) : m >>> (i+1) = (m/2) >>> i := by
  induction i with
  | zero => rfl
  | succ i ih => exact congrArg (· / 2) ih

private theorem digit (m : Nat) : m%2 = (maskBit m 0).toNat := by
  change m%2 = (decide (m%2 = 1)).toNat
  have h := Nat.mod_lt m (by decide : 0 < 2)
  generalize m%2 = x at *
  cases x with
  | zero => rfl
  | succ x =>
    cases x with
    | zero => rfl
    | succ x => exact False.elim (Nat.not_lt_of_ge (Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le x))) h)

private theorem bounded (k m n : Nat) (hm : m < 2^k) (hn : n < 2^k)
    (same : ∀ i, i < k → maskBit m i = maskBit n i) : m = n := by
  induction k generalizing m n with
  | zero =>
    exact (Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ hm)).trans
      (Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ hn)).symm
  | succ k ih =>
    have parts (x : Nat) := SFT.Host.NatFraction.remainder_add_mul_quotient x 2 (by decide)
    have lower (x : Nat) (hx : x < 2^(k+1)) : x/2 < 2^k := by
      rw [Nat.pow_succ,Nat.mul_comm] at hx
      apply Nat.lt_of_not_ge
      intro h
      have b := Nat.le_trans (Nat.mul_le_mul_left 2 h) (Nat.le_add_left _ (x%2))
      rw [parts] at b
      exact Nat.not_lt_of_ge b hx
    have halves := ih (m/2) (n/2) (lower m hm) (lower n hn) (by
      intro i hi
      have e := same (i+1) (Nat.succ_lt_succ hi)
      unfold maskBit at e
      rw [shift,shift] at e
      exact e)
    have last := same 0 (Nat.succ_pos _)
    exact (parts m).symm.trans (Eq.trans (by rw [digit m,digit n,last,halves]) (parts n))

theorem boundedMaskInjective {α : Type} (xs : List α) (unique : xs.Nodup) (m n : Nat)
    (hm : m < 2^xs.length) (hn : n < 2^xs.length) (eq : selected xs m = selected xs n) : m = n := by
  apply bounded xs.length m n hm hn
  intro i hi
  have h := (memberAtBit xs unique m i hi).symm.trans (show xs[i] ∈ selected xs m ↔ xs[i] ∈ selected xs n by rw [eq])
  have iffBits := h.trans (memberAtBit xs unique n i hi)
  revert iffBits
  cases maskBit m i <;> cases maskBit n i <;> decide

theorem onlyRetainedMask (m : Nat) (h : m ∈ maximalMasks) : m = 2016 :=
  boundedMaskInjective fourLabelSubsets (by decide +kernel) m 2016
    ((maximalMasks_exact _).1 h).1 (by decide +kernel)
    ((retainedFamilyUnique _ h).trans (retainedFamilyUnique _ middleLayerRetained).symm)

end SFT.Translation1750.ExtremalSetReview
