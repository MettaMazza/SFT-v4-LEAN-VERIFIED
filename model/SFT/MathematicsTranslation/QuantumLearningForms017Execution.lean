import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumLearningForms017
import SFT.MathematicsTranslation.Binding2709
import SFT.MathematicsTranslation.QuantumLearningExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumLearningForms017Execution
open QuantumLearningForms.Entry017

def binding := binding2709
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumLearningIndependent.witness 17 = true := by first | decide +kernel | rfl

theorem exactObservation : observed = true := by first | decide +kernel | rfl

def joinedCheck : Bool :=
  FiniteProductCensus.join (ReversibleKernel.candidateRecords spec) (survivorId spec)

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  ReversibleCensus.reversible spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("problem","registered-source-target-resource-problem"), ("learning","least-query-transcript-for-declared-learning-condition"), ("trace","complete-example-hypothesis-branch-observation-trace"), ("resource","complete-sample-query-depth-and-record-ledger"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","explicit-formal-finite-physical-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumLearningForms.dimensions]
    refine Admitted.step (c := ⟨"registered-source-target-resource-problem",true,"registered-source-target-resource-problem retains the required exact problem structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"least-query-transcript-for-declared-learning-condition",true,"least-query-transcript-for-declared-learning-condition retains the required exact learning structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-example-hypothesis-branch-observation-trace",true,"complete-example-hypothesis-branch-observation-trace retains the required exact trace structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-sample-query-depth-and-record-ledger",true,"complete-sample-query-depth-and-record-ledger retains the required exact resource structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"post-registry-exact-execution retains the required exact observation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-formal-finite-physical-handoff",true,"explicit-formal-finite-physical-handoff retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumLearningForms017Execution
