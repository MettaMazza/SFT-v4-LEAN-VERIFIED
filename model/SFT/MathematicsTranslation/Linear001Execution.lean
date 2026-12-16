import SFT.MathematicsTranslation.Linear001
import SFT.MathematicsTranslation.Binding1745
import SFT.MathematicsTranslation.LinearExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Linear001Execution
open Linear.Entry001

def binding := binding1745
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : LinearIndependent.witness 1 = true := by decide +kernel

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
  let cs : Coordinates := [("coordinates","ordered-generated-coordinate-carriers"), ("relation","coordinate-identity-preserving-junction"), ("orientation","held-opposed-structural-orientation"), ("enumeration","complete-declared-coordinate-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-dimensional-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Linear.dimensions]
    refine Admitted.step (c := ⟨"ordered-generated-coordinate-carriers",true,"Every coordinate is generated and retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"coordinate-identity-preserving-junction",true,"The relation follows from exact composition."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-structural-orientation",true,"Orientation is carried by labels."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-coordinate-census",true,"Every candidate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-dimensional-successor-certificate",true,"Coordinate extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Linear001Execution

namespace SFT.MathematicsTranslation.Linear

theorem pairedLength (xs ys : List Nat) :
    (List.zipWith Nat.add xs ys).length = min xs.length ys.length :=
  by
    induction xs generalizing ys with
    | nil => exact (if_pos (Nat.zero_le ys.length) : (if 0 ≤ ys.length then 0 else ys.length) = 0).symm
    | cons x xs ih =>
      cases ys with
      | nil => rfl
      | cons y ys =>
        change (List.zipWith Nat.add xs ys).length.succ = min xs.length.succ ys.length.succ
        rw [ih,Nat.min_def,Nat.min_def]
        cases Nat.le_total xs.length ys.length with
        | inl h => rw [if_pos h,if_pos (Nat.succ_le_succ h)]
        | inr h =>
          cases Nat.lt_or_eq_of_le h with
          | inl k => rw [if_neg (Nat.not_le_of_gt k),if_neg (Nat.not_le_of_gt (Nat.succ_lt_succ k))]
          | inr k => rw [k,if_pos (Nat.le_refl _),if_pos (Nat.le_refl _)]


theorem pairedCoordinate (xs ys : List Nat) (i : Nat)
    (hx : i < xs.length) (hy : i < ys.length) :
    (List.zipWith Nat.add xs ys)[i]'(by rw [pairedLength,Nat.min_def]; split <;> assumption) =
      xs[i] + ys[i] := by
  induction xs generalizing ys i with
  | nil => exact (Nat.not_lt_zero i hx).elim
  | cons x xs ih =>
    cases ys with
    | nil => exact (Nat.not_lt_zero i hy).elim
    | cons y ys =>
      cases i with
      | zero => rfl
      | succ i => exact ih ys i (Nat.lt_of_succ_lt_succ hx) (Nat.lt_of_succ_lt_succ hy)

end SFT.MathematicsTranslation.Linear
