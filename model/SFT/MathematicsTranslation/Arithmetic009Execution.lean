import SFT.MathematicsTranslation.ArithmeticIndependent
import SFT.MathematicsTranslation.Arithmetic009
import SFT.MathematicsTranslation.Binding1699
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Arithmetic009Execution
open Arithmetic.Entry009

def binding := binding1699
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ArithmeticIndependent.witness 9 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-positive-finite-carrier"), ("relation","finite-quotient-remainder-expansion"), ("identity","canonical-held-identity"), ("enumeration","complete-declared-census"), ("proof","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Arithmetic.dimensions]
    refine Admitted.step (c := ⟨"generated-positive-finite-carrier",true,"The carrier is a complete positive finite Fold trace."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-quotient-remainder-expansion",true,"The relation is reconstructed from complete generated incidences."⟩) rfl ?_
    refine Admitted.step (c := ⟨"canonical-held-identity",true,"Canonical form and every held orientation are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every candidate in the declared positive-finite grammar is enumerated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The dependency trace reaches the premise-free root and forces forward."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observations open only after the value-free registry."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"Base and successor preserve the law at every supplied finite depth."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"The dated family is complete and open only to lawful versioned extension."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Arithmetic009Execution

namespace SFT.MathematicsTranslation.Arithmetic
open SFT.Host.NatFraction

def restorePair (q : Nat) (tail : Nat × Nat) : Nat × Nat :=
  (tail.2 + tail.1 * q, tail.1)

private theorem smallMod {a b : Nat} (lt : a < b) : a%b = a := by
  cases a with
  | zero => exact Nat.zero_mod _
  | succ a =>
    change Nat.mod (a+1) b = _
    rw [Nat.mod.eq_2,ite_eq_right (Nat.not_le_of_gt lt)]
private theorem smallerFirst {a b : Nat} (h : a < b) : Nat.gcd b a = Nat.gcd a b := by
 cases b with
 | zero => exact False.elim (Nat.not_lt_zero _ h)
 | succ b => rw [gcdSucc,smallMod h]
private theorem gcdSwap (a b : Nat) : Nat.gcd a b = Nat.gcd b a := by
  cases Nat.lt_or_ge a b with
  | inl lt => exact (smallerFirst lt).symm
  | inr ge =>
    cases Nat.eq_or_lt_of_le ge with
    | inl e => cases e; rfl
    | inr lt => exact smallerFirst lt

private theorem rebuild (fuel a b : Nat) (bound : b ≤ fuel) :
    (continuedFraction a b).foldr restorePair (Nat.gcd a b,0) = (a,b) := by
  induction fuel generalizing a b with
  | zero =>
    cases Nat.eq_zero_of_le_zero bound
    rw [gcdSwap,gcdZero]; rfl
  | succ k ih =>
    cases b with
    | zero => rw [gcdSwap,gcdZero]; rfl
    | succ b =>
      have pos := Nat.succ_pos b
      have g : Nat.gcd a (b+1) = Nat.gcd (b+1) (a%(b+1)) :=
        (gcdSwap _ _).trans ((gcdSucc _ _).trans (gcdSwap _ _))
      rw [continuedFraction_unfold,dite_eq_right (Nat.ne_of_gt pos),g]
      change restorePair _ ((continuedFraction (b+1) (a%(b+1))).foldr restorePair _) = _
      rw [ih _ _ (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Nat.mod_lt _ pos) bound))]
      exact Prod.ext (remainder_add_mul_quotient a (b+1) pos) rfl

theorem quotientReconstruction (a b : Nat) :
    (continuedFraction a b).foldr restorePair (Nat.gcd a b,0) = (a,b) :=
  rebuild b a b (Nat.le_refl _)

private theorem quotAgree (q : Nat → Nat → Nat → List Nat)
    (zero : ∀ a b, q 0 a b = [])
    (step : ∀ k a b, q (k+1) a b = if b = 0 then [] else a/b :: q k b (a-a/b*b))
    (k a b : Nat) (bound : b ≤ k) : continuedFraction a b = q k a b := by
  induction k generalizing a b with
  | zero => cases Nat.eq_zero_of_le_zero bound; rw [zero]; rfl
  | succ k ih =>
    rw [continuedFraction_unfold,step]
    cases b with
    | zero => rfl
    | succ b =>
      have pos := Nat.succ_pos b
      have sub (x y : Nat) : x+y-y = x := by
        induction y with
        | zero => rfl
        | succ y ih => rw [Nat.add_succ,Nat.succ_sub_succ]; exact ih
      have rem : a-a/(b+1)*(b+1) = a%(b+1) := by
        have eq := remainder_add_mul_quotient a (b+1) pos
        rw [Nat.mul_comm (b+1)] at eq
        exact (congrArg (· - a/(b+1)*(b+1)) eq.symm).trans (sub _ _)
      rw [dite_eq_right (Nat.ne_of_gt pos),ite_eq_right (Nat.ne_of_gt pos),rem]
      exact congrArg _ (ih _ _ (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Nat.mod_lt _ pos) bound)))

theorem quotientListAgreement (a b : Nat) :
    continuedFraction a b = ArithmeticIndependent.cf a b := by
  unfold ArithmeticIndependent.cf
  apply quotAgree
  · intros; rfl
  · intros; rfl
  · exact Nat.le_refl _
end SFT.MathematicsTranslation.Arithmetic
