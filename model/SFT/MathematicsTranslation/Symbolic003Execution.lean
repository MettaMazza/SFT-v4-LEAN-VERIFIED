import SFT.MathematicsTranslation.Symbolic003
import SFT.MathematicsTranslation.Binding1953
import SFT.MathematicsTranslation.SymbolicExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Symbolic003Execution
open Symbolic.Entry003

def binding := binding1953
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : SymbolicIndependent.witness 3 = true := by decide +kernel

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
  let cs : Coordinates := [("syntax","generated-canonical-syntax"), ("symbolic-law","coefficient-convolution-factorization"), ("orientation","held-opposed-symbolic-orientation"), ("enumeration","complete-declared-rewrite-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Symbolic.dimensions]
    refine Admitted.step (c := ⟨"generated-canonical-syntax",true,"Every node and binding is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"coefficient-convolution-factorization",true,"The relation follows from complete exact rewriting."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-symbolic-orientation",true,"Opposition is a structural label."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-rewrite-census",true,"Every declared path is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Symbolic003Execution
