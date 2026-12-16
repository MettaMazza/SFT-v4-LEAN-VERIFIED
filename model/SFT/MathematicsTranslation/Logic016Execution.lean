import SFT.MathematicsTranslation.Logic016
import SFT.MathematicsTranslation.Binding1926
import SFT.MathematicsTranslation.LogicExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Logic016Execution
open Logic.Entry016

def binding := binding1926
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : LogicIndependent.witness 16 = true := by decide +kernel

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
  let cs : Coordinates := [("syntax","generated-exact-syntax"), ("consequence","finite-consistency-unrestricted-self-limit"), ("orientation","held-opposed-truth-label"), ("enumeration","complete-declared-proof-model-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Logic.dimensions]
    refine Admitted.step (c := ⟨"generated-exact-syntax",true,"Every expression is generated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-consistency-unrestricted-self-limit",true,"The consequence follows from complete valuation and proof custody."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-truth-label",true,"Truth orientation is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-proof-model-census",true,"Every declared proof and model is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Logic016Execution
