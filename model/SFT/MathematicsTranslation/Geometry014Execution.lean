import SFT.MathematicsTranslation.Geometry014
import SFT.MathematicsTranslation.Binding1800
import SFT.MathematicsTranslation.GeometryExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Geometry014Execution
open Geometry.Entry014

def binding := binding1800
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : GeometryIndependent.witness 14 = true := by decide +kernel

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
  let cs : Coordinates := [("points","named-generated-points"), ("relation","finite-depth-self-similar-replacement"), ("orientation","held-opposed-orientation"), ("enumeration","complete-declared-configuration-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-geometric-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Geometry.dimensions]
    refine Admitted.step (c := ⟨"named-generated-points",true,"Every point is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-depth-self-similar-replacement",true,"The relation follows from exact incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-orientation",true,"Orientation is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-configuration-census",true,"Every configuration is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-geometric-successor-certificate",true,"Point extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Geometry014Execution
