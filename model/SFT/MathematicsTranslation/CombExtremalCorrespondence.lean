import SFT.Foundation.FractionReduction
import SFT.MathematicsTranslation.CombExtremalWitnessRetention
import SFT.MathematicsTranslation.CombIndependent

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation

open SFT.Foundation SFT.Foundation.FractionReduction
private theorem divideParts (r d q : Nat) (hr : r < d) :
    (r+d*q)/d = q := by
  have hd := Nat.lt_of_le_of_lt (Nat.zero_le _) hr
  induction q with
  | zero => exact divisionBelow _ _ hd hr
  | succ q ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc, divisionRemoves _ _ hd (Nat.le_add_left _ _),
        ExactCast.addSubtract, ih]

private theorem divideTwice (m d : Nat) (hd : 0 < d) :
    m/d/2 = m/(d*2) := by
  let r := m%d
  let t := m/d%2
  let q := m/d/2
  have hr : r < d := Nat.mod_lt _ hd
  have ht : t ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by decide : 0<2))
  have bound : r+d*t < d*2 := by
    have h := Nat.mul_le_mul_left d ht
    rw [Nat.mul_one] at h
    change r+d*t < d*1+d
    rw [Nat.mul_one]
    exact Nat.add_lt_add_of_lt_of_le hr h
  have eq : r+d*t+(d*2)*q = m := by
    rw [mulAssoc, Nat.add_assoc, ← Nat.mul_add]
    exact (congrArg (fun k => r+d*k) (remainderQuotient (m/d) 2 (by decide))).trans (remainderQuotient m d hd)
  exact ((congrArg (fun n => n/(d*2)) eq.symm).trans (divideParts _ _ _ bound)).symm

private theorem shiftQuotient (m i : Nat) : m >>> i = m / 2^i := by
  induction i with
  | zero =>
    change m = m/1
    have base := divisionMultiple 1 m (by decide)
    rw [Nat.one_mul] at base
    exact base.symm
  | succ i ih =>
    rw [Nat.shiftRight_succ, ih, Nat.pow_succ]
    exact divideTwice _ _ (Nat.pow_pos (by decide))

theorem filterStep {α : Type} (p : α → Bool) (x : α) (xs : List α) :
    (x :: xs).filter p = (if p x then x :: xs.filter p else xs.filter p) := by
  cases h : p x with
  | true => exact List.filter_cons_of_pos h
  | false => exact List.filter_cons_of_neg (fun e => Bool.noConfusion (h.symm.trans e))

private theorem oneTest (n : Nat) : (n == 1) = decide (n = 1) := by
  cases n with
  | zero => rfl
  | succ n => cases n <;> rfl
private theorem selectingPairs {α : Type} (pairs : List (α × Nat)) (m : Nat) :
    (pairs.filterMap fun (x,i) => if (m / 2^i)%2 == 1 then some x else none) =
    (pairs.filter fun item => CombEnumeration.maskBit m item.2).map Prod.fst := by
  induction pairs with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨x,i⟩ := p
    let xbit := (m / 2^i)%2 == 1
    have same : CombEnumeration.maskBit m i = xbit := by
      unfold CombEnumeration.maskBit
      rw [shiftQuotient]
      exact (oneTest _).symm
    rw [List.filterMap_cons,filterStep]
    change (match (if xbit then some x else none) with
        | none => _
        | some a => a :: _) = List.map (Prod.fst : α × Nat → α) (if CombEnumeration.maskBit m i then _ else _)
    rw [same]
    cases xbit with
    | false => exact ih
    | true => exact congrArg (x :: ·) ih

theorem selectionsAgree {α : Type} (xs : List α) (m : Nat) :
    CombIndependent.selected xs m = CombEnumeration.selected xs m := selectingPairs _ _

private theorem shiftedChecks {α : Type} (test : α → α → Bool) (x : α) (tail entries : List α) (i : Nat) :
    ((entries.zipIdx (i+1)).all fun (a,j) => ((x::tail).drop (j+1)).all (test a)) =
    ((entries.zipIdx i).all fun (a,j) => (tail.drop (j+1)).all (test a)) := by
  induction entries generalizing i with
  | nil => rfl
  | cons a rest ih =>
    exact congrArg (fun b => (tail.drop (i+1)).all (test a) && b) (ih (i+1))

theorem pairTestsAgree {α : Type} (test : α → α → Bool) (xs : List α) :
    CombIndependent.pairwise test xs = CombEnumeration.pairwise test xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    exact (congrArg (fun b => xs.all (test x) && b) (shiftedChecks test x xs xs 0)).trans
      (congrArg (fun b => xs.all (test x) && b) ih)

def independentSubsets := (List.range 5).flatMap fun k => CombIndependent.choose k (List.range 4)

theorem sameSubsetOrder : independentSubsets = fourLabelSubsets := by decide +kernel

def independentMaximalMasks :=
  attainingMasks (List.range (2^16))
    (fun m => CombIndependent.pairwise CombIndependent.incomparable (CombIndependent.selected independentSubsets m))
    (fun m => (CombIndependent.selected independentSubsets m).length) 6

private theorem filterAgreement (p q : Nat → Bool) (h : ∀ m, p m = q m) (xs : List Nat) :
    xs.filter p = xs.filter q := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [filterStep,filterStep,h x,ih]

theorem bothRetainSameMasks : independentMaximalMasks = maximalMasks := by
  unfold independentMaximalMasks maximalMasks attainingMasks
  have len : fourLabelSubsets.length = 16 := by decide +kernel
  rw [len]
  apply filterAgreement
  intro m
  dsimp only
  rw [sameSubsetOrder, selectionsAgree, pairTestsAgree]
  rfl
end SFT.Translation1750.ExtremalSetReview
