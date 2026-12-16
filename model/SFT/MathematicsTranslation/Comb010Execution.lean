import SFT.MathematicsTranslation.CombComplementCodes
import SFT.MathematicsTranslation.CombExtremalFoldAgreement
import SFT.MathematicsTranslation.CombAntichainMaximum
import SFT.MathematicsTranslation.Comb010
import SFT.MathematicsTranslation.Binding1728
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Comb010Execution
open Comb.Entry010

def binding := binding1728
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 10 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-carriers"), ("relation","complete-distance-packing-census"), ("symmetry","declared-order-or-symmetry"), ("enumeration","complete-declared-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Comb.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-carriers",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-distance-packing-census",true,"The count follows from complete incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-order-or-symmetry",true,"Only the registered symmetry is quotiented."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every declared candidate appears once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Comb010Execution

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

theorem codePruning (ws : List (List Nat)) (d : Nat) :
    maxCode ws d =
      scoredMaximum (fun m => (selected ws m).length)
        (fun m => pairwise (fun a b => decide (hamming a b ≥ d)) (selected ws m))
        (List.range (2^ws.length)) 0 := by
  rw [← pruningExact]
  unfold maxCode
  generalize List.range (2^ws.length) = masks
  generalize (0 : Nat) = best
  induction masks generalizing best with
  | nil => rfl
  | cons m ms ih =>
    rw [List.foldl_cons,List.foldl_cons]
    apply Eq.trans (ih _)
    by_cases h : population m ws.length ≤ best
    · rw [if_pos h,if_pos (show (selected ws m).length ≤ best by rw [selectedPopulation]; exact h)]
    · rw [if_neg h,if_neg (show ¬ (selected ws m).length ≤ best by rw [selectedPopulation]; exact h)]

end SFT.MathematicsTranslation.Comb

