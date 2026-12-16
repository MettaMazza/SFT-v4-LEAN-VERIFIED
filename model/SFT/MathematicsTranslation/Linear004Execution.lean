import SFT.MathematicsTranslation.Linear004
import SFT.MathematicsTranslation.Binding1748
import SFT.MathematicsTranslation.LinearExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Linear004Execution
open Linear.Entry004

def binding := binding1748
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentRankCases :
    LinearIndependent.rank2 [] = .error "IndexError" ∧
    LinearIndependent.rank2 [[],[1]] = .ok 0 ∧
    LinearIndependent.rank2 [[1],[]] = .error "IndexError" := by
  repeat' constructor
  all_goals with_unfolding_all rfl

theorem independentObservation : LinearIndependent.witness 4 = true := by decide +kernel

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
  let cs : Coordinates := [("coordinates","ordered-generated-coordinate-carriers"), ("relation","image-kernel-distinction-ledger"), ("orientation","held-opposed-structural-orientation"), ("enumeration","complete-declared-coordinate-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-dimensional-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Linear.dimensions]
    refine Admitted.step (c := ⟨"ordered-generated-coordinate-carriers",true,"Every coordinate is generated and retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"image-kernel-distinction-ledger",true,"The relation follows from exact composition."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-structural-orientation",true,"Orientation is carried by labels."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-coordinate-census",true,"Every candidate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-dimensional-successor-certificate",true,"Coordinate extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Linear004Execution

namespace SFT.MathematicsTranslation.Linear

def binaryInputs := [0,1].flatMap fun x => [0,1].flatMap fun y =>
  [0,1].map fun z => [x,y,z]

def binaryFiber (out : List Nat) :=
  binaryInputs.filter (fun v => (mv binary v).map (· % 2) == out)

theorem allBinaryFibers :
    [[0,0],[0,1],[1,0],[1,1]].map binaryFiber =
      [[[0,0,0],[1,1,0]],[[0,0,1],[1,1,1]],
       [[0,1,0],[1,0,0]],[[0,1,1],[1,0,1]]] := by decide +kernel

theorem pivotHistory :
    pivotStep (binary,0) 0 = (binary,1) ∧
    pivotStep (binary,1) 1 = (binary,1) ∧
    pivotStep (binary,1) 2 = (binary,2) := by decide +kernel
end SFT.MathematicsTranslation.Linear

namespace SFT.MathematicsTranslation.Linear
theorem sourceRankCases :
    sourceRankMod2 binary = .ok (rankMod2 binary) ∧
    sourceRankMod2 [] = .error "IndexError" ∧
    sourceRankMod2 [[],[1]] = .ok 0 ∧
    sourceRankMod2 [[1],[]] = .error "IndexError" := by
  repeat' constructor
  all_goals with_unfolding_all rfl
end SFT.MathematicsTranslation.Linear
