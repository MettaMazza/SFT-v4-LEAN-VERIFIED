import SFT.MathematicsTranslation.Linear002
import SFT.MathematicsTranslation.Binding1746
import SFT.MathematicsTranslation.LinearExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Linear002Execution
open Linear.Entry002

def binding := binding1746
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentProductCases :
    LinearIndependent.matmul [] [] = .ok [] ∧
    LinearIndependent.matmul [[1]] [] = .error "IndexError" ∧
    LinearIndependent.matmul [[1,2]] [[3],[]] = .error "IndexError" := by
  repeat' constructor
  all_goals with_unfolding_all rfl

theorem independentObservation : LinearIndependent.witness 2 = true := by decide +kernel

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
  let cs : Coordinates := [("coordinates","ordered-generated-coordinate-carriers"), ("relation","junction-scaling-preserving-map-composition"), ("orientation","held-opposed-structural-orientation"), ("enumeration","complete-declared-coordinate-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-dimensional-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Linear.dimensions]
    refine Admitted.step (c := ⟨"ordered-generated-coordinate-carriers",true,"Every coordinate is generated and retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"junction-scaling-preserving-map-composition",true,"The relation follows from exact composition."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-structural-orientation",true,"Orientation is carried by labels."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-coordinate-census",true,"Every candidate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-dimensional-successor-certificate",true,"Coordinate extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Linear002Execution

namespace SFT.MathematicsTranslation.Linear

theorem suppliedProduct : mm a b = [[2,2],[3,0]] := by decide +kernel

theorem compositeCoordinates (x y : Nat) :
    mv a (mv b [x,y]) = [2*(x+y),3*x] ∧
    mv (mm a b) [x,y] = [2*(x+y),3*x] := by
  rw [suppliedProduct]
  change [2*(1*x+(1*y+0))+(0*(1*x+(0*y+0))+0),0*(1*x+(1*y+0))+(3*(1*x+(0*y+0))+0)] = _ ∧
    [2*x+(2*y+0),3*x+(0*y+0)] = _
  rw [Nat.one_mul,Nat.one_mul,Nat.zero_mul,Nat.zero_mul,Nat.zero_mul,Nat.zero_add,Nat.zero_add,Nat.add_zero y,Nat.mul_add 2 x y]
  exact ⟨rfl,rfl⟩


theorem compositeJunction (x y u v : Nat) :
    mv a (mv b [x+u,y+v]) =
      List.zipWith Nat.add (mv a (mv b [x,y])) (mv a (mv b [u,v])) := by
  rw [(compositeCoordinates _ _).1, (compositeCoordinates x y).1,
      (compositeCoordinates u v).1]
  change _ = [2*(x+y)+2*(u+v),3*x+3*u]
  rw [Nat.add_assoc x u,Nat.add_left_comm u y,← Nat.add_assoc x y,Nat.mul_add,Nat.mul_add 3]


private theorem localMulAssoc (a b c : Nat) : a*b*c = a*(b*c) := by
  induction c with
  | zero => rfl
  | succ c ih => rw [Nat.mul_succ, Nat.mul_succ, Nat.mul_add, ih]
theorem compositeScaling (k x y : Nat) :
    mv a (mv b [k*x,k*y]) = (mv a (mv b [x,y])).map (k * ·) := by
  rw [(compositeCoordinates _ _).1, (compositeCoordinates x y).1]
  rw [← Nat.mul_add]
  have comm (p r : Nat) : p*(k*r) = k*(p*r) := by
    rw [← localMulAssoc,Nat.mul_comm p k,localMulAssoc]
  rw [comm 2,comm 3]
  rfl

end SFT.MathematicsTranslation.Linear

namespace SFT.MathematicsTranslation.Linear
theorem sourceProductCases :
    sourceProduct a b = .ok (mm a b) ∧
    sourceProduct [] [] = .ok [] ∧
    sourceProduct [[1]] [] = .error "IndexError" ∧
    sourceProduct [[],[2]] [[]] = .ok [[],[]] ∧
    sourceProduct [[1,2]] [[1],[]] = .error "IndexError" := by
  repeat' constructor
  all_goals with_unfolding_all rfl
end SFT.MathematicsTranslation.Linear
