import SFT.MathematicsTranslation.Algebra012
import SFT.MathematicsTranslation.Binding1770
import SFT.MathematicsTranslation.AlgebraExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Algebra012Execution
open Algebra.Entry012

def binding := binding1770
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

private theorem cosetCount : (Algebra.cosets 6 3).length = 3 := by
  simp only [Algebra.cosets, List.map_cons, List.map_nil, List.mergeSort_pair]
  decide +kernel

theorem independentObservation : AlgebraIndependent.witness 12 = true := by
  simp only [AlgebraIndependent.witness, cosetCount] <;> decide +kernel

theorem exactObservation : observed = true := by
  simp only [observed, Algebra.observation, cosetCount] <;> decide +kernel

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by
  simp only [joinedCheck, spec, observed, Algebra.observation, cosetCount] <;> decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carrier","complete-generated-support"), ("operation","absorbing-substructure-quotient"), ("identity","witnessed-identity-or-absence"), ("enumeration","complete-operation-tuple-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Algebra.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-support",true,"Every carrier is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"absorbing-substructure-quotient",true,"The law follows from the operation census."⟩) rfl ?_
    refine Admitted.step (c := ⟨"witnessed-identity-or-absence",true,"Special carriers are enumerated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-operation-tuple-census",true,"Every tuple is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"Carrier extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Algebra012Execution
