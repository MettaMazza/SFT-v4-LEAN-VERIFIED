import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.SignalSamples004
import SFT.MathematicsTranslation.Binding2046
import SFT.MathematicsTranslation.SignalSamplesExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.SignalSamples004Execution
open SignalSamples.Entry004

def binding := binding2046
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : SignalSamplesIndependent.witness 4 = true := by decide +kernel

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
  let cs : Coordinates := [("support","complete-position-labelled-support"), ("amplitude","exact-part-and-held-label"), ("relation","grammar-exhaustive-reconstruction-sufficiency"), ("record","source-sample-reconstruction-ledger"), ("enumeration","complete-declared-signal-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, SignalSamples.dimensions]
    refine Admitted.step (c := ⟨"complete-position-labelled-support",true,"Every source position is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-part-and-held-label",true,"Every amplitude is an exact part with a retained label."⟩) rfl ?_
    refine Admitted.step (c := ⟨"grammar-exhaustive-reconstruction-sufficiency",true,"The relation follows from complete generated support."⟩) rfl ?_
    refine Admitted.step (c := ⟨"source-sample-reconstruction-ledger",true,"Source, sample, alias and reconstruction rows remain linked."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-signal-product",true,"Every declared candidate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its boundary are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.SignalSamples004Execution
