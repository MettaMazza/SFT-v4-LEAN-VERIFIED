import SFT.MathematicsTranslation.CombRamseyFaces
import SFT.MathematicsTranslation.Comb011
import SFT.MathematicsTranslation.Binding1729
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Comb011Execution
open Comb.Entry011

def binding := binding1729
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 11 = true := Comb.RamseyCertificate.independentRamsey

theorem exactObservation : observed = true := Comb.RamseyCertificate.primaryRamsey

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

private def joinedForObservation (flag : Bool) : Bool :=
  let checkedSpec : LawSpec := { spec with witnesses := [⟨"exact-observation","every one of the thirty-two-thousand-seven-hundred-sixty-eight edge colourings of six vertices contains a monochromatic triangle",flag⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",flag⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩] }
  match candidateRecords checkedSpec, survivorId checkedSpec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

private theorem checkedAtTrue : joinedForObservation true = true := by decide +kernel

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  calc
    joinedCheck = joinedForObservation observed := rfl
    _ = joinedForObservation true := congrArg joinedForObservation exactObservation
    _ = true := checkedAtTrue

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carrier","complete-generated-carriers"), ("relation","complete-colouring-forced-substructure"), ("symmetry","declared-order-or-symmetry"), ("enumeration","complete-declared-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Comb.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-carriers",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-colouring-forced-substructure",true,"The count follows from complete incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-order-or-symmetry",true,"Only the registered symmetry is quotiented."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every declared candidate appears once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Comb011Execution
