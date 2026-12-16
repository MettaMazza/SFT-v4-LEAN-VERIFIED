import SFT.MathematicsTranslation.Optimization016
import SFT.MathematicsTranslation.Binding1898
import SFT.MathematicsTranslation.OptimizationExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Optimization016Execution
open Optimization.Entry016

def binding := binding1898
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : OptimizationIndependent.witness 16 = true := by decide +kernel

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
  let cs : Coordinates := [("feasibility","complete-generated-feasible-support"), ("objective","complete-infeasible-or-successor-unbounded-certificate"), ("orientation","positive-cost-held-orientation"), ("enumeration","complete-declared-candidate-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Optimization.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-feasible-support",true,"Every feasible form is generated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-infeasible-or-successor-unbounded-certificate",true,"The exact order follows from the declared objective."⟩) rfl ?_
    refine Admitted.step (c := ⟨"positive-cost-held-orientation",true,"Magnitude stays positive and direction is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-candidate-census",true,"Every declared candidate is compared."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Optimization016Execution
