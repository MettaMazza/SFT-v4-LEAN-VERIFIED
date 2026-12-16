import SFT.MathematicsTranslation.Numerical001
import SFT.MathematicsTranslation.Binding1939
import SFT.MathematicsTranslation.NumericalExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Numerical001Execution
open Numerical.Entry001

def binding := binding1939
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : NumericalIndependent.witness 1 = true := by decide +kernel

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
  let cs : Coordinates := [("representation","exact-generated-fraction-record"), ("numerical-law","exact-representation-rounding-custody"), ("orientation","ordered-gap-or-held-orientation"), ("enumeration","complete-declared-input-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Numerical.dimensions]
    refine Admitted.step (c := ⟨"exact-generated-fraction-record",true,"Numerator, denominator and normalization are retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-representation-rounding-custody",true,"The relation follows from exact generated operations."⟩) rfl ?_
    refine Admitted.step (c := ⟨"ordered-gap-or-held-orientation",true,"Error direction is structural and magnitude is nonnegative exact."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-input-census",true,"Every declared exact input is checked."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Refinement and its boundary are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Numerical001Execution
