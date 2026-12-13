import SFT.Materials.CrystallographyLaws
namespace SFT.Materials.CrystallographyLaws

theorem equalOpposition (a b : String) (n : Nat) :
    cancel a b n n = ("structural-absence",none) := by
 have sameWeight (k : Nat) : (k == k) = true := by
  induction k with
  | zero => rfl
  | succ _ ih => exact ih
 exact congrArg (fun same : Bool =>
   if same then ("structural-absence",none) else
     if n > n then (a,some (n-n)) else (b,some (n-n))) (sameWeight n)

theorem weightPermutation {xs ys : List Path} (p : xs.Perm ys) (label : String) :
    weight xs label = weight ys label := by
 unfold weight
 let addWeight (n : Nat) (x : Path) := if x.1 == label then n+x.2.toNat else n
 have permutes (seed : Nat) : xs.foldl addWeight seed = ys.foldl addWeight seed := by
  induction p generalizing seed with
  | nil => rfl
  | cons x _ ih => exact ih (addWeight seed x)
  | swap x y tail =>
    apply congrArg (tail.foldl addWeight)
    unfold addWeight
    cases hx : (x.1 == label) <;> cases hy : (y.1 == label) <;>
      first | rfl | exact Nat.add_right_comm _ _ _
  | trans _ _ ih₁ ih₂ => exact (ih₁ seed).trans (ih₂ seed)
 exact permutes 0

theorem axisPermutation {xs ys : List Path} (p : xs.Perm ys) (a b : String) :
    cancel a b (weight xs a) (weight xs b) = cancel a b (weight ys a) (weight ys b) := by
 rw [weightPermutation p a,weightPermutation p b]

theorem nonWrappingCount {α : Type} (word : List α) (k : Nat) :
    (word.zip (word.drop k)).length = word.length - k := by
 have lengthZip (xs ys : List α) (fits : ys.length ≤ xs.length) :
     (xs.zip ys).length = ys.length := by
  induction xs generalizing ys with
  | nil => cases ys with
           | nil => rfl
           | cons _ _ => exact False.elim (Nat.not_succ_le_zero _ fits)
  | cons _ _ ih =>
    cases ys with
    | nil => rfl
    | cons _ _ => exact congrArg Nat.succ (ih _ (Nat.le_of_succ_le_succ fits))
 have lengthDrop := List.length_drop (l := word) (i := k)
 exact (lengthZip word (word.drop k) (lengthDrop ▸ Nat.sub_le _ _)).trans lengthDrop

theorem twinListInvolution (points : List Point) :
    (points.map swap).map swap = points := by
 induction points with
 | nil => rfl
 | cons x xs ih =>
  change swap (swap x) :: (xs.map swap).map swap = x :: xs
  rw [swapTwice,ih]

theorem freshFibre (n : Nat) :
    fibre (n+1) ∉ ((List.range n).map Nat.succ).map fibre := by
 have split {α : Type} {a : α} {xs : List α} (mem : a ∈ xs) :
     (match xs with | [] => False | b :: bs => a = b ∨ a ∈ bs) := by
  induction mem with
  | head => exact Or.inl rfl
  | tail _ member _ => exact Or.inr member
 let absent (xs : List Nat) := fibre (n+1) ∉ (xs.map Nat.succ).map fibre
 have loop (k : Nat) (xs : List Nat) (bound : k ≤ n) (acc : absent xs) :
     absent (List.range.loop k xs) := by
  induction k generalizing xs with
  | zero => exact acc
  | succ k ih =>
    apply ih (k :: xs) (Nat.le_trans (Nat.le_succ k) bound)
    intro h
    rcases split h with eq | member
    · exact (Nat.ne_of_lt bound) (Nat.succ.inj (congrArg Prod.fst eq.symm))
    · exact acc member
 exact loop n [] (Nat.le_refl _) (by intro h; exact split h)

theorem faultFreeStep (x : String) (h : x = "A" ∨ x = "B" ∨ x = "C") :
    offset (if x == "A" then "B" else if x == "B" then "C" else "A") = offset x % 3 + 1 := by
 rcases h with h | h | h <;> subst x <;> rfl

theorem distributionDenominator {α : Type} {xs : List α} (h : xs ≠ []) :
    0 < xs.length := by
 cases xs with
 | nil => exact False.elim (h rfl)
 | cons _ _ => exact Nat.zero_lt_succ _
end SFT.Materials.CrystallographyLaws

#print axioms SFT.Materials.CrystallographyLaws.equalOpposition
#print axioms SFT.Materials.CrystallographyLaws.weightPermutation
#print axioms SFT.Materials.CrystallographyLaws.axisPermutation

#print axioms SFT.Materials.CrystallographyLaws.nonWrappingCount
#print axioms SFT.Materials.CrystallographyLaws.freshFibre
