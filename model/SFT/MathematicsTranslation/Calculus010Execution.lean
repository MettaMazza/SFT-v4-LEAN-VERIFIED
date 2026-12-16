import SFT.MathematicsTranslation.Calculus010
import SFT.MathematicsTranslation.Binding1826
import SFT.MathematicsTranslation.CalculusExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Calculus010Execution
open Calculus.Entry010

def binding := binding1826
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CalculusIndependent.witness 10 = true := by decide +kernel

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
  let cs : Coordinates := [("values","complete-generated-values"), ("change","internal-cancellation-boundary-flux"), ("orientation","held-opposed-change-label"), ("enumeration","complete-declared-refinement-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-refinement-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Calculus.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-values",true,"Every value is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"internal-cancellation-boundary-flux",true,"The law follows from exact differences."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-change-label",true,"Direction is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-refinement-census",true,"Every refinement is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-refinement-successor-certificate",true,"Refinement is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Calculus010Execution
