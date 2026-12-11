import Std

namespace SFT.MathematicsTranslation.FiniteSort

-- Structural recursion exposes each comparison to kernel reduction on concrete inputs.
def combine {α : Type} (le : α → α → Bool) : Nat → List α → List α → List α
 | 0,xs,ys => xs ++ ys
 | _+1,[],ys => ys
 | _+1,xs,[] => xs
 | n+1,x::xs,y::ys =>
   if le x y then x :: combine le n xs (y::ys)
   else y :: combine le n (x::xs) ys

theorem combine_eq {α : Type} (le : α → α → Bool) (n : Nat) (xs ys : List α)
    (h : xs.length + ys.length ≤ n) :
    combine le n xs ys = List.merge xs ys le := by
  induction n generalizing xs ys with
  | zero =>
    cases xs <;> cases ys <;> simp_all [combine, List.merge]
  | succ n ih =>
    cases xs with
    | nil => simp [combine]
    | cons x xs =>
      cases ys with
      | nil => simp [combine]
      | cons y ys =>
        simp only [List.length_cons] at h
        rw [combine, List.merge]
        split
        · rw [ih xs (y::ys) (by simp only [List.length_cons]; omega)]
        · rw [ih (x::xs) ys (by simp only [List.length_cons]; omega)]

def divide {α : Type} (le : α → α → Bool) : Nat → List α → List α
 | 0,xs => xs
 | _+1,[] => []
 | _+1,[a] => [a]
 | n+1,a::b::tail =>
   let xs := a::b::tail
   let k := (xs.length+1)/2
   let left := divide le n (xs.take k)
   let right := divide le n (xs.drop k)
   combine le (left.length+right.length) left right

theorem divide_eq {α : Type} (le : α → α → Bool) (n : Nat) (xs : List α)
    (h : xs.length ≤ n) : divide le n xs = xs.mergeSort le := by
  induction n generalizing xs with
  | zero =>
    cases xs <;> simp_all [divide]
  | succ n ih =>
    match xs with
    | [] => simp [divide]
    | [a] => simp [divide]
    | a::b::tail =>
      rw [divide, List.mergeSort]
      simp only [List.MergeSort.Internal.splitInTwo_fst, List.MergeSort.Internal.splitInTwo_snd]
      rw [combine_eq le _ _ _ (by exact Nat.le_refl _)]
      congr 1
      · apply ih
        simp only [List.length_take, List.length_cons] at *
        omega
      · apply ih
        simp only [List.length_drop, List.length_cons] at *
        omega

def sort {α : Type} (xs : List α) (le : α → α → Bool) := divide le xs.length xs

theorem sort_eq {α : Type} (xs : List α) (le : α → α → Bool) :
    sort xs le = xs.mergeSort le := divide_eq le xs.length xs (Nat.le_refl _)

theorem sort_perm {α : Type} (xs : List α) (le : α → α → Bool) :
    List.Perm (sort xs le) xs := by
  rw [sort_eq]
  exact List.mergeSort_perm xs le

theorem equal_sorted_counts {α : Type} [BEq α] (xs ys : List α)
    (le : α → α → Bool) (h : sort xs le = sort ys le) (a : α) :
    xs.count a = ys.count a := by
  have p := sort_perm xs le
  rw [h] at p
  exact (p.symm.trans (sort_perm ys le)).count_eq a

end SFT.MathematicsTranslation.FiniteSort
