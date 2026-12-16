import SFT.MathematicsTranslation.Analysis003
import SFT.MathematicsTranslation.Binding1831
import SFT.MathematicsTranslation.AnalysisExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Analysis003Execution
open Analysis.Entry003

def binding := binding1831
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : AnalysisIndependent.witness 3 = true := by decide +kernel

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
  let cs : Coordinates := [("support","complete-generated-support"), ("relation","nested-carrier-intersection-certificate"), ("phase","held-opposed-phase-structure"), ("enumeration","complete-declared-truncation-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-support-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Analysis.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-support",true,"Every carrier is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"nested-carrier-intersection-certificate",true,"The relation follows from exact support."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-phase-structure",true,"Phase is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-truncation-census",true,"Every truncation is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-support-successor-certificate",true,"Support extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Analysis003Execution
