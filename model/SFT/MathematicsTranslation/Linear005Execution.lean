import SFT.MathematicsTranslation.Linear005
import SFT.MathematicsTranslation.Binding1749
import SFT.MathematicsTranslation.LinearExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Linear005Execution
open Linear.Entry005

def binding := binding1749
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : LinearIndependent.witness 5 = true := by decide +kernel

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
  let cs : Coordinates := [("coordinates","ordered-generated-coordinate-carriers"), ("relation","held-opposed-volume-orientation"), ("orientation","held-opposed-structural-orientation"), ("enumeration","complete-declared-coordinate-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-dimensional-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Linear.dimensions]
    refine Admitted.step (c := ⟨"ordered-generated-coordinate-carriers",true,"Every coordinate is generated and retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-volume-orientation",true,"The relation follows from exact composition."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-structural-orientation",true,"Orientation is carried by labels."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-coordinate-census",true,"Every candidate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-dimensional-successor-certificate",true,"Coordinate extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Linear005Execution

namespace SFT.MathematicsTranslation.Linear

theorem determinantBranches (p q r s : Nat) :
    (p*s ≥ q*r → orientedDet [[p,q],[r,s]] = (("held",p*s-q*r),p*s,q*r)) ∧
    (p*s < q*r → orientedDet [[p,q],[r,s]] = (("opposed",q*r-p*s),p*s,q*r)) := by
  change (p*s ≥ q*r → ((if p*s ≥ q*r then ("held",p*s-q*r) else
    ("opposed",q*r-p*s)),p*s,q*r) = _) ∧
    (p*s < q*r → ((if p*s ≥ q*r then ("held",p*s-q*r) else
    ("opposed",q*r-p*s)),p*s,q*r) = _)
  constructor
  · intro h; rw [if_pos h]
  · intro h; rw [if_neg (Nat.not_le_of_gt h)]

theorem balancedOrientation (p q r s : Nat) (h : p*s = q*r) :
    orientedDet [[p,q],[r,s]] = (("held",0),p*s,q*r) := by
  rw [(determinantBranches p q r s).1 (Nat.le_of_eq h.symm), h, Nat.sub_self]
end SFT.MathematicsTranslation.Linear

namespace SFT.MathematicsTranslation.Linear
theorem sourceDeterminantCases (p q r s : Nat) :
    sourceOrientedDet [[p,q],[r,s]] = .ok (orientedDet [[p,q],[r,s]]) ∧
    sourceOrientedDet [[p],[r,s]] = .error "IndexError" ∧
    sourceOrientedDet [[p,q],[r]] = .error "IndexError" := by
  repeat' constructor
  all_goals with_unfolding_all rfl
end SFT.MathematicsTranslation.Linear
