import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumValidationForms011
import SFT.MathematicsTranslation.Binding2747
import SFT.MathematicsTranslation.QuantumValidationExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumValidationForms011Execution
open QuantumValidationForms.Entry011

def binding := binding2747
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumValidationIndependent.witness 11 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("coverage","complete-frozen-family-coverage"), ("validation","complete-adverse-absent-unresolved-ownership-ledger"), ("receipt","current-reproduced-engine-receipt"), ("evidence","complete-control-observation-independent-certificate"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("adverse","all-status-and-ownership-rows-preserved"), ("boundary","dated-lock-explicit-handoffs-open-extension")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumValidationForms.dimensions]
    refine Admitted.step (c := ⟨"complete-frozen-family-coverage",true,"complete-frozen-family-coverage retains the required exact coverage structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-adverse-absent-unresolved-ownership-ledger",true,"complete-adverse-absent-unresolved-ownership-ledger retains the required exact validation structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"current-reproduced-engine-receipt",true,"current-reproduced-engine-receipt retains the required exact receipt structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-control-observation-independent-certificate",true,"complete-control-observation-independent-certificate retains the required exact evidence structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"all-status-and-ownership-rows-preserved",true,"all-status-and-ownership-rows-preserved retains the required exact adverse structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-lock-explicit-handoffs-open-extension",true,"dated-lock-explicit-handoffs-open-extension retains the required exact boundary structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumValidationForms011Execution
