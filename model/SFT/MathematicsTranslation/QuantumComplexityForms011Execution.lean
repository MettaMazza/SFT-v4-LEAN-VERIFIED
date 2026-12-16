import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumComplexityForms011
import SFT.MathematicsTranslation.Binding2597
import SFT.MathematicsTranslation.QuantumComplexityExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumComplexityForms011Execution
open QuantumComplexityForms.Entry011

def binding := binding2597
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumComplexityIndependent.witness 11 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("input","canonical-input-and-promise-size"), ("complexity","existential-accepting-branch-on-deterministic-support"), ("resource","complete-time-space-query-depth-record-vector"), ("comparison","same-problem-same-observation-comparison"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","explicit-finite-asymptotic-and-physical-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumComplexityForms.dimensions]
    refine Admitted.step (c := ⟨"canonical-input-and-promise-size",true,"canonical-input-and-promise-size retains the required exact input structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"existential-accepting-branch-on-deterministic-support",true,"existential-accepting-branch-on-deterministic-support retains the required exact complexity structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-time-space-query-depth-record-vector",true,"complete-time-space-query-depth-record-vector retains the required exact resource structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"same-problem-same-observation-comparison",true,"same-problem-same-observation-comparison retains the required exact comparison structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"post-registry-exact-execution retains the required exact observation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-finite-asymptotic-and-physical-handoff",true,"explicit-finite-asymptotic-and-physical-handoff retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumComplexityForms011Execution
