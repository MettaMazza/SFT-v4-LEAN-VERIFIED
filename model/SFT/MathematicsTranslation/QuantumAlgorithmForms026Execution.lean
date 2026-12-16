import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumAlgorithmForms026
import SFT.MathematicsTranslation.Binding2582
import SFT.MathematicsTranslation.QuantumAlgorithmExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumAlgorithmForms026Execution
open QuantumAlgorithmForms.Entry026

def binding := binding2582
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumAlgorithmIndependent.witness 26 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("problem","complete-registered-input-and-promise-grammar"), ("algorithm","complete-branch-execution-single-observation-boundary"), ("execution","complete-branchwise-reversible-trace"), ("resource","same-problem-complete-resource-ledger"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","explicit-formal-physical-and-comparison-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumAlgorithmForms.dimensions]
    refine Admitted.step (c := ⟨"complete-registered-input-and-promise-grammar",true,"complete-registered-input-and-promise-grammar retains the required exact problem structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-branch-execution-single-observation-boundary",true,"complete-branch-execution-single-observation-boundary retains the required exact algorithm structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-branchwise-reversible-trace",true,"complete-branchwise-reversible-trace retains the required exact execution structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"same-problem-complete-resource-ledger",true,"same-problem-complete-resource-ledger retains the required exact resource structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"post-registry-exact-execution retains the required exact observation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-formal-physical-and-comparison-handoff",true,"explicit-formal-physical-and-comparison-handoff retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumAlgorithmForms026Execution
