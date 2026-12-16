import SFT.MathematicsTranslation.Linear011
import SFT.MathematicsTranslation.Binding1755
import SFT.MathematicsTranslation.LinearRemainingExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Linear011Execution
open Linear.Entry011

def binding := binding1755
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : LinearRemainingIndependent.witness 11 = true := by decide +kernel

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
  let cs : Coordinates := [("coordinates","ordered-generated-coordinate-carriers"), ("relation","universal-multicarrier-coordinate-product"), ("orientation","held-opposed-structural-orientation"), ("enumeration","complete-declared-coordinate-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-dimensional-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Linear.dimensions]
    refine Admitted.step (c := ⟨"ordered-generated-coordinate-carriers",true,"Every coordinate is generated and retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"universal-multicarrier-coordinate-product",true,"The relation follows from exact composition."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-opposed-structural-orientation",true,"Orientation is carried by labels."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-coordinate-census",true,"Every candidate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-dimensional-successor-certificate",true,"Coordinate extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Linear011Execution

namespace SFT.MathematicsTranslation.SourceAssembly.Linear011Execution
open SFT.Host.Canonical
local instance : Append String := ⟨SFT.Host.Text.append⟩

theorem nonzeroStopsBeforeExperiment {σ : Type} (doc manifest reply : Value)
    (validator : ArchivedValidator) (n : Nat)
    (prepare : σ → Except String (σ → Except String Value)) :
    afterIndependent doc manifest reply (Nat.succ n) validator prepare =
      .ok (.halt (.object [
        ("sealed",doc),("independent",reply),
        ("independent_exit",.integer (.ofNat (Nat.succ n))),("manifest",manifest),
        ("halt",.text "independent_validation"),
        ("violations",.array [.text ("validator raised: external validator exited " ++ toString (Nat.succ n) ++ ": ")])])) := by
  with_unfolding_all rfl
end SFT.MathematicsTranslation.SourceAssembly.Linear011Execution
