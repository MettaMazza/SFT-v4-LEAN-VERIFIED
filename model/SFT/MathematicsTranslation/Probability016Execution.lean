import SFT.MathematicsTranslation.Probability016
import SFT.MathematicsTranslation.Binding1882
import SFT.MathematicsTranslation.ProbabilityExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Probability016Execution
open Probability.Entry016

def binding := binding1882
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ProbabilityIndependent.witness 16 = true := by decide +kernel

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
  let cs : Coordinates := [("ontology","generated-path-support"), ("relation","observation-map-identifiability-boundary"), ("weight","exact-positive-fraction-weight"), ("enumeration","complete-declared-branch-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Probability.dimensions]
    refine Admitted.step (c := ⟨"generated-path-support",true,"All paths are deterministically generated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"observation-map-identifiability-boundary",true,"The relation follows from complete support custody."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-positive-fraction-weight",true,"Weights are exact positive fractions and absence is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-branch-census",true,"Every declared branch is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Probability016Execution
