import SFT.MathematicsTranslation.Topology003
import SFT.MathematicsTranslation.Binding1805
import SFT.MathematicsTranslation.TopologyExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Topology003Execution
open Topology.Entry003

def binding := binding1805
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem exactObservation : observed = true := by
  change (([1,2,3] : List Nat).mergeSort _ == [1,2,3]) = true
  rw [List.mergeSort_of_pairwise (by decide +kernel)]
  rfl

theorem independentObservation : TopologyIndependent.witness 3 = true := exactObservation

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by
  simp only [joinedCheck, spec, exactObservation]
  decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("support","complete-generated-support"), ("relation","finite-cover-subcover-custody"), ("absence","structural-absence-boundary"), ("enumeration","complete-declared-topology-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-complex-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Topology.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-support",true,"Every carrier is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-cover-subcover-custody",true,"The relation follows from exact observation."⟩) rfl ?_
    refine Admitted.step (c := ⟨"structural-absence-boundary",true,"Absence is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-topology-census",true,"Every family is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-complex-successor-certificate",true,"Cell extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Topology003Execution
