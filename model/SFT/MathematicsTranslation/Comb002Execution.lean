import SFT.MathematicsTranslation.Comb002
import SFT.MathematicsTranslation.Binding1720
import SFT.MathematicsTranslation.CombExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Comb002Execution
open Comb.Entry002

def binding := binding1720
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : CombIndependent.witness 2 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-carriers"), ("relation","ordered-and-unordered-selection-census"), ("symmetry","declared-order-or-symmetry"), ("enumeration","complete-declared-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Comb.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-carriers",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"ordered-and-unordered-selection-census",true,"The count follows from complete incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-order-or-symmetry",true,"Only the registered symmetry is quotiented."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every declared candidate appears once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Comb002Execution

namespace SFT.MathematicsTranslation.CombEnumeration

private theorem appLen {α : Type} (xs ys : List α) : (xs ++ ys).length = xs.length + ys.length := by
  induction xs with
  | nil => exact (Nat.zero_add _).symm
  | cons x xs ih => rw [List.cons_append,List.length_cons,ih,List.length_cons,Nat.succ_add]
private theorem mapLen {α β : Type} (xs : List α) (f : α → β) : (xs.map f).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact congrArg Nat.succ ih
private theorem idx (xs : List Nat) (x i j : Nat) (mem : (x,i) ∈ xs.zipIdx j) : i < j + xs.length := by
  induction xs generalizing j with
  | nil => cases mem
  | cons y ys ih =>
    rw [List.zipIdx_cons] at mem
    cases mem with
    | head => exact Nat.lt_add_of_pos_right (Nat.zero_lt_succ _)
    | tail _ h => rw [List.length_cons,Nat.add_succ,← Nat.succ_add]; exact ih _ h
private theorem eraseLen (xs : List Nat) (i : Nat) (hi : i < xs.length) :
    (xs.eraseIdx i).length + 1 = xs.length := by
  induction xs generalizing i with
  | nil => exact (Nat.not_lt_zero _ hi).elim
  | cons x xs ih =>
    cases i with
    | zero => rfl
    | succ i => exact congrArg Nat.succ (ih i (Nat.lt_of_succ_lt_succ hi))
theorem uniformBranches {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ x ∈ xs, (f x).length = k) :
    (xs.flatMap f).length = xs.length * k := by
  induction xs with
  | nil => exact (Nat.zero_mul _).symm
  | cons x xs ih =>
    change (f x ++ xs.flatMap f).length = xs.length.succ * k
    rw [appLen,h x (.head _),ih (fun y hy => h y (.tail _ hy)),Nat.succ_mul,Nat.add_comm]

def orderCount : Nat → Nat
 | 0 => 1
 | n+1 => (n+1) * orderCount n

theorem permutationCount (n : Nat) (xs : List Nat) (h : xs.length = n) :
    (permutations n xs).length = orderCount n := by
  induction n generalizing xs with
  | zero => rfl
  | succ n ih =>
    rw [permutations, orderCount]
    refine Eq.trans (uniformBranches xs.zipIdx (fun (x,i) => (permutations n (xs.eraseIdx i)).map (x :: ·)) (orderCount n) ?_) ?_
    · rintro ⟨x,i⟩ member
      rw [mapLen]
      apply ih
      have lt := idx xs x i 0 member
      rw [Nat.zero_add] at lt
      exact Nat.succ.inj ((eraseLen xs i lt).trans h)
    · rw [List.length_zipIdx,h]


theorem chooseSplit {α : Type} (k : Nat) (x : α) (xs : List α) :
    (choose (k+1) (x::xs)).length =
      (choose k xs).length + (choose (k+1) xs).length := by
  rw [choose, appLen, mapLen]
end SFT.MathematicsTranslation.CombEnumeration
