import SFT.MathematicsTranslation.Comb004
import SFT.MathematicsTranslation.Binding1722
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Comb004Execution
open Comb.Entry004

def binding := binding1722
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 4 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-carriers"), ("relation","complete-occupancy-lower-bound"), ("symmetry","declared-order-or-symmetry"), ("enumeration","complete-declared-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Comb.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-carriers",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-occupancy-lower-bound",true,"The count follows from complete incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-order-or-symmetry",true,"Only the registered symmetry is quotiented."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every declared candidate appears once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Comb004Execution

namespace SFT.MathematicsTranslation.CombEnumeration

theorem threeOccupancies (n : Nat) (w : List Nat)
    (hw : w ∈ words (List.range 3) n) :
    w.count 0 + w.count 1 + w.count 2 = n := by
  induction n generalizing w with
  | zero =>
    simp [words] at hw
    subst w
    rfl
  | succ n ih =>
    rw [words] at hw
    obtain ⟨x,hx,hrow⟩ := List.mem_flatMap.mp hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hrow
    have total := ih v hv
    have small := List.mem_range.mp hx
    have cases3 : x = 0 ∨ x = 1 ∨ x = 2 := by omega
    rcases cases3 with rfl | rfl | rfl <;> simp [List.count_cons] <;> omega

theorem threeBoxBound (n k : Nat) (w : List Nat)
    (hw : w ∈ words (List.range 3) n) (capacity : 3*k < n) :
    k < w.count 0 ∨ k < w.count 1 ∨ k < w.count 2 := by
  have total := threeOccupancies n w hw
  omega

end SFT.MathematicsTranslation.CombEnumeration
