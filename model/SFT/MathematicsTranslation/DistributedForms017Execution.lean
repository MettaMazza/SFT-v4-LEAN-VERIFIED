import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.DistributedForms017
import SFT.MathematicsTranslation.Binding2385
import SFT.MathematicsTranslation.DistributedExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.DistributedForms017Execution
open DistributedForms.Entry017

def binding := binding2385
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : DistributedIndependent.witness 17 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("events","complete-process-bound-events"), ("communication","complete-message-synchronization-ledger"), ("relation","real-time-and-program-order-consistency-boundary"), ("correctness","complete-adversarial-trace-certificate"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-distributed-execution"), ("boundary","declared-fault-time-topology-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, DistributedForms.dimensions]
    refine Admitted.step (c := ⟨"complete-process-bound-events",true,"Every event and local successor is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-message-synchronization-ledger",true,"Every message, queue and synchronization edge is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"real-time-and-program-order-consistency-boundary",true,"The relation follows from exact generated event structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-adversarial-trace-certificate",true,"Every registered trace and adverse case is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every registered coordinate combination occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency traces to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-distributed-execution",true,"Execution opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-fault-time-topology-boundary",true,"Every participant, fault, timing and topology condition is explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.DistributedForms017Execution
