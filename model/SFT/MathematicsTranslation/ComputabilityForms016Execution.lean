import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ComputabilityForms016
import SFT.MathematicsTranslation.Binding2274
import SFT.MathematicsTranslation.ComputabilityExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.ComputabilityForms016Execution
open ComputabilityForms.Entry016

def binding := binding2274
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ComputabilityIndependent.witness 16 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("domain","complete-generated-domain"), ("execution","complete-trace-execution"), ("relation","generated-prefix-decision-self-reference-limit"), ("self","retained-self-description"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","depth-certificate-or-explicit-limit")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ComputabilityForms.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-domain",true,"Every declared description is generated exactly once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-trace-execution",true,"Every lawful execution and terminal or recurrent class is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"generated-prefix-decision-self-reference-limit",true,"The relation is forced by the generated description and trace support."⟩) rfl ?_
    refine Admitted.step (c := ⟨"retained-self-description",true,"Self-description and its complete application trace remain explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every registered coordinate combination occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"All dependencies trace to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"Independent execution opens after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"depth-certificate-or-explicit-limit",true,"The theorem scope or finite boundary is explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ComputabilityForms016Execution
