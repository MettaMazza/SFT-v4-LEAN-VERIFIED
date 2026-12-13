import SFT.MathematicsTranslation.CombExtremalFamilies
import SFT.MathematicsTranslation.CombExtremalFoldAgreement
import SFT.MathematicsTranslation.Comb007
import SFT.MathematicsTranslation.Binding1725
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

def scoredMaximum (size : Nat → Nat) (valid : Nat → Bool) (masks : List Nat) (best : Nat) :=
  masks.foldl (fun b m => max b (if valid m then size m else 0)) best

theorem pruningExact (size : Nat → Nat) (valid : Nat → Bool) (masks : List Nat) (best : Nat) :
    masks.foldl (fun b m => if size m ≤ b then b else if valid m then size m else b) best =
      scoredMaximum size valid masks best := by
  unfold scoredMaximum
  induction masks generalizing best with
  | nil => rfl
  | cons m ms ih =>
    rw [List.foldl_cons, List.foldl_cons, ih]
    have step : (if size m ≤ best then best else if valid m then size m else best) =
        max best (if valid m then size m else 0) := by
      by_cases h : size m ≤ best <;> cases valid m <;> simp [h] <;> omega
    rw [step]

theorem antichainPruning (n : Nat) :
    antichainMax n =
      let subsets := (List.range (n+1)).flatMap fun k => choose k (List.range n)
      scoredMaximum (fun m => (selected subsets m).length)
        (fun m => pairwise incomparable (selected subsets m))
        (List.range (2^subsets.length)) 0 := by
  let subsets := (List.range (n+1)).flatMap fun k => choose k (List.range n)
  exact pruningExact (fun m => (selected subsets m).length)
    (fun m => pairwise incomparable (selected subsets m))
    (List.range (2^subsets.length)) 0
end SFT.MathematicsTranslation.Comb

namespace SFT.MathematicsTranslation.Comb
theorem maximumBound (size : Nat → Nat) (valid : Nat → Bool)
    (masks : List Nat) (best bound : Nat) :
    scoredMaximum size valid masks best ≤ bound ↔
      best ≤ bound ∧ ∀ m ∈ masks, valid m = true → size m ≤ bound := by
  induction masks generalizing best with
  | nil => simp [scoredMaximum]
  | cons m ms ih =>
    change scoredMaximum size valid ms (max best (if valid m then size m else 0)) ≤ bound ↔ _
    rw [ih]
    cases h : valid m <;> simp [h, Nat.max_le, and_assoc]
end SFT.MathematicsTranslation.Comb

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration
theorem middleLayerWitness :
    let subsets := (List.range 5).flatMap fun k => choose k (List.range 4)
    selected subsets 2016 = [[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]] ∧
      pairwise incomparable (selected subsets 2016) = true := by
  decide +kernel
end SFT.MathematicsTranslation.Comb

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

private theorem primaryValid {α : Type} (ok : α → α → Bool) (xs : List α)
    (h : pairwise ok xs = true) : xs.Pairwise (fun x y => ok x y = true) := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih =>
    simp only [pairwise, Bool.and_eq_true, List.all_eq_true] at h
    exact .cons h.1 (ih h.2)

private theorem maximumSix (size : Nat → Nat) (valid : Nat → Bool)
    (ms : List Nat) (w : Nat) (member : w ∈ ms) (won : valid w = true) (six : size w = 6)
    (upper : ∀ m ∈ ms, valid m = true → size m ≤ 6) : scoredMaximum size valid ms 0 = 6 := by
  have le := (maximumBound size valid ms 0 6).2 ⟨by decide,upper⟩
  apply Nat.le_antisymm le
  by_cases ok : 6 ≤ scoredMaximum size valid ms 0
  · exact ok
  have small : scoredMaximum size valid ms 0 ≤ 5 := by omega
  have := ((maximumBound size valid ms 0 5).1 small).2 w member won
  omega

private def domain := (List.range 5).flatMap fun k => choose k (List.range 4)

theorem antichainFour : antichainMax 4 = 6 := by
  rw [antichainPruning]
  change scoredMaximum (fun m => (selected domain m).length)
    (fun m => pairwise incomparable (selected domain m)) (List.range (2^domain.length)) 0 = 6
  apply maximumSix _ _ _ 2016
  · exact List.mem_range.mpr (by decide +kernel)
  · decide +kernel
  · decide +kernel
  · intro m _ hv
    have member := (SFT.Translation1750.ExtremalSetReview.familiesExact incomparable domain _).2
      ⟨SFT.Translation1750.ExtremalSetReview.selectedIsSublist _ m, primaryValid _ _ hv⟩
    have bound : (SFT.Translation1750.ExtremalSetReview.families incomparable domain).all
      (fun ys => decide (ys.length ≤ 6)) = true := by decide +kernel
    simpa using List.all_eq_true.mp bound _ member

theorem independentFourSize : CombIndependent.antichain = 6 :=
  SFT.Translation1750.ExtremalSetReview.extremalFoldsAgree.trans antichainFour

end SFT.MathematicsTranslation.Comb

namespace SFT.MathematicsTranslation.Comb007Execution
open Comb.Entry007

def binding := binding1725
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 7 = true := by
  change (CombIndependent.antichain == 6) = true
  simp [Comb.independentFourSize]

theorem exactObservation : observed = true := by
  change (Comb.antichainMax 4 == 6) = true
  simp [Comb.antichainFour]

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by
  simp only [joinedCheck, spec, exactObservation]
  decide +kernel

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

