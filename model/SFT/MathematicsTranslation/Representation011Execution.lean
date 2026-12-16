import SFT.MathematicsTranslation.Representation011
import SFT.MathematicsTranslation.Binding1997
import SFT.MathematicsTranslation.RepresentationExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Representation011Execution
open Representation.Entry011

def binding := binding1997
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : RepresentationIndependent.witness 11 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

def joinedCheck : Bool :=
  match InformationKernel.candidateRecords spec, survivorId spec with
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
  let cs : Coordinates := [("carrier","complete-canonical-carrier"), ("identity","construction-and-label-identity"), ("relation","total-single-valued-provenance-transduction"), ("parsing","complete-boundary-aware-parse"), ("enumeration","complete-declared-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Representation.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-carrier",true,"Every generated source form occurs exactly once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"construction-and-label-identity",true,"Construction provenance and held label retain exact identity."⟩) rfl ?_
    refine Admitted.step (c := ⟨"total-single-valued-provenance-transduction",true,"The registered relation follows from the complete generated support."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-boundary-aware-parse",true,"Every lawful parse and boundary is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-product",true,"Every declared coordinate combination is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation retains its chain to the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after the value-free registry is frozen."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Finite extension and its exact boundary are declared without an extra rule."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Representation011Execution
