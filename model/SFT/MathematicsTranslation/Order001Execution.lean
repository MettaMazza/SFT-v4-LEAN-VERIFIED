import SFT.MathematicsTranslation.Order001
import SFT.MathematicsTranslation.Binding1775
import SFT.MathematicsTranslation.OrderExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Order001Execution
open Order.Entry001

def binding := binding1775
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : OrderIndependent.witness 1 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carriers","complete-generated-order-carriers"), ("relation","reflexive-transitive-distinguishability-quotient"), ("absence","structural-absence-boundary"), ("enumeration","complete-declared-comparison-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-order-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Order.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-order-carriers",true,"Every carrier is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"reflexive-transitive-distinguishability-quotient",true,"The law follows from complete comparisons."⟩) rfl ?_
    refine Admitted.step (c := ⟨"structural-absence-boundary",true,"Absence is represented structurally."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-comparison-census",true,"Every pair or family is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-order-successor-certificate",true,"Carrier extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Order001Execution
