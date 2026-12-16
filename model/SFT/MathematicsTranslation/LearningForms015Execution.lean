import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.LearningForms015
import SFT.MathematicsTranslation.Binding2434
import SFT.MathematicsTranslation.LearningExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.LearningForms015Execution
open LearningForms.Entry015

def binding := binding2434
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : LearningIndependent.witness 15 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("data","complete-example-target-ledger"), ("learner","complete-hypothesis-update-process"), ("relation","exact-branch-weight-posterior-correspondence"), ("evaluation","complete-held-out-adverse-ledger"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-learning-execution"), ("boundary","declared-support-shift-application-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, LearningForms.dimensions]
    refine Admitted.step (c := ⟨"complete-example-target-ledger",true,"Every example, feature and target is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-hypothesis-update-process",true,"Every hypothesis and update is generated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-branch-weight-posterior-correspondence",true,"The relation follows from exact generated supports."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-held-out-adverse-ledger",true,"Every favorable and adverse evaluation row is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every registered coordinate combination occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency traces to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-learning-execution",true,"Execution opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-support-shift-application-boundary",true,"Every transport and application boundary is explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.LearningForms015Execution
