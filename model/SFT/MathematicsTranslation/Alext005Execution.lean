import SFT.MathematicsTranslation.Alext005
import SFT.MathematicsTranslation.Binding1713
import SFT.MathematicsTranslation.AlextExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Alext005Execution
open Alext.Entry005

def binding := binding1713
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : AlextIndependent.witness 5 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-exact-structure"), ("relation","root-label-automorphism-orbit"), ("identity","defining-balance-and-record"), ("enumeration","complete-declared-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Alext.dimensions]
    refine Admitted.step (c := ⟨"generated-exact-structure",true,"The carrier is a finite exact structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-label-automorphism-orbit",true,"The relation is explicitly constructed."⟩) rfl ?_
    refine Admitted.step (c := ⟨"defining-balance-and-record",true,"Defining identities and records are complete."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-product",true,"Every declared alternative is enumerated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Generality or its limit is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is allowed."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Alext005Execution

namespace SFT.MathematicsTranslation.Alext

def cubeLabels := (List.range 7).filter (fun x => x^3 % 7 == 1)
def squareLabel (x : Nat) := x*x % 7

theorem completeCubeLabels : cubeLabels = [1,2,4] := by decide +kernel

theorem squareActionTable :
    (cubeLabels.all fun x =>
      cubeLabels.contains (squareLabel x) && squareLabel (squareLabel x) == x &&
      cubeLabels.all (fun y =>
        cubeLabels.contains (x*y%7) &&
        squareLabel (x*y%7) == (squareLabel x * squareLabel y)%7)) = true := by
  decide +kernel

end SFT.MathematicsTranslation.Alext
