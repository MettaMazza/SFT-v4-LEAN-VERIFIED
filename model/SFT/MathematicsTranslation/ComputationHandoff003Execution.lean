import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ComputationHandoff003
import SFT.MathematicsTranslation.Binding2485
import SFT.MathematicsTranslation.HandoffOwnersExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.ComputationHandoff003Execution
open ComputationHandoff.Entry003

def binding := binding2485
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : HandoffOwnersIndependent.witness 3 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("ownership","one-declared-owner"), ("interface","complete-input-output-interface"), ("relation","formal-prediction-observation-comparison-chain"), ("custody","immutable-prior-evidence-custody"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("extension","dated-complete-open-extension"), ("boundary","explicit-domain-quantum-engineering-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ComputationHandoff.dimensions]
    refine Admitted.step (c := ⟨"one-declared-owner",true,"Every obligation has one owner."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-input-output-interface",true,"Every transferred record is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"formal-prediction-observation-comparison-chain",true,"Dependency and evidence type force the handoff."⟩) rfl ?_
    refine Admitted.step (c := ⟨"immutable-prior-evidence-custody",true,"Every prior identity remains."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every coordinate occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-open-extension",true,"Extensions add without rewriting."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-domain-quantum-engineering-boundary",true,"Every scope boundary is named."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ComputationHandoff003Execution
