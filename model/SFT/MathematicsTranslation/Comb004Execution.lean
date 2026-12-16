import SFT.MathematicsTranslation.Comb004
import SFT.MathematicsTranslation.Binding1722
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Comb004Execution
open Comb.Entry004

def binding := binding1722
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 4 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-carriers"), ("relation","complete-occupancy-lower-bound"), ("symmetry","declared-order-or-symmetry"), ("enumeration","complete-declared-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Comb.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-carriers",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-occupancy-lower-bound",true,"The count follows from complete incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-order-or-symmetry",true,"Only the registered symmetry is quotiented."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every declared candidate appears once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Comb004Execution

namespace SFT.MathematicsTranslation.CombEnumeration

private theorem appRule {α : Type} (x : α) (as bs : List α) :
    x ∈ as ++ bs ↔ x ∈ as ∨ x ∈ bs := by
  induction as with
  | nil => exact ⟨Or.inr,fun h => h.elim (fun t => nomatch t) id⟩
  | cons a as ih =>
    rw [List.cons_append]
    constructor
    · intro h
      cases h with
      | head => exact .inl (.head _)
      | tail _ h => exact (ih.mp h).imp (List.Mem.tail _) id
    · rintro (h|h)
      · cases h with
        | head => exact .head _
        | tail _ h => exact .tail _ (ih.mpr (.inl h))
      · exact .tail _ (ih.mpr (.inr h))

private theorem mapRule {α β : Type} (f : α → β) (ys : List α) (b : β) :
    b ∈ ys.map f ↔ ∃ a ∈ ys, f a = b := by
  induction ys with
  | nil => exact ⟨fun t => (nomatch t),fun ⟨_,h,_⟩ => nomatch h⟩
  | cons y ys ih =>
    change b ∈ f y :: ys.map f ↔ _
    constructor
    · intro h
      cases h with
      | head => exact ⟨_,.head _,rfl⟩
      | tail _ h => obtain ⟨a,m,e⟩ := ih.mp h; exact ⟨a,.tail _ m,e⟩
    · rintro ⟨a,h,rfl⟩
      cases h with
      | head => exact .head _
      | tail _ h => exact .tail _ (ih.mpr ⟨_,h,rfl⟩)

private theorem branches {α β : Type} (xs : List α) (f : α → List β) (y : β)
    (h : y ∈ xs.flatMap f) : ∃ x ∈ xs, y ∈ f x := by
  induction xs with
  | nil => cases h
  | cons x xs ih =>
    cases (appRule y (f x) (xs.flatMap f)).mp h with
    | inl a => exact ⟨x,.head _,a⟩
    | inr b => obtain ⟨z,m,a⟩ := ih b; exact ⟨z,.tail _ m,a⟩
private theorem inc (p : Nat → Bool) (v : List Nat) (k : Nat) :
    List.countP.go p v (k+1) = List.countP.go p v k + 1 := by
  induction v generalizing k with
  | nil => rfl
  | cons x v ih =>
    rw [List.countP.go,List.countP.go]
    cases p x <;> exact ih _
private theorem tally (x y : Nat) (v : List Nat) :
    (x::v).count y = if x == y then v.count y + 1 else v.count y := by
  unfold List.count List.countP
  rw [List.countP.go]
  cases x == y
  · rfl
  · exact inc _ _ _
theorem threeOccupancies (n : Nat) (w : List Nat)
    (hw : w ∈ words (List.range 3) n) :
    w.count 0 + w.count 1 + w.count 2 = n := by
  induction n generalizing w with
  | zero =>
    change w ∈ [[]] at hw
    cases hw with
    | head => rfl
    | tail _ h => cases h
  | succ n ih =>
    rw [words] at hw
    obtain ⟨x,hx,hrow⟩ := branches _ _ _ hw
    obtain ⟨v,hv,rfl⟩ := (mapRule _ _ _).mp hrow
    have total := ih v hv
    change x ∈ [0,1,2] at hx
    have cases3 : x = 0 ∨ x = 1 ∨ x = 2 := by
      cases hx with
      | head => exact .inl rfl
      | tail _ h =>
        cases h with
        | head => exact .inr (.inl rfl)
        | tail _ h =>
          cases h with
          | head => exact .inr (.inr rfl)
          | tail _ h => cases h
    rw [tally,tally,tally,← total]
    rcases cases3 with rfl | rfl | rfl
    · change (v.count 0).succ + v.count 1 + v.count 2 = _
      rw [Nat.succ_add,Nat.succ_add]
    · change v.count 0 + (v.count 1).succ + v.count 2 = _
      rw [Nat.add_succ,Nat.succ_add]
    · rfl


theorem threeBoxBound (n k : Nat) (w : List Nat)
    (hw : w ∈ words (List.range 3) n) (capacity : 3*k < n) :
    k < w.count 0 ∨ k < w.count 1 ∨ k < w.count 2 := by
  have total := threeOccupancies n w hw
  cases Nat.lt_or_ge k (w.count 0) with
  | inl h => exact .inl h
  | inr a =>
    cases Nat.lt_or_ge k (w.count 1) with
    | inl h => exact .inr (.inl h)
    | inr b =>
      cases Nat.lt_or_ge k (w.count 2) with
      | inl h => exact .inr (.inr h)
      | inr c =>
        have le := Nat.add_le_add (Nat.add_le_add a b) c
        rw [total] at le
        rw [Nat.succ_mul 2,Nat.succ_mul 1,Nat.one_mul] at capacity
        exact (Nat.not_lt_of_ge le capacity).elim


end SFT.MathematicsTranslation.CombEnumeration
