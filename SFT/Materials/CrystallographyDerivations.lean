import SFT.Materials.CrystallographyLaws
namespace SFT.Materials.CrystallographyLaws

theorem equalOpposition (a b : String) (n : Nat) :
    cancel a b n n = ("structural-absence",none) := by
 unfold cancel
 rw [beq_self_eq_true]
 rfl

theorem weightPermutation {xs ys : List Path} (p : xs.Perm ys) (label : String) :
    weight xs label = weight ys label := by
 unfold weight
 apply p.foldl_eq'
 intro x _ y _ z
 by_cases hx : (x.1 == label) = true
 · by_cases hy : (y.1 == label) = true
   · simp only [if_pos hx,if_pos hy]
     exact Nat.add_right_comm z _ _
   · simp only [if_pos hx,if_neg hy]
 · simp only [if_neg hx]

theorem axisPermutation {xs ys : List Path} (p : xs.Perm ys) (a b : String) :
    cancel a b (weight xs a) (weight xs b) = cancel a b (weight ys a) (weight ys b) := by
 rw [weightPermutation p a,weightPermutation p b]

theorem nonWrappingCount {α : Type} (word : List α) (k : Nat) :
    (word.zip (word.drop k)).length = word.length - k := by
 rw [List.length_zip,List.length_drop,Nat.min_eq_right (Nat.sub_le _ _)]

theorem twinListInvolution (points : List Point) :
    (points.map swap).map swap = points := by
 induction points with
 | nil => rfl
 | cons x xs ih =>
  change swap (swap x) :: (xs.map swap).map swap = x :: xs
  rw [swapTwice,ih]

theorem freshFibre (n : Nat) :
    fibre (n+1) ∉ ((List.range n).map Nat.succ).map fibre := by
 intro h
 obtain ⟨i,hi,eq⟩ := List.mem_map.mp h
 obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hi
 have e : j.succ = n.succ := congrArg Prod.fst eq
 have lt := List.mem_range.mp hj
 exact (Nat.ne_of_lt lt) (Nat.succ.inj e)

theorem faultFreeStep (x : String) (h : x = "A" ∨ x = "B" ∨ x = "C") :
    offset (if x == "A" then "B" else if x == "B" then "C" else "A") = offset x % 3 + 1 := by
 rcases h with h | h | h <;> subst x <;> rfl

theorem distributionDenominator {α : Type} {xs : List α} (h : xs ≠ []) :
    0 < xs.length := by
 cases xs with
 | nil => exact False.elim (h rfl)
 | cons _ _ => exact Nat.zero_lt_succ _
end SFT.Materials.CrystallographyLaws
