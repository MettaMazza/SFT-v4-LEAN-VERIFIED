import SFT.MathematicsTranslation.MathHandoff006
import SFT.MathematicsTranslation.Binding1986
import SFT.MathematicsTranslation.MathHandoffExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.MathHandoff006Execution
open MathHandoff.Entry006

def binding := binding1986
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : MathHandoffIndependent.witness 6 = true := by decide +kernel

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
  let cs : Coordinates := [("ownership","single-mathematics-owner"), ("handoff","complete-cross-branch-handoff-certificate"), ("measurement","empirical-owner-post-seal-measurement"), ("enumeration","complete-frozen-handoff-census"), ("provenance","root-bound-forward-forcing"), ("correspondence","explicit-comparison-boundary"), ("authority","unchanged-sealed-authority"), ("extension","dated-complete-lawful-extension")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, MathHandoff.dimensions]
    refine Admitted.step (c := ⟨"single-mathematics-owner",true,"The exact structure has one owner."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-cross-branch-handoff-certificate",true,"The handoff has an exact role and boundary."⟩) rfl ?_
    refine Admitted.step (c := ⟨"empirical-owner-post-seal-measurement",true,"The empirical owner opens the target after seal."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-frozen-handoff-census",true,"Every registered handoff is checked."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-comparison-boundary",true,"Conventional terms are translations only."⟩) rfl ?_
    refine Admitted.step (c := ⟨"unchanged-sealed-authority",true,"Both protected seals remain unchanged."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-lawful-extension",true,"Completion remains extension-open."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.MathHandoff006Execution
