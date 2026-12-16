import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.SemanticRecords009
import SFT.MathematicsTranslation.Binding2215
import SFT.MathematicsTranslation.SemanticRecordsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.SemanticRecords009Execution
open SemanticRecords.Entry009

def binding := binding2215
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : SemanticRecordsIndependent.witness 9 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("support","complete-symbol-record-support"), ("relation","reference-preserving-translation-relation"), ("context","context-coordinate-retained"), ("ownership","single-owner-explicit-handoff"), ("enumeration","complete-declared-semantic-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-handoff")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, SemanticRecords.dimensions]
    refine Admitted.step (c := ⟨"complete-symbol-record-support",true,"Every declared symbol and record is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"reference-preserving-translation-relation",true,"The complete generated relation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"context-coordinate-retained",true,"Every registered context remains explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"single-owner-explicit-handoff",true,"Each result has one owner and declared handoffs."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-semantic-product",true,"Every declared row is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-handoff",true,"Extension and its owner are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.SemanticRecords009Execution
