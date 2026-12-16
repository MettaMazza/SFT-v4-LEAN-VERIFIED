import SFT.MathematicsTranslation.CombExtremalFamilies
import SFT.MathematicsTranslation.CombExtremalFoldAgreement
import SFT.MathematicsTranslation.Comb007
import SFT.MathematicsTranslation.Binding1725
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

def scoredMaximum (size : Nat → Nat) (valid : Nat → Bool) (masks : List Nat) (best : Nat) :=
  masks.foldl (fun b m => max b (if valid m then size m else 0)) best

theorem pruningExact (size : Nat → Nat) (valid : Nat → Bool) (masks : List Nat) (best : Nat) :
    masks.foldl (fun b m => if size m ≤ b then b else if valid m then size m else b) best =
      scoredMaximum size valid masks best := by
  unfold scoredMaximum
  induction masks generalizing best with
  | nil => rfl
  | cons m ms ih =>
    rw [List.foldl_cons, List.foldl_cons, ih]
    have step : (if size m ≤ best then best else if valid m then size m else best) =
        max best (if valid m then size m else 0) := by
      cases valid m
      · change (if size m ≤ best then best else best) = max best 0
        have ez : max best 0 = best := by cases best <;> rfl
        rw [ez]; split <;> rfl
      · change (if size m ≤ best then best else size m) = max best (size m)
        rw [Nat.max_def]
        split
        next h =>
          split
          next k => exact Nat.le_antisymm k h
          next => rfl
        next h => rw [if_pos (Nat.le_of_not_le h)]

    rw [step]

theorem antichainPruning (n : Nat) :
    antichainMax n =
      let subsets := (List.range (n+1)).flatMap fun k => choose k (List.range n)
      scoredMaximum (fun m => (selected subsets m).length)
        (fun m => pairwise incomparable (selected subsets m))
        (List.range (2^subsets.length)) 0 := by
  let subsets := (List.range (n+1)).flatMap fun k => choose k (List.range n)
  exact pruningExact (fun m => (selected subsets m).length)
    (fun m => pairwise incomparable (selected subsets m))
    (List.range (2^subsets.length)) 0
end SFT.MathematicsTranslation.Comb

namespace SFT.MathematicsTranslation.Comb
theorem maximumBound (size : Nat → Nat) (valid : Nat → Bool)
    (masks : List Nat) (best bound : Nat) :
    scoredMaximum size valid masks best ≤ bound ↔
      best ≤ bound ∧ ∀ m ∈ masks, valid m = true → size m ≤ bound := by
  induction masks generalizing best with
  | nil => exact ⟨fun h => ⟨h,fun _ k => nomatch k⟩,fun h => h.1⟩
  | cons m ms ih =>
    change scoredMaximum size valid ms (max best (if valid m then size m else 0)) ≤ bound ↔ _
    have pair (a b : Nat) : max a b ≤ bound ↔ a ≤ bound ∧ b ≤ bound := by
      rw [Nat.max_def]
      split
      next h => exact ⟨fun k => ⟨Nat.le_trans h k,k⟩,And.right⟩
      next h => exact ⟨fun k => ⟨k,Nat.le_trans (Nat.le_of_not_le h) k⟩,And.left⟩
    apply Iff.trans (ih _)
    constructor
    · rintro ⟨le,rest⟩
      obtain ⟨left,right⟩ := (pair _ _).mp le
      refine ⟨left,?_⟩
      intro x hx validX
      cases hx with
      | head => rw [if_pos validX] at right; exact right
      | tail _ t => exact rest _ t validX
    · rintro ⟨le,rest⟩
      refine ⟨(pair _ _).mpr ⟨le,?_⟩,fun x hx => rest x (.tail _ hx)⟩
      split
      next h => exact rest m (.head _) h
      next => exact Nat.zero_le _

end SFT.MathematicsTranslation.Comb

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration
theorem middleLayerWitness :
    let subsets := (List.range 5).flatMap fun k => choose k (List.range 4)
    selected subsets 2016 = [[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]] ∧
      pairwise incomparable (selected subsets 2016) = true := by
  decide +kernel
end SFT.MathematicsTranslation.Comb

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

private theorem allRule {α : Type} (f : α → Bool) (xs : List α) :
    xs.all f = true ↔ ∀ y ∈ xs, f y = true := by
  induction xs with
  | nil => exact ⟨fun _ _ h => (nomatch h),fun _ => rfl⟩
  | cons x xs ih =>
    constructor
    · intro h y hy
      have both : f x = true ∧ xs.all f = true := by
        change (f x && xs.all f) = true at h
        revert h; cases f x <;> cases xs.all f <;> decide
      cases hy with
      | head => exact both.1
      | tail _ ht => exact ih.mp both.2 _ ht
    · intro h
      change (f x && xs.all f) = true
      rw [h x (.head _),ih.mpr (fun y hy => h y (.tail _ hy))]; rfl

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

private theorem primaryValid {α : Type} (ok : α → α → Bool) (xs : List α)
    (h : pairwise ok xs = true) : xs.Pairwise (fun x y => ok x y = true) := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih =>
    have both : xs.all (ok x) = true ∧ pairwise ok xs = true := by
      change (xs.all (ok x) && pairwise ok xs) = true at h
      revert h; cases xs.all (ok x) <;> cases pairwise ok xs <;> decide
    exact .cons ((allRule _ _).mp both.1) (ih both.2)


private theorem maximumSix (size : Nat → Nat) (valid : Nat → Bool)
    (ms : List Nat) (w : Nat) (member : w ∈ ms) (won : valid w = true) (six : size w = 6)
    (upper : ∀ m ∈ ms, valid m = true → size m ≤ 6) : scoredMaximum size valid ms 0 = 6 := by
  have le := (maximumBound size valid ms 0 6).2 ⟨by decide,upper⟩
  apply Nat.le_antisymm le
  have k := ((maximumBound size valid ms 0 _).1 (Nat.le_refl _)).2 w member won
  rw [six] at k
  exact k


private def domain := (List.range 5).flatMap fun k => choose k (List.range 4)

theorem antichainFour : antichainMax 4 = 6 := by
  rw [antichainPruning]
  change scoredMaximum (fun m => (selected domain m).length)
    (fun m => pairwise incomparable (selected domain m)) (List.range (2^domain.length)) 0 = 6
  apply maximumSix _ _ _ 2016
  · exact (rangeMembers _ _ []).mpr (.inl (by decide +kernel))
  · decide +kernel
  · decide +kernel
  · intro m _ hv
    have member := (SFT.Translation1750.ExtremalSetReview.familiesExact incomparable domain _).2
      ⟨SFT.Translation1750.ExtremalSetReview.selectedIsSublist _ m, primaryValid _ _ hv⟩
    have bound : (SFT.Translation1750.ExtremalSetReview.families incomparable domain).all
      (fun ys => decide (ys.length ≤ 6)) = true := by decide +kernel
    exact of_decide_eq_true ((allRule _ _).mp bound _ member)

theorem independentFourSize : CombIndependent.antichain = 6 :=
  SFT.Translation1750.ExtremalSetReview.extremalFoldsAgree.trans antichainFour

end SFT.MathematicsTranslation.Comb

