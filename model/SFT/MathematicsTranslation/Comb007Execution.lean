import SFT.MathematicsTranslation.CombObservationBridges

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.Comb007Execution
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open Comb.Entry007

def binding := binding1725
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 7 = true :=
  CombObservationBridges.independentTruth

theorem exactObservation : observed = true := CombObservationBridges.primaryTruth

private def joinSpec (s : LawSpec) : Bool :=
  match candidateRecords s, survivorId s with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

def joinedCheck := joinSpec spec

private theorem checkedAtTrue : joinSpec (CombObservationBridges.specWith true) = true := by
  decide +kernel

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by
  apply (congrArg joinSpec CombObservationBridges.specDefinition).trans
  exact (congrArg (fun b => joinSpec (CombObservationBridges.specWith b)) exactObservation).trans checkedAtTrue

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carrier","complete-generated-carriers"), ("relation","complete-feasible-family-extremum"), ("symmetry","declared-order-or-symmetry"), ("enumeration","complete-declared-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Comb.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-carriers",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-feasible-family-extremum",true,"The count follows from complete incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-order-or-symmetry",true,"Only the registered symmetry is quotiented."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every declared candidate appears once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Comb007Execution

