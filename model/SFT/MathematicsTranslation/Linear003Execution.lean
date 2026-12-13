import SFT.MathematicsTranslation.Linear003
import SFT.MathematicsTranslation.Binding1747
import SFT.MathematicsTranslation.LinearExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Linear003Execution
open Linear.Entry003

def binding := binding1747
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : LinearIndependent.witness 3 = true := by decide +kernel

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
  let cs : Coordinates := [("coordinates","ordered-generated-coordinate-carriers"), ("relation","reversible-row-relation-custody"), ("orientation","held-opposed-structural-orientation"), ("enumeration","complete-declared-coordinate-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-dimensional-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Linear.dimensions]
    refine Admitted.step (c := ⟨"ordered-generated-coordinate-carriers",true,"Every coordinate is generated and retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"reversible-row-relation-custody",true,"The relation follows from exact composition."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-structural-orientation",true,"Orientation is carried by labels."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-coordinate-census",true,"Every candidate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-dimensional-successor-certificate",true,"Coordinate extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Linear003Execution

namespace SFT.MathematicsTranslation.Linear

theorem reverseSystem (m : Matrix) (v rhs : List Nat) :
    mv m.reverse v = rhs.reverse ↔ mv m v = rhs := by
  unfold mv
  rw [List.map_reverse, List.reverse_inj]

theorem fixedRightSideContrast :
    mv [[1,2],[3,4]] [1,0] = [1,3] ∧
    mv [[3,4],[1,2]] [1,0] = [3,1] ∧
    mv [[3,4],[1,2]] [1,0] ≠ [1,3] := by decide +kernel
end SFT.MathematicsTranslation.Linear
