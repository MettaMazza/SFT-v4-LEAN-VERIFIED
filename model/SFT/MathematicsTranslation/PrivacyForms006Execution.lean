import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.PrivacyForms006
import SFT.MathematicsTranslation.Binding2176
import SFT.MathematicsTranslation.PrivacyFormsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.PrivacyForms006Execution
open PrivacyForms.Entry006

def binding := binding2176
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : PrivacyFormsIndependent.witness 6 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("secret","complete-protected-source-support"), ("observation","composed-observation-refinement-ledger"), ("side-information","registered-side-information-custody"), ("loss","complete-leaked-distinction-ledger"), ("enumeration","complete-declared-observation-product"), ("provenance","root-bound-forward-forcing"), ("target","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, PrivacyForms.dimensions]
    refine Admitted.step (c := ⟨"complete-protected-source-support",true,"Every protected form is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"composed-observation-refinement-ledger",true,"The complete adversary observation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"registered-side-information-custody",true,"Every auxiliary record is declared."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-leaked-distinction-ledger",true,"Every separated pair is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-observation-product",true,"Every source/view combination is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.PrivacyForms006Execution
