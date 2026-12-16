import SFT.MathematicsTranslation.Interface007
import SFT.MathematicsTranslation.Binding1967
import SFT.MathematicsTranslation.InterfaceExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Interface007Execution
open Interface.Entry007

def binding := binding1967
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : InterfaceIndependent.witness 7 = true := by decide +kernel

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
  let cs : Coordinates := [("identity","single-owned-mathematical-identity"), ("interface","typed-engineering-structure-handoff"), ("orientation","held-source-target-orientation"), ("enumeration","complete-declared-interface-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Interface.dimensions]
    refine Admitted.step (c := ⟨"single-owned-mathematical-identity",true,"The mathematical object has one owner."⟩) rfl ?_
    refine Admitted.step (c := ⟨"typed-engineering-structure-handoff",true,"The interface is typed and owned."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-source-target-orientation",true,"Direction is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-interface-census",true,"Every declared handoff is checked."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Interface007Execution
