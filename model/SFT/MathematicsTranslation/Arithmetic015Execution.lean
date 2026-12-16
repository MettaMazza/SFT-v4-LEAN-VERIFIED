import SFT.Foundation.FractionReduction
import SFT.MathematicsTranslation.Arithmetic015
import SFT.MathematicsTranslation.Binding1705
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Arithmetic015Execution
open Arithmetic.Entry015

def binding := binding1705
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ArithmeticIndependent.witness 15 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carrier","generated-positive-finite-carrier"), ("relation","coefficient-support-composition"), ("identity","canonical-held-identity"), ("enumeration","complete-declared-census"), ("proof","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Arithmetic.dimensions]
    refine Admitted.step (c := ⟨"generated-positive-finite-carrier",true,"The carrier is a complete positive finite Fold trace."⟩) rfl ?_
    refine Admitted.step (c := ⟨"coefficient-support-composition",true,"The relation is reconstructed from complete generated incidences."⟩) rfl ?_
    refine Admitted.step (c := ⟨"canonical-held-identity",true,"Canonical form and every held orientation are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every candidate in the declared positive-finite grammar is enumerated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The dependency trace reaches the premise-free root and forces forward."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observations open only after the value-free registry."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"Base and successor preserve the law at every supplied finite depth."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"The dated family is complete and open only to lawful versioned extension."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Arithmetic015Execution

namespace SFT.MathematicsTranslation.Arithmetic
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

private theorem filterAppend {α : Type} (p : α → Bool) (xs ys : List α) :
    (xs ++ ys).filter p = xs.filter p ++ ys.filter p := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    rw [List.cons_append,List.filter.eq_2,List.filter.eq_2,ih]
    cases p a <;> rfl
private theorem filterPairs (a n : Nat) (xs : List Nat) :
    (xs.map (fun b => (a,b))).filter (fun p => p.1+p.2 == n) =
    (xs.filter (fun b => a+b == n)).map (fun b => (a,b)) := by
  induction xs with
  | nil => rfl
  | cons b bs ih =>
    rw [List.map_cons,List.filter.eq_2,List.filter.eq_2,ih]
    cases (a+b == n) <;> rfl

private theorem rangeStep (m : Nat) : List.range (m+1) = List.range m ++ [m] := by
  have aux (k : Nat) (acc : List Nat) :
      List.range.loop k (acc ++ [m]) = List.range.loop k acc ++ [m] := by
    induction k generalizing acc with
    | zero => rfl
    | succ k ih => exact ih (k::acc)
  exact aux m []

theorem uniqueComplement (a n m : Nat) (ha : a ≤ n) (hm : n-a < m) :
    (List.range m).filter (fun b => a+b == n) = [n-a] := by
  have sum : a+(n-a) = n := (Nat.add_comm _ _).trans (SFT.Foundation.FractionReduction.subtractAdd n a ha)
  let f := fun b => a+b == n
  have no (i : Nat) (ne : a+i ≠ n) : f i ≠ true := fun h => ne (Nat.eq_of_beq_eq_true h)
  induction m with
  | zero => exact False.elim (Nat.not_lt_zero _ hm)
  | succ m ih =>
    rw [rangeStep,filterAppend]
    cases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with
    | inl lt =>
      have ne : a+m ≠ n := Nat.ne_of_gt (sum ▸ Nat.add_lt_add_left lt a)
      rw [ih lt,List.filter_cons_of_neg (no m ne)]; rfl
    | inr e =>
      have empty (xs : List Nat) (bound : ∀ i ∈ xs, i < m) : xs.filter f = [] := by
        induction xs with
        | nil => rfl
        | cons x xs recStep =>
          have lt := Nat.add_lt_add_left (bound x (.head _)) a
          rw [← e,sum] at lt
          rw [List.filter_cons_of_neg (no x (Nat.ne_of_lt lt))]
          exact recStep (fun i h => bound i (.tail _ h))
      have r (k : Nat) : (k == k) = true := by induction k with | zero => rfl | succ _ ih => exact ih
      have h : f m = true := by unfold f; rw [← e,sum]; exact r n
      rw [empty (List.range m) (fun i hi => ((rangeMembers m i []).mp hi).elim id (fun e => nomatch e)),
          List.filter_cons_of_pos h,e]
      rfl
theorem diagonalRows (n : Nat) (xs : List Nat) (bound : ∀ a ∈ xs, a ≤ n) :
    (xs.flatMap (fun a => (List.range (n+1)).map (fun b => (a,b)))).filter
      (fun p => p.1+p.2 == n) = xs.map (fun a => (a,n-a)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := bound a (.head _)
    have rest := ih (fun b hb => bound b (.tail _ hb))
    unfold List.flatMap at rest
    rw [List.flatMap,List.map_cons,List.flatten_cons,filterAppend,rest,filterPairs,
        uniqueComplement a n (n+1) ha (Nat.lt_succ_of_le (Nat.sub_le n a))]
    rfl

theorem diagonalCount (n : Nat) :
    ((pairs (n+1) (n+1)).filter (fun p => p.1+p.2 == n)).length = n+1 := by
  unfold pairs
  rw [diagonalRows n (List.range (n+1)) (fun i h => Nat.le_of_lt_succ (((rangeMembers (n+1) i []).mp h).elim id (fun e => nomatch e)))]
  have len (xs : List Nat) : (xs.map (fun a => (a,n-a))).length = xs.length := by
    induction xs with
    | nil => rfl
    | cons _ _ ih => exact congrArg Nat.succ ih
  have size (k : Nat) : (List.range k).length = k := by
    have aux (m : Nat) (acc : List Nat) : (List.range.loop m acc).length = acc.length + m := by
      induction m generalizing acc with
      | zero => rfl
      | succ m ih => exact (ih (m::acc)).trans (Nat.succ_add _ _)
    exact (aux _ []).trans (Nat.zero_add _)
  rw [len,size]
end SFT.MathematicsTranslation.Arithmetic
