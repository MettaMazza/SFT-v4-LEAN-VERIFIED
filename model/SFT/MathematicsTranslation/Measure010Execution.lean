import SFT.MathematicsTranslation.Measure010
import SFT.MathematicsTranslation.Binding1866
import SFT.MathematicsTranslation.MeasureExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Measure010Execution
open Measure.Entry010

def binding := binding1866
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : MeasureIndependent.witness 10 = true := by decide +kernel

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
  let cs : Coordinates := [("support","generated-finite-support"), ("measure","successor-refined-measure-enclosure"), ("orientation","held-opposed-positive-ledger"), ("enumeration","complete-declared-support-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Measure.dimensions]
    refine Admitted.step (c := ⟨"generated-finite-support",true,"Every support label is generated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"successor-refined-measure-enclosure",true,"The exact relation follows from support custody."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-positive-ledger",true,"Orientation is structural and magnitudes remain positive."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-support-census",true,"Every declared support, cover or refinement is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Measure010Execution
