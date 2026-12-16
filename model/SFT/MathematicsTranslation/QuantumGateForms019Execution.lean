import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumGateForms019
import SFT.MathematicsTranslation.Binding2553
import SFT.MathematicsTranslation.QuantumGateExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumGateForms019Execution
open QuantumGateForms.Entry019

def binding := binding2553
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumGateIndependent.witness 19 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("support","complete-canonical-gate-support"), ("transformation","joint-preparation-observation-correction-correspondence"), ("semantics","complete-branchwise-phase-and-record-map"), ("inverse","exact-inverse-and-uncomputation-trace"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","explicit-formal-physical-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumGateForms.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-gate-support",true,"complete-canonical-gate-support retains the required exact support structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"joint-preparation-observation-correction-correspondence",true,"joint-preparation-observation-correction-correspondence retains the required exact transformation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-branchwise-phase-and-record-map",true,"complete-branchwise-phase-and-record-map retains the required exact semantics structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-inverse-and-uncomputation-trace",true,"exact-inverse-and-uncomputation-trace retains the required exact inverse structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"post-registry-exact-execution retains the required exact observation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-formal-physical-handoff",true,"explicit-formal-physical-handoff retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumGateForms019Execution
