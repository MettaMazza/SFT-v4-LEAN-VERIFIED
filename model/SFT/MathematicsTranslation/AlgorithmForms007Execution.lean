import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.AlgorithmForms007
import SFT.MathematicsTranslation.Binding2319
import SFT.MathematicsTranslation.AlgorithmExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.AlgorithmForms007Execution
open AlgorithmForms.Entry007

def binding := binding2319
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : AlgorithmIndependent.witness 7 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("input","complete-generated-input"), ("process","invariant-trace-process"), ("relation","exact-common-refinement-rational-arithmetic"), ("optimality","complete-correctness-ledger"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-algorithm-execution"), ("boundary","successor-certificate-or-explicit-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, AlgorithmForms.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-input",true,"Every declared input and relation is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"invariant-trace-process",true,"Every transition and invariant is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-common-refinement-rational-arithmetic",true,"The relation follows from exact generated organization."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-correctness-ledger",true,"Every input, witness and adverse case is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every registered coordinate combination occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency traces to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-algorithm-execution",true,"Exact executions open after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"successor-certificate-or-explicit-handoff",true,"The grammar and handoff are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.AlgorithmForms007Execution
