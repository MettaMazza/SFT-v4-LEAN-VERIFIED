import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.SecurityForms003
import SFT.MathematicsTranslation.Binding2397
import SFT.MathematicsTranslation.SecurityExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.SecurityForms003Execution
open SecurityForms.Entry003

def binding := binding2397
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : SecurityIndependent.witness 3 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("adversary","complete-adversary-view"), ("resources","exact-resource-success-ledger"), ("relation","resource-indexed-view-indistinguishability"), ("falsification","complete-adversarial-control-support"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-security-execution"), ("boundary","declared-scheme-adversary-handoff-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, SecurityForms.dimensions]
    refine Admitted.step (c := ⟨"complete-adversary-view",true,"Every capability and observation is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-resource-success-ledger",true,"Every query, step and success event is declared."⟩) rfl ?_
    refine Admitted.step (c := ⟨"resource-indexed-view-indistinguishability",true,"The relation follows from complete generated views."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-adversarial-control-support",true,"Every registered attack and adverse view is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every registered coordinate combination occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency traces to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-security-execution",true,"Execution opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-scheme-adversary-handoff-boundary",true,"Every transport and leakage boundary is explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.SecurityForms003Execution
