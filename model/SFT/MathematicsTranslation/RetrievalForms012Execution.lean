import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.RetrievalForms012
import SFT.MathematicsTranslation.Binding2156
import SFT.MathematicsTranslation.RetrievalFormsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.RetrievalForms012Execution
open RetrievalForms.Entry012

def binding := binding2156
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : RetrievalFormsIndependent.witness 12 = true := by decide +kernel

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
  let cs : Coordinates := [("support","complete-source-record-support"), ("relation","twelve-retrieval-obligation-ledger"), ("query","preregistered-query-observation"), ("ordering","exact-order-class-custody"), ("enumeration","complete-declared-retrieval-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, RetrievalForms.dimensions]
    refine Admitted.step (c := ⟨"complete-source-record-support",true,"Every source record and key is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"twelve-retrieval-obligation-ledger",true,"The complete generated relation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"preregistered-query-observation",true,"The query and operators are frozen."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-order-class-custody",true,"Every comparison class is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-retrieval-product",true,"Every key, location and result row is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.RetrievalForms012Execution
