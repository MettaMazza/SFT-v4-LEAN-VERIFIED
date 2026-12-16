import SFT.MathematicsTranslation.ReversibleCensus
import SFT.MathematicsTranslation.QuantumHandoffForms002
import SFT.MathematicsTranslation.Binding2750
import SFT.MathematicsTranslation.QuantumHandoffExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumHandoffForms002Execution
open QuantumHandoffForms.Entry002

def binding := binding2750
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumHandoffIndependent.witness 2 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("ownership","single-registered-owner"), ("handoff","sealed-formal-result-to-Physics-measurement-interface"), ("payload","complete-formal-result-resource-and-boundary-payload"), ("downstream","explicit-owning-domain-measurement"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("status","all-status-rows-preserved"), ("extension","dated-closure-open-lawful-extension")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumHandoffForms.dimensions]
    refine Admitted.step (c := ⟨"single-registered-owner",true,"single-registered-owner retains the required exact ownership structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"sealed-formal-result-to-Physics-measurement-interface",true,"sealed-formal-result-to-Physics-measurement-interface retains the required exact handoff structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-formal-result-resource-and-boundary-payload",true,"complete-formal-result-resource-and-boundary-payload retains the required exact payload structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-owning-domain-measurement",true,"explicit-owning-domain-measurement retains the required exact downstream structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"literal-complete-product retains the required exact enumeration structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"there-is-no-nothing-lineage retains the required exact provenance structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"all-status-rows-preserved",true,"all-status-rows-preserved retains the required exact status structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-closure-open-lawful-extension",true,"dated-closure-open-lawful-extension retains the required exact extension structure."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumHandoffForms002Execution
