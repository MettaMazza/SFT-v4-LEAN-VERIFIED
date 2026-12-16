import SFT.MathematicsTranslation.Comb002Execution
import SFT.MathematicsTranslation.Comb005
import SFT.MathematicsTranslation.Binding1723
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Comb005Execution
open Comb.Entry005

def binding := binding1723
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 5 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-carriers"), ("relation","compositional-count-recurrence"), ("symmetry","declared-order-or-symmetry"), ("enumeration","complete-declared-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Comb.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-carriers",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"compositional-count-recurrence",true,"The count follows from complete incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-order-or-symmetry",true,"Only the registered symmetry is quotiented."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every declared candidate appears once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Comb005Execution

namespace SFT.MathematicsTranslation.CombEnumeration

private theorem rangeStep (m : Nat) : List.range (m+1) = List.range m ++ [m] := by
  have aux (k : Nat) (acc : List Nat) :
      List.range.loop k (acc ++ [m]) = List.range.loop k acc ++ [m] := by
    induction k generalizing acc with
    | zero => rfl
    | succ k ih => exact ih (k::acc)
  exact aux m []

private theorem sizeMap {α β : Type} (xs : List α) (f : α → β) : (xs.map f).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact congrArg Nat.succ ih
private theorem foldLast {α : Type} (xs : List Nat) (a : Nat) (step : α → Nat → α) (v : α) :
    (xs ++ [a]).foldl step v = step (xs.foldl step v) a := by
  induction xs generalizing v with
  | nil => rfl
  | cons x xs ih => exact ih _
theorem prefixWordCount (alphabet : List Nat) (n : Nat) :
    (words alphabet n).length = alphabet.length ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [words, Nat.pow_succ']
    apply uniformBranches
    intro x _
    rw [sizeMap, ih]

theorem suffixWordCount (alphabet : List Nat) (n : Nat) :
    (CombIndependent.words alphabet n).length = alphabet.length ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold CombIndependent.words at *
    rw [rangeStep, foldLast, Nat.pow_succ, ← ih]
    apply uniformBranches
    intro x _
    exact sizeMap _ _

end SFT.MathematicsTranslation.CombEnumeration
