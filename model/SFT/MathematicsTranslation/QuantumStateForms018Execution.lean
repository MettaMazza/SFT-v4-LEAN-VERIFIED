import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumStateForms018
import SFT.MathematicsTranslation.Binding2524
import SFT.MathematicsTranslation.QuantumStateExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumStateForms018Execution
open QuantumStateForms.Entry018

def binding := binding2524
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumStateIndependent.witness 18 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("support","complete-canonical-word-support"), ("composition","joint-observation-repartitions-outer-support"), ("phase","held-relative-phase-ledger"), ("record","complete-source-and-observation-record"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","explicit-formal-physical-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumStateForms.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-word-support",true,"complete-canonical-word-support retains the required exact support structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"joint-observation-repartitions-outer-support",true,"joint-observation-repartitions-outer-support retains the required exact composition structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-relative-phase-ledger",true,"held-relative-phase-ledger retains the required exact phase structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-source-and-observation-record",true,"complete-source-and-observation-record retains the required exact record structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"post-registry-exact-execution retains the required exact observation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-formal-physical-handoff",true,"explicit-formal-physical-handoff retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumStateForms018Execution
