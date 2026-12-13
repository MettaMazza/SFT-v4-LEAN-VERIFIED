import Std
import SFT.Foundation.FractionReduction
namespace SFT.ReferenceSort

theorem binaryCongr {α β γ : Sort _} (f : α → β → γ) {a a' : α} {b b' : β}
    (ha : a = a') (hb : b = b') : f a b = f a' b' := by
  cases ha
  cases hb
  rfl

private abbrev MergeState (α : Type u) := (_ : List α) ×' List α
private def mergeWF {α : Type u} : WellFoundedRelation (MergeState α) :=
  invImage (fun x => PSigma.casesOn x fun xs ys => (xs,ys)) Prod.instWellFoundedRelation

private def mergeBody {α : Type u} (le : α → α → Bool) (s : MergeState α)
    (next : (t : MergeState α) → mergeWF.rel t s → List α) : List α :=
  match s with
  | ⟨xs,ys⟩ =>
    match xs,ys with
    | [],zs => zs
    | zs,[] => zs
    | x::xx,y::yy =>
      if le x y then x::next ⟨xx,y::yy⟩ (Prod.Lex.left _ _ (Nat.lt_add_of_pos_left (Nat.add_pos_left (Nat.zero_lt_succ 0) _)))
      else y::next ⟨x::xx,yy⟩ (Prod.Lex.right _ (Nat.lt_add_of_pos_left (Nat.add_pos_left (Nat.zero_lt_succ 0) _)))

noncomputable def merge (xs ys : List α) (le : α → α → Bool) :=
  mergeWF.wf.fix (C := fun _ => List α) (mergeBody le) ⟨xs,ys⟩

private theorem reverseSize (xs acc : List α) :
    (List.reverseAux xs acc).length = acc.length + xs.length := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    exact (ih (x::acc)).trans ((Nat.succ_add _ _).trans (Nat.add_succ _ _).symm)

private theorem splitSizes (original rest : List α) (k : Nat) (acc : List α)
    (h : k < rest.length) :
    (List.splitAt.go original rest k acc).1.length = acc.length+k ∧
    (List.splitAt.go original rest k acc).2.length+k = rest.length := by
  induction k generalizing rest acc with
  | zero =>
    cases rest with
    | nil => cases h
    | cons a as => exact ⟨(reverseSize acc []).trans (Nat.zero_add _), rfl⟩
  | succ k ih =>
    cases rest with
    | nil => cases h
    | cons a as =>
      obtain ⟨l,r⟩ := ih as (a::acc) (Nat.lt_of_succ_lt_succ h)
      constructor
      · exact l.trans ((Nat.succ_add _ _).trans (Nat.add_succ _ _).symm)
      · exact congrArg Nat.succ r

private theorem halfBounds : ∀ m : Nat, 0 < (m+3)/2 ∧ (m+3)/2 < m+2
  | 0 => by decide
  | 1 => by decide
  | m+2 => by
    have step := SFT.Foundation.FractionReduction.divisionRemoves (m+5) 2 (by decide)
      (Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le _)))
    change (m+5)/2 = (m+3)/2+1 at step
    change 0 < (m+5)/2 ∧ (m+5)/2 < m+4
    rw [step]
    exact ⟨Nat.zero_lt_succ _,Nat.lt_succ_of_lt (Nat.succ_lt_succ (halfBounds m).2)⟩

private theorem halfSmaller (a b : α) (xs : List α) :
    let rest := a::b::xs
    let cut := rest.splitAt ((rest.length+1)/2)
    cut.1.length < rest.length ∧ cut.2.length < rest.length := by
  obtain ⟨pos,small⟩ := halfBounds xs.length
  obtain ⟨l,r⟩ := splitSizes (a::b::xs) (a::b::xs) _ [] small
  constructor
  · exact (l.trans (Nat.zero_add _)).symm ▸ small
  · have transport {i j k : Nat} (h : i < j) (e : j = k) : i < k := e ▸ h
    exact transport (Nat.lt_add_of_pos_right pos) r

private abbrev SortState (α : Type u) := (_ : List α) ×' (α → α → Bool)
private def sortSize {α : Type u} (s : SortState α) : Nat := PSigma.casesOn s fun xs _ => xs.length
private noncomputable def sortBody {α : Type u} (s : SortState α)
    (next : (t : SortState α) → sortSize t < sortSize s → List α) : List α :=
  match s with
  | ⟨xs,cmp⟩ =>
    match xs with
    | [] => []
    | [a] => [a]
    | a::b::tail =>
      let l := a::b::tail
      let halves := l.splitAt ((l.length+1)/2)
      merge (next ⟨halves.1,cmp⟩ (halfSmaller a b tail).1)
        (next ⟨halves.2,cmp⟩ (halfSmaller a b tail).2) cmp

