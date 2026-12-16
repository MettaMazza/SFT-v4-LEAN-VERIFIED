import SFT.Foundation.FractionReduction
import SFT.MathematicsTranslation.Arithmetic004
import SFT.MathematicsTranslation.Binding1694
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Arithmetic004Execution
open Arithmetic.Entry004

def binding := binding1694
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ArithmeticIndependent.witness 4 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-positive-finite-carrier"), ("relation","complete-divisor-common-return-ledger"), ("identity","canonical-held-identity"), ("enumeration","complete-declared-census"), ("proof","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Arithmetic.dimensions]
    refine Admitted.step (c := ⟨"generated-positive-finite-carrier",true,"The carrier is a complete positive finite Fold trace."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-divisor-common-return-ledger",true,"The relation is reconstructed from complete generated incidences."⟩) rfl ?_
    refine Admitted.step (c := ⟨"canonical-held-identity",true,"Canonical form and every held orientation are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every candidate in the declared positive-finite grammar is enumerated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The dependency trace reaches the premise-free root and forces forward."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observations open only after the value-free registry."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"Base and successor preserve the law at every supplied finite depth."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"The dated family is complete and open only to lawful versioned extension."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Arithmetic004Execution

namespace SFT.MathematicsTranslation.Arithmetic
private theorem filteredMember (p : Nat → Bool) (xs : List Nat) (x : Nat) :
    x ∈ xs.filter p ↔ x ∈ xs ∧ p x = true := by
  induction xs with
  | nil => exact ⟨(fun h => nomatch h), (fun h => nomatch h.1)⟩
  | cons y ys ih =>
    cases hy : p y with
    | false =>
      rw [List.filter_cons_of_neg (by rw [hy]; decide)]
      constructor
      · intro h
        exact ⟨List.Mem.tail _ (ih.mp h).1, (ih.mp h).2⟩
      · intro ⟨h,hp⟩
        cases h with
        | head => rw [hy] at hp; cases hp
        | tail _ h => exact ih.mpr ⟨h,hp⟩
    | true =>
      rw [List.filter_cons_of_pos hy]
      constructor
      · intro h
        cases h with
        | head => exact ⟨.head _,hy⟩
        | tail _ h => exact ⟨.tail _ (ih.mp h).1,(ih.mp h).2⟩
      · intro ⟨h,hp⟩
        cases h with
        | head => exact .head _
        | tail _ h => exact .tail _ (ih.mpr ⟨h,hp⟩)
private theorem segment (a m d : Nat) :
    d ∈ List.range' a m ↔ a ≤ d ∧ d < a+m := by
  induction m generalizing a with
  | zero => exact ⟨fun h => (nomatch h),fun h => False.elim (Nat.not_lt_of_ge h.1 h.2)⟩
  | succ m ih =>
    rw [List.range'_succ]
    constructor
    · intro h
      cases h with
      | head => exact ⟨Nat.le_refl _,Nat.succ_le_succ (Nat.le_add_right _ _)⟩
      | tail _ t =>
        obtain ⟨l,u⟩ := (ih _).mp t
        rw [Nat.succ_add] at u
        exact ⟨Nat.le_trans (Nat.le_succ _) l,u⟩
    · rintro ⟨l,u⟩
      cases Nat.lt_or_eq_of_le l with
      | inl lt => exact .tail _ ((ih _).mpr ⟨lt,by rw [Nat.succ_add]; exact u⟩)
      | inr e => cases e; exact .head _
theorem divisorMembership (n d : Nat) :
    d ∈ divisors n ↔ 1 ≤ d ∧ d ≤ n ∧ n % d = 0 := by
  unfold divisors interval
  rw [Nat.succ_sub_succ_eq_sub]
  refine (filteredMember _ _ _).trans ?_
  have seg := segment 1 n d
  rw [Nat.one_add] at seg
  constructor
  · rintro ⟨h,e⟩
    exact ⟨(seg.mp h).1,Nat.le_of_lt_succ (seg.mp h).2,Nat.eq_of_beq_eq_true e⟩
  · rintro ⟨lo,hi,e⟩
    exact ⟨seg.mpr ⟨lo,Nat.succ_le_succ hi⟩,by rw [e];rfl⟩
end SFT.MathematicsTranslation.Arithmetic
