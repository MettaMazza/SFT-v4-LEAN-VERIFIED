import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.CompressionForms008
import SFT.MathematicsTranslation.Binding2064
import SFT.MathematicsTranslation.CompressionFormsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.CompressionForms008Execution
open CompressionForms.Entry008

def binding := binding2064
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CompressionFormsIndependent.witness 8 = true := by decide +kernel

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
  let cs : Coordinates := [("source","complete-canonical-source"), ("code","exhaustive-least-reconstructing-description"), ("loss","retained-reconstruction-and-loss-ledger"), ("resource","exact-code-units-and-parts"), ("enumeration","complete-declared-code-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, CompressionForms.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-source",true,"Every source word and position is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exhaustive-least-reconstructing-description",true,"The complete generated code relation is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"retained-reconstruction-and-loss-ledger",true,"Every reconstructed and closed distinction is recorded."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-code-units-and-parts",true,"Rates, lengths and distortions retain exact units."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-code-product",true,"Every registered code candidate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.CompressionForms008Execution