noncomputable def mergeSort (xs : List α) (cmp : α → α → Bool) :=
  WellFounded.Nat.fix (motive := fun _ => List α) sortSize sortBody ⟨xs,cmp⟩

theorem splitContents (original rest : List α) (k : Nat) (acc : List α) (h : k < rest.length) :
    List.splitAt.go original rest k acc = (List.reverseAux acc (rest.take k),rest.drop k) := by
  induction k generalizing rest acc with
  | zero =>
    cases rest with
    | nil => cases h
    | cons _ _ => rfl
  | succ k ih =>
    cases rest with
    | nil => cases h
    | cons a as => exact ih as (a::acc) (Nat.lt_of_succ_lt_succ h)

theorem mergeStep (xs ys : List α) (cmp : α → α → Bool) : merge xs ys cmp =
    (match xs,ys with
    | [],zs => zs
    | zs,[] => zs
    | x::xx,y::yy => if cmp x y then x::merge xx (y::yy) cmp else y::merge (x::xx) yy cmp) := by
  unfold merge
  rw [WellFounded.fix_eq]
  cases xs <;> cases ys <;> rfl

private theorem fixStep {α : Sort u} {C : α → Sort v} (measure : α → Nat)
    (step : (x : α) → ((y : α) → measure y < measure x → C y) → C x)
    (locality : ∀ x f g, (∀ y e, f y e = g y e) → step x f = step x g)
    (x : α) : WellFounded.Nat.fix measure step x =
    step x (fun y _ => WellFounded.Nat.fix measure step y) := by
  have stable (fuel other : Nat) (z : α) (h : measure z < fuel) (k : measure z < other) :
      WellFounded.Nat.fix.go measure step fuel z h = WellFounded.Nat.fix.go measure step other z k := by
    induction fuel generalizing other z with
    | zero => exact (Nat.not_lt_zero _ h).elim
    | succ fuel ih =>
      cases other with
      | zero => exact (Nat.not_lt_zero _ k).elim
      | succ other =>
        apply locality
        intro y hy
        exact ih other y _ _
  have unroll (fuel : Nat) (bound : measure x < fuel) :
      WellFounded.Nat.fix.go measure step fuel x bound =
        step x (fun y _ => WellFounded.Nat.fix measure step y) := by
    cases fuel with
    | zero => exact (Nat.not_lt_zero _ bound).elim
    | succ fuel =>
      apply locality
      intro y hy
      exact stable _ _ y _ _
  exact unroll _ _

theorem sortStep (xs : List α) (cmp : α → α → Bool) : mergeSort xs cmp =
    (match xs with
    | [] => []
    | [a] => [a]
    | a::b::tail =>
      let halves := (a::b::tail).splitAt (((a::b::tail).length+1)/2)
      merge (mergeSort halves.1 cmp) (mergeSort halves.2 cmp) cmp) := by
  unfold mergeSort
  rw [fixStep]
  case locality =>
    intro z f g agree
    cases z with
    | mk zs order =>
      cases zs with
      | nil => rfl
      | cons a zs =>
        cases zs with
        | nil => rfl
        | cons b tail =>
          exact binaryCongr (fun l r => merge l r order) (agree _ _) (agree _ _)
  cases xs with
  | nil => rfl
  | cons a xs => cases xs <;> rfl

theorem splitPair (a b : α) (xs : List α) :
    let l := a::b::xs
    let k := (l.length+1)/2
    l.splitAt k = (l.take k,l.drop k) :=
  splitContents _ _ _ [] (halfBounds xs.length).2

theorem smallerParts (a b : α) (xs : List α) :
    let l := a::b::xs
    let k := (l.length+1)/2
    (l.take k).length < l.length ∧ (l.drop k).length < l.length := by
  have h := halfSmaller a b xs
  dsimp only at h ⊢
  rw [splitPair a b xs] at h
  exact h

