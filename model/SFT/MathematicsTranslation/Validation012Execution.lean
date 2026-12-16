import SFT.MathematicsTranslation.Validation012
import SFT.MathematicsTranslation.Binding1980
import SFT.MathematicsTranslation.ValidationExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Validation012Execution
open Validation.Entry012

def binding := binding1980
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ValidationIndependent.witness 12 = true := by decide +kernel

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
  let cs : Coordinates := [("coverage","complete-disjoint-receipt-vector"), ("validation","complete-mathematics-validation-grand-lock"), ("outcome","all-outcome-classes-retained"), ("enumeration","complete-frozen-census-reconciliation"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("authority","unchanged-sealed-authority"), ("extension","dated-complete-extension-open")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Validation.dimensions]
    refine Admitted.step (c := ⟨"complete-disjoint-receipt-vector",true,"Every owned receipt occurs exactly once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-mathematics-validation-grand-lock",true,"The vector is reconstructed from sealed records."⟩) rfl ?_
    refine Admitted.step (c := ⟨"all-outcome-classes-retained",true,"Every result class is preserved."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-frozen-census-reconciliation",true,"Every frozen obligation is reconciled."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"Every claim reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"unchanged-sealed-authority",true,"Both protected seals remain unchanged."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-extension-open",true,"Completion is dated and open to lawful extension."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Validation012Execution
