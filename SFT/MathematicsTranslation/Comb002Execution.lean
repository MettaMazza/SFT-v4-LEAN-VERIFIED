import SFT.MathematicsTranslation.Comb002
import SFT.MathematicsTranslation.Binding1720
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Comb002Execution
open Comb.Entry002

def binding := binding1720
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 2 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-carriers"), ("relation","ordered-and-unordered-selection-census"), ("symmetry","declared-order-or-symmetry"), ("enumeration","complete-declared-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Comb.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-carriers",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"ordered-and-unordered-selection-census",true,"The count follows from complete incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-order-or-symmetry",true,"Only the registered symmetry is quotiented."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every declared candidate appears once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Comb002Execution

namespace SFT.MathematicsTranslation.CombEnumeration

theorem uniformBranches {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ x ∈ xs, (f x).length = k) :
    (xs.flatMap f).length = xs.length * k := by
  rw [List.length_flatMap]
  have e : xs.map (fun x => (f x).length) = xs.map (fun _ => k) :=
    List.map_congr_left h
  rw [e, List.map_const', List.sum_replicate_nat]

def orderCount : Nat → Nat
 | 0 => 1
 | n+1 => (n+1) * orderCount n

theorem permutationCount (n : Nat) (xs : List Nat) (h : xs.length = n) :
    (permutations n xs).length = orderCount n := by
  induction n generalizing xs with
  | zero => rfl
  | succ n ih =>
    rw [permutations, orderCount]
    refine Eq.trans (uniformBranches xs.zipIdx (fun (x,i) => (permutations n (xs.eraseIdx i)).map (x :: ·)) (orderCount n) ?_) ?_
    · rintro ⟨x,i⟩ member
      rw [List.length_map]
      apply ih
      rw [List.length_eraseIdx_of_lt (List.mem_zipIdx' member).1,h]
      rfl
    · simp [h]

theorem chooseSplit {α : Type} (k : Nat) (x : α) (xs : List α) :
    (choose (k+1) (x::xs)).length =
      (choose k xs).length + (choose (k+1) xs).length := by
  rw [choose, List.length_append, List.length_map]
end SFT.MathematicsTranslation.CombEnumeration
