import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.ReversibleQuantumForms011
import SFT.MathematicsTranslation.Binding2499
import SFT.MathematicsTranslation.ReversibleExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.ReversibleQuantumForms011Execution
open ReversibleQuantumForms.Entry011

def binding := binding2499
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ReversibleIndependent.witness 11 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("carrier","complete-canonical-configuration"), ("transition","source-complete-one-to-one-transition"), ("relation","logical-record-to-physical-erasure-boundary"), ("trace","complete-forward-and-inverse-trace"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","explicit-logical-physical-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ReversibleQuantumForms.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-configuration",true,"complete-canonical-configuration retains the required exact carrier structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"source-complete-one-to-one-transition",true,"source-complete-one-to-one-transition retains the required exact transition structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"logical-record-to-physical-erasure-boundary",true,"logical-record-to-physical-erasure-boundary retains the required exact relation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-forward-and-inverse-trace",true,"complete-forward-and-inverse-trace retains the required exact trace structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"post-registry-exact-execution retains the required exact observation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-logical-physical-handoff",true,"explicit-logical-physical-handoff retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ReversibleQuantumForms011Execution
