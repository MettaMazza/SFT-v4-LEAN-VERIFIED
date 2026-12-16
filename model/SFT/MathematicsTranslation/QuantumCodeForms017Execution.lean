import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumCodeForms017
import SFT.MathematicsTranslation.Binding2653
import SFT.MathematicsTranslation.QuantumCodeExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumCodeForms017Execution
open QuantumCodeForms.Entry017

def binding := binding2653
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumCodeIndependent.witness 17 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("code","complete-logical-physical-code-support"), ("correction","commuting-code-constraint-syndrome-correspondence"), ("fault","complete-registered-fault-family"), ("record","complete-syndrome-environment-and-recovery-record"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","explicit-formal-physical-threshold-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumCodeForms.dimensions]
    refine Admitted.step (c := ⟨"complete-logical-physical-code-support",true,"complete-logical-physical-code-support retains the required exact code structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"commuting-code-constraint-syndrome-correspondence",true,"commuting-code-constraint-syndrome-correspondence retains the required exact correction structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-registered-fault-family",true,"complete-registered-fault-family retains the required exact fault structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-syndrome-environment-and-recovery-record",true,"complete-syndrome-environment-and-recovery-record retains the required exact record structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"post-registry-exact-execution retains the required exact observation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-formal-physical-threshold-handoff",true,"explicit-formal-physical-threshold-handoff retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumCodeForms017Execution