end SFT.ReferenceSort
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
    combine le n xs ys = SFT.ReferenceSort.merge xs ys le := by
  induction n generalizing xs ys with
  | zero =>
    cases xs with
    | nil =>
      rw [SFT.ReferenceSort.mergeStep]
      rfl
    | cons x xs =>
      have impossible : 0 < (x::xs).length + ys.length :=
        Nat.add_pos_left (Nat.zero_lt_succ _) _
      exact False.elim (Nat.not_lt_of_ge h impossible)
  | succ n ih =>
    rw [SFT.ReferenceSort.mergeStep]
    cases xs with
    | nil => rfl
    | cons x xs =>
      cases ys with
      | nil => rfl
      | cons y ys =>
        change (if le x y then x :: combine le n xs (y::ys) else y :: combine le n (x::xs) ys) =
          (if le x y then x :: SFT.ReferenceSort.merge xs (y::ys) le else y :: SFT.ReferenceSort.merge (x::xs) ys le)
        cases hc : le x y with
        | true =>
          have e : (x::xs).length + (y::ys).length = (xs.length + (y::ys).length).succ := Nat.succ_add _ _
          exact congrArg (List.cons x) (ih xs (y::ys) (Nat.le_of_succ_le_succ (e ▸ h)))
        | false =>
          exact congrArg (List.cons y) (ih (x::xs) ys (Nat.le_of_succ_le_succ h))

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
    (h : xs.length ≤ n) : divide le n xs = SFT.ReferenceSort.mergeSort xs le := by
  induction n generalizing xs with
  | zero =>
    cases xs with
    | nil => rw [SFT.ReferenceSort.sortStep]; rfl
    | cons a xs => cases h
  | succ n ih =>
    rw [SFT.ReferenceSort.sortStep]
    match xs with
    | [] => rfl
    | [a] => rfl
    | a::b::tail =>
      let l := a::b::tail
      let k := (l.length+1)/2
      have cuts := SFT.ReferenceSort.smallerParts a b tail
      change combine le _ (divide le n (l.take k)) (divide le n (l.drop k)) =
        SFT.ReferenceSort.merge (SFT.ReferenceSort.mergeSort (l.splitAt k).1 le)
          (SFT.ReferenceSort.mergeSort (l.splitAt k).2 le) le
      rw [SFT.ReferenceSort.splitPair a b tail, combine_eq le _ _ _ (Nat.le_refl _)]
      exact SFT.ReferenceSort.binaryCongr (fun x y => SFT.ReferenceSort.merge x y le)
        (ih _ (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le cuts.1 h)))
        (ih _ (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le cuts.2 h)))

def sort {α : Type} (xs : List α) (le : α → α → Bool) := divide le xs.length xs

theorem sort_eq {α : Type} (xs : List α) (le : α → α → Bool) :
    sort xs le = SFT.ReferenceSort.mergeSort xs le := divide_eq le xs.length xs (Nat.le_refl _)

private theorem appendNil {α : Type} (xs : List α) : xs ++ [] = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact congrArg (List.cons x) ih

private theorem combine_perm {α : Type} (le : α → α → Bool) (n : Nat) (xs ys : List α) :
    (combine le n xs ys).Perm (xs ++ ys) := by
  induction n generalizing xs ys with
  | zero => exact List.Perm.refl _
  | succ n ih =>
    cases xs with
    | nil => exact List.Perm.refl _
    | cons x xs =>
      cases ys with
      | nil => rw [appendNil]; exact List.Perm.refl _
      | cons y ys =>
        rw [combine]
        split
        · exact (ih xs (y::ys)).cons x
        · exact ((ih (x::xs) ys).cons y).trans List.perm_middle.symm

private theorem divide_perm {α : Type} (le : α → α → Bool) (n : Nat) (xs : List α) :
    (divide le n xs).Perm xs := by
  induction n generalizing xs with
  | zero => exact List.Perm.refl _
  | succ n ih =>
    match xs with
    | [] => exact List.Perm.refl _
    | [a] => exact List.Perm.refl _
    | a::b::tail =>
      let xs := a::b::tail
      let k := (xs.length+1)/2
      have splitPerm := (ih (xs.take k)).append (ih (xs.drop k))
      let fuel := (divide le n (xs.take k)).length + (divide le n (xs.drop k)).length
      have joined := (combine_perm le fuel _ _).trans splitPerm
      rw [List.take_append_drop] at joined
      exact joined

theorem sort_perm {α : Type} (xs : List α) (le : α → α → Bool) :
    List.Perm (sort xs le) xs := divide_perm le xs.length xs

private theorem permCount {α : Type} {xs ys : List α} (p : xs.Perm ys) (f : α → Bool) (n : Nat) :
    List.countP.go f xs n = List.countP.go f ys n := by
  induction p generalizing n with
  | nil => rfl
  | cons x _ ih =>
    unfold List.countP.go
    cases h : f x <;> apply ih
  | swap x y xs =>
    simp only [List.countP.go]
    cases hx : f x <;> cases hy : f y <;> rfl
  | trans _ _ ih₁ ih₂ => exact (ih₁ n).trans (ih₂ n)

theorem equal_sorted_counts {α : Type} [BEq α] (xs ys : List α)
    (le : α → α → Bool) (h : sort xs le = sort ys le) (a : α) :
    xs.count a = ys.count a := by
  have p := sort_perm xs le
  rw [h] at p
  exact permCount (p.symm.trans (sort_perm ys le)) (· == a) 0

end SFT.MathematicsTranslation.FiniteSort
