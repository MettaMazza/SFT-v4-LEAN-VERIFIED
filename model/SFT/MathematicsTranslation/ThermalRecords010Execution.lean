import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ThermalRecords010
import SFT.MathematicsTranslation.Binding2190
import SFT.MathematicsTranslation.ThermalRecordsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.ThermalRecords010Execution
open ThermalRecords.Entry010

def binding := binding2190
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ThermalRecordsIndependent.witness 10 = true := by first | decide +kernel | rfl

theorem exactObservation : observed = true := by first | decide +kernel | rfl

def joinedCheck : Bool :=
  FiniteProductCensus.join (InformationKernel.candidateRecords spec) (survivorId spec)

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  FiniteProductCensus.info spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("record","complete-logical-record-support"), ("transition","ten-information-thermodynamics-obligation-ledger"), ("predecessor","held-predecessor-custody"), ("physical-boundary","typed-physical-translation-boundary"), ("enumeration","complete-declared-record-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ThermalRecords.dimensions]
    refine Admitted.step (c := ⟨"complete-logical-record-support",true,"Every logical record form is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"ten-information-thermodynamics-obligation-ledger",true,"The complete transition relation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-predecessor-custody",true,"Every required reverse label is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"typed-physical-translation-boundary",true,"Information and physical ledgers remain distinct."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-record-product",true,"Every record, transition and reset row is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ThermalRecords010Execution
