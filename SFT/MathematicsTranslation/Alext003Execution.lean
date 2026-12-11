import SFT.MathematicsTranslation.Alext003
import SFT.MathematicsTranslation.Binding1711
import SFT.MathematicsTranslation.AlextExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Alext003Execution
open Alext.Entry003

def binding := binding1711
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : AlextIndependent.witness 3 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-exact-structure"), ("relation","finite-basis-reduction-tower"), ("identity","defining-balance-and-record"), ("enumeration","complete-declared-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Alext.dimensions]
    refine Admitted.step (c := ⟨"generated-exact-structure",true,"The carrier is a finite exact structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-basis-reduction-tower",true,"The relation is explicitly constructed."⟩) rfl ?_
    refine Admitted.step (c := ⟨"defining-balance-and-record",true,"Defining identities and records are complete."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-product",true,"Every declared alternative is enumerated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Generality or its limit is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is allowed."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Alext003Execution

namespace SFT.MathematicsTranslation.Alext

def basisProduct (t : Rat) (x y : Rat × Rat) : Rat × Rat :=
  (x.1*y.1 + t*(x.2*y.2), x.1*y.2 + x.2*y.1)

private theorem swapFactors (a b c : Rat) : a*(b*c) = b*(a*c) := by
  rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]

theorem basisAssociative (t : Rat) (x y z : Rat × Rat) :
    basisProduct t (basisProduct t x y) z = basisProduct t x (basisProduct t y z) := by
  apply Prod.ext <;>
    simp only [basisProduct, Rat.add_mul, Rat.mul_add, Rat.mul_assoc, Rat.mul_comm,
      swapFactors, Rat.add_assoc, Rat.add_comm, Rat.add_left_comm]

theorem basisReduction :
    basisProduct 2 (0,1) (0,1) = (2,0) ∧
    basisProduct 2 (1,1) (1,1) = (3,2) := by decide +kernel

end SFT.MathematicsTranslation.Alext
