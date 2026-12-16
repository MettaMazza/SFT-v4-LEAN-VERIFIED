import SFT.MathematicsTranslation.FormalRewriteClosure
import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.FormalComputation011
import SFT.MathematicsTranslation.Binding2247
import SFT.MathematicsTranslation.FormalComputationExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.FormalComputation011Execution
open FormalComputation.Entry011

def binding := binding2247
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : FormalComputationIndependent.witness 11 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("carrier","complete-canonical-carrier"), ("transition","source-bound-complete-transition"), ("relation","well-founded-rewrite-normalization"), ("trace","complete-step-trace"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-execution"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, FormalComputation.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-carrier",true,"Every declared configuration coordinate is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"source-bound-complete-transition",true,"Every lawful source image is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"well-founded-rewrite-normalization",true,"The relation is reconstructed from generated Fold states and traces."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-step-trace",true,"Every intermediate configuration and outcome class is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every registered coordinate combination is generated exactly once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Dependencies retain a complete chain to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-execution",true,"Exact execution opens only after target identity freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"The base, successor and ownership boundary are declared."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.FormalComputation011Execution
