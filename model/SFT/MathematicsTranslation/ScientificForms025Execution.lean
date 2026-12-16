import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ScientificForms025
import SFT.MathematicsTranslation.Binding2470
import SFT.MathematicsTranslation.ScientificExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.ScientificForms025Execution
open ScientificForms.Entry025

def binding := binding2470
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ScientificIndependent.witness 25 = true := by first | decide +kernel | rfl

theorem exactObservation : observed = true := by first | decide +kernel | rfl

def joinedCheck : Bool :=
  FiniteProductCensus.join (FormalKernel.candidateRecords spec) (survivorId spec)

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  FiniteProductCensus.formal spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("representation","exact-rational-or-symbolic-enclosure"), ("process","complete-trace-error-ledger"), ("relation","twenty-five-obligation-no-omission-ledger"), ("validation","complete-verification-validation-ledger"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-scientific-execution"), ("boundary","declared-model-mesh-data-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ScientificForms.dimensions]
    refine Admitted.step (c := ⟨"exact-rational-or-symbolic-enclosure",true,"Every value and bound is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-trace-error-ledger",true,"Every operation and error is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"twenty-five-obligation-no-omission-ledger",true,"The relation follows from exact generated organization."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-verification-validation-ledger",true,"Code, equations and observations remain distinct."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every coordinate combination occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency traces to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-scientific-execution",true,"Execution opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-model-mesh-data-boundary",true,"Every model and transport boundary is explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ScientificForms025Execution
