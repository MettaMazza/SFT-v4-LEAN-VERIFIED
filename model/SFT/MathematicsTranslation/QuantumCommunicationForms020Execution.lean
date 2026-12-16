import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumCommunicationForms020
import SFT.MathematicsTranslation.Binding2632
import SFT.MathematicsTranslation.QuantumCommunicationExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumCommunicationForms020Execution
open QuantumCommunicationForms.Entry020

def binding := binding2632
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumCommunicationIndependent.witness 20 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("channel","complete-source-image-environment-relation"), ("communication","authorized-subset-reconstruction-forbidden-subset-closure"), ("transcript","complete-causal-message-and-record-transcript"), ("resource","complete-link-round-support-and-adversary-ledger"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("boundary","explicit-formal-security-and-physical-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumCommunicationForms.dimensions]
    refine Admitted.step (c := ⟨"complete-source-image-environment-relation",true,"complete-source-image-environment-relation retains the required exact channel structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"authorized-subset-reconstruction-forbidden-subset-closure",true,"authorized-subset-reconstruction-forbidden-subset-closure retains the required exact communication structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-causal-message-and-record-transcript",true,"complete-causal-message-and-record-transcript retains the required exact transcript structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-link-round-support-and-adversary-ledger",true,"complete-link-round-support-and-adversary-ledger retains the required exact resource structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"post-registry-exact-execution retains the required exact observation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-formal-security-and-physical-handoff",true,"explicit-formal-security-and-physical-handoff retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumCommunicationForms020Execution
