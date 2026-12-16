import SFT.MathematicsTranslation.Dynamics006
import SFT.MathematicsTranslation.Binding1904
import SFT.MathematicsTranslation.DynamicsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Dynamics006Execution
open Dynamics.Entry006

def binding := binding1904
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : DynamicsIndependent.witness 6 = true := by decide +kernel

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
  let cs : Coordinates := [("state","generated-exact-state-support"), ("transition","finite-invariant-count-change"), ("orientation","held-opposed-transition-label"), ("enumeration","complete-declared-orbit-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Dynamics.dimensions]
    refine Admitted.step (c := ⟨"generated-exact-state-support",true,"Every state is generated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-invariant-count-change",true,"The orbit relation follows from exact transitions."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-transition-label",true,"Direction is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-orbit-census",true,"Every declared state and transition is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Dynamics006Execution
