import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.RelationalSupport004
import SFT.MathematicsTranslation.Binding2122
import SFT.MathematicsTranslation.RelationalSupportExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.RelationalSupport004Execution
open RelationalSupport.Entry004

def binding := binding2122
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : RelationalSupportIndependent.witness 4 = true := by decide +kernel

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
  let cs : Coordinates := [("support","complete-canonical-joint-support"), ("relation","joint-as-marginal-conditional-composition"), ("condition","explicit-held-condition-record"), ("decomposition","complete-typed-distinction-ledger"), ("enumeration","complete-declared-relational-product"), ("provenance","root-bound-forward-forcing"), ("target","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, RelationalSupport.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-joint-support",true,"Every joint row and projection is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"joint-as-marginal-conditional-composition",true,"The generated relation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-held-condition-record",true,"Every restriction is held in the trace."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-typed-distinction-ledger",true,"Shared, unique and closed distinctions remain separate."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-relational-product",true,"Every declared joint and conditional form is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.RelationalSupport004Execution
