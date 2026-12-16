import SFT.MathematicsTranslation.ArithmeticIndependent
import SFT.MathematicsTranslation.Arithmetic016
import SFT.MathematicsTranslation.Binding1706
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Arithmetic016Execution
open Arithmetic.Entry016

def binding := binding1706
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ArithmeticIndependent.witness 16 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-positive-finite-carrier"), ("relation","complete-partition-composition-census"), ("identity","canonical-held-identity"), ("enumeration","complete-declared-census"), ("proof","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Arithmetic.dimensions]
    refine Admitted.step (c := ⟨"generated-positive-finite-carrier",true,"The carrier is a complete positive finite Fold trace."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-partition-composition-census",true,"The relation is reconstructed from complete generated incidences."⟩) rfl ?_
    refine Admitted.step (c := ⟨"canonical-held-identity",true,"Canonical form and every held orientation are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every candidate in the declared positive-finite grammar is enumerated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The dependency trace reaches the premise-free root and forces forward."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observations open only after the value-free registry."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"Base and successor preserve the law at every supplied finite depth."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"The dated family is complete and open only to lawful versioned extension."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Arithmetic016Execution

namespace SFT.MathematicsTranslation.Arithmetic
private theorem countAgreement (count : Nat → Nat → Nat → Nat)
    (zero : ∀ n m, count 0 n m = if n = 0 then 1 else 0)
    (step : ∀ k n m, count (k+1) n m = if n = 0 then 1 else
      ((interval m n).map fun x => if 0 < x then count k (n-x) x else 0).sum)
    (k n m : Nat) (bound : n ≤ k) : (partitions n m).length = count k n m := by
  induction k generalizing n m with
  | zero => cases Nat.eq_zero_of_le_zero bound; rw [partitions_eq,zero]; rfl
  | succ k ih =>
    rw [partitions_eq,step]
    by_cases hz : n = 0
    · rw [ite_eq_left hz,ite_eq_left hz]; rfl
    rw [ite_eq_right hz,ite_eq_right hz]
    have app {α : Type} (xs ys : List α) : (xs ++ ys).length = xs.length + ys.length := by
      induction xs with
      | nil => exact (Nat.zero_add _).symm
      | cons x xs h => rw [List.cons_append,List.length_cons,List.length_cons,Nat.succ_add,h]
    have mapLen {α β : Type} (f : α → β) (xs : List α) : (xs.map f).length = xs.length := by
      induction xs with
      | nil => rfl
      | cons x xs h => exact congrArg Nat.succ h
    generalize interval m n = xs
    induction xs with
    | nil => rfl
    | cons x xs recStep =>
      unfold List.flatMap at recStep
      rw [List.flatMap,List.map_cons,List.flatten_cons,app,List.map_cons,List.sum_cons,recStep]
      by_cases hx : 0 < x
      · rw [ite_eq_left hx,ite_eq_left hx,mapLen,ih _ _ (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Nat.sub_lt (Nat.pos_of_ne_zero hz) hx) bound))]
      · rw [ite_eq_right hx,ite_eq_right hx]; rfl

theorem partitionCountAgreement (n least : Nat) :
    (partitions n least).length = ArithmeticIndependent.partitions n least := by
  unfold ArithmeticIndependent.partitions
  apply countAgreement
  · intros; rfl
  · intros; rfl
  · exact Nat.le_refl _
end SFT.MathematicsTranslation.Arithmetic
