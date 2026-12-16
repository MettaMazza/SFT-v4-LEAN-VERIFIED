import SFT.MathematicsTranslation.Alext007
import SFT.MathematicsTranslation.Binding1715
import SFT.MathematicsTranslation.AlextExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Alext007Execution
open Alext.Entry007

def binding := binding1715
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : AlextIndependent.witness 7 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-exact-structure"), ("relation","held-orthogonal-pair-arithmetic"), ("identity","defining-balance-and-record"), ("enumeration","complete-declared-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Alext.dimensions]
    refine Admitted.step (c := ⟨"generated-exact-structure",true,"The carrier is a finite exact structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"held-orthogonal-pair-arithmetic",true,"The relation is explicitly constructed."⟩) rfl ?_
    refine Admitted.step (c := ⟨"defining-balance-and-record",true,"Defining identities and records are complete."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-product",true,"Every declared alternative is enumerated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Generality or its limit is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is allowed."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Alext007Execution

namespace SFT.MathematicsTranslation.Alext

private theorem positiveDiff {a b : Nat} (h : b < a) : 0 < a - b := by
  induction b generalizing a with
  | zero => exact h
  | succ b ih =>
    cases a with
    | zero => exact False.elim (Nat.not_lt_zero _ h)
    | succ a => rw [Nat.succ_sub_succ]; exact ih (Nat.lt_of_succ_lt_succ h)

set_option genInjectivity false in
inductive HeldAxis where
  | absent
  | forward (magnitude : Nat) (positive : 0 < magnitude)
  | reverse (magnitude : Nat) (positive : 0 < magnitude)

theorem HeldAxis.forward.inj {x y p q} (h : HeldAxis.forward x p = HeldAxis.forward y q) : x = y := by cases h; rfl
theorem HeldAxis.forward.inj_iff {x y p q} : HeldAxis.forward x p = HeldAxis.forward y q ↔ x = y := ⟨HeldAxis.forward.inj,by intro h; cases h; rfl⟩
theorem HeldAxis.reverse.inj {x y p q} (h : HeldAxis.reverse x p = HeldAxis.reverse y q) : x = y := by cases h; rfl
theorem HeldAxis.reverse.inj_iff {x y p q} : HeldAxis.reverse x p = HeldAxis.reverse y q ↔ x = y := ⟨HeldAxis.reverse.inj,by intro h; cases h; rfl⟩

def resolveAxis (forward reverse : Nat) : HeldAxis :=
  if h : reverse < forward then .forward (forward-reverse) (positiveDiff h)
  else if h' : forward < reverse then .reverse (reverse-forward) (positiveDiff h')
  else .absent

def heldContributions (a b c d : Nat) : Nat × Nat × Nat :=
  (a*c,b*d,a*d+b*c)

def resolveContributions (t : Nat × Nat × Nat) : HeldAxis × HeldAxis :=
  (resolveAxis t.1 t.2.1, resolveAxis t.2.2 0)

theorem absenceExactly (a b : Nat) : resolveAxis a b = .absent ↔ a = b := by
  unfold resolveAxis
  by_cases h : b < a
  · rw [dite_eq_left h]
    exact ⟨fun e => (nomatch e),fun e => False.elim ((Nat.ne_of_gt h) e)⟩
  rw [dite_eq_right h]
  by_cases k : a < b
  · rw [dite_eq_left k]
    exact ⟨fun e => (nomatch e),fun e => False.elim ((Nat.ne_of_lt k) e)⟩
  rw [dite_eq_right k]
  exact ⟨fun _ => Nat.le_antisymm (Nat.le_of_not_gt h) (Nat.le_of_not_gt k),fun _ => rfl⟩

theorem heldSquare :
    heldContributions 1 1 1 1 = (1,1,2) ∧
    resolveContributions (heldContributions 1 1 1 1) =
      (.absent,.forward 2 (by decide)) := by
  exact ⟨rfl,rfl⟩

end SFT.MathematicsTranslation.Alext
