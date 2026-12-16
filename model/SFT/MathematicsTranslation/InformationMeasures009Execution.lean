import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.InformationMeasures009
import SFT.MathematicsTranslation.Binding2035
import SFT.MathematicsTranslation.InformationMeasuresExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.InformationMeasures009Execution
open InformationMeasures.Entry009

def binding := binding2035
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : InformationMeasuresIndependent.witness 9 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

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
  let cs : Coordinates := [("support","complete-canonical-support"), ("quantity","nonincreasing-retained-distinction-count"), ("ledger","complete-retained-and-closed-ledger"), ("unit","support-and-unit-custody"), ("enumeration","complete-declared-measure-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, InformationMeasures.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-support",true,"Every source form and pair is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"nonincreasing-retained-distinction-count",true,"The exact quantity follows from generated supports and records."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-retained-and-closed-ledger",true,"Every source distinction is accounted once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"support-and-unit-custody",true,"Support base, width and conversion witness remain attached."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-measure-product",true,"Every declared structural coordinate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.InformationMeasures009Execution
