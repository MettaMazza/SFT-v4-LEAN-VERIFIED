import SFT.MathematicsTranslation.Category012
import SFT.MathematicsTranslation.Binding1938
import SFT.MathematicsTranslation.CategoryExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Category012Execution
open Category.Entry012

def binding := binding1938
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CategoryIndependent.witness 12 = true := by decide +kernel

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
  let cs : Coordinates := [("typing","generated-source-target-types"), ("composition","finite-arity-substitution-associativity"), ("orientation","held-opposed-arrow-orientation"), ("enumeration","complete-declared-diagram-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Category.dimensions]
    refine Admitted.step (c := ⟨"generated-source-target-types",true,"Every carrier and arrow boundary is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-arity-substitution-associativity",true,"The relation follows from complete typed composition."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-arrow-orientation",true,"Arrow direction is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-diagram-census",true,"Every declared object, arrow and diagram is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Category012Execution
