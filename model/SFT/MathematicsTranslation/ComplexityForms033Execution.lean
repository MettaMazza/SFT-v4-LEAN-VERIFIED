import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ComplexityForms033
import SFT.MathematicsTranslation.Binding2312
import SFT.MathematicsTranslation.ComplexityExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.ComplexityForms033Execution
open ComplexityForms.Entry033

def binding := binding2312
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ComplexityIndependent.witness 33 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("input","canonical-complete-input"), ("resource","time-space-depth-width-record-ledger"), ("relation","thirty-three-obligation-no-omission-ledger"), ("support","complete-generated-support"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-resource-execution"), ("boundary","depth-certificate-or-explicit-transport")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ComplexityForms.dimensions]
    refine Admitted.step (c := ⟨"canonical-complete-input",true,"Every declared instance and position is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"time-space-depth-width-record-ledger",true,"Every applicable resource coordinate is retained separately."⟩) rfl ?_
    refine Admitted.step (c := ⟨"thirty-three-obligation-no-omission-ledger",true,"The relation follows from generated executions and resource traces."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-generated-support",true,"Every generated instance and branch is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every registered coordinate combination occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency traces to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-resource-execution",true,"Resource observations open only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"depth-certificate-or-explicit-transport",true,"Depth, family and conventional translation boundaries are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ComplexityForms033Execution
