import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.NoiseForms010
import SFT.MathematicsTranslation.Binding2098
import SFT.MathematicsTranslation.NoiseFormsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.NoiseForms010Execution
open NoiseForms.Entry010

def binding := binding2098
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : NoiseFormsIndependent.witness 10 = true := by decide +kernel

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
  let cs : Coordinates := [("source","complete-canonical-source-support"), ("action","complete-resource-bounded-adversary-masks"), ("trace","complete-position-action-trace"), ("inference","complete-predecessor-class"), ("enumeration","complete-declared-mask-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, NoiseForms.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-source-support",true,"Every source word is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-resource-bounded-adversary-masks",true,"Every action mask and image is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-position-action-trace",true,"Every changed position retains old/new labels."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-predecessor-class",true,"Every consistent predecessor remains open."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-mask-product",true,"Every registered mask is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.NoiseForms010Execution
