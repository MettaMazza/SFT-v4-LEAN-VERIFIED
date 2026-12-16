import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.InformationValidation010
import SFT.MathematicsTranslation.Binding2228
import SFT.MathematicsTranslation.InformationValidationExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.InformationValidation010Execution
open InformationValidation.Entry010

def binding := binding2228
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : InformationValidationIndependent.witness 10 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("support","complete-frozen-receipt-support"), ("relation","privacy-thermal-correspondence-receipt-vector"), ("identity","current-receipt-certificate-binding"), ("disposition","complete-disposition-custody"), ("enumeration","complete-declared-validation-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("authority","immutable-engine-authority")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, InformationValidation.dimensions]
    refine Admitted.step (c := ⟨"complete-frozen-receipt-support",true,"Every frozen claim and evidence row is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"privacy-thermal-correspondence-receipt-vector",true,"The complete generated receipt relation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"current-receipt-certificate-binding",true,"Each certificate binds exactly one current receipt."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-disposition-custody",true,"Favorable, adverse, absent, unresolved and boundary rows are retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-validation-product",true,"Every declared validation row is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"Every dependency reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"immutable-engine-authority",true,"The protected engine and verifier remain sealed."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.InformationValidation010Execution
