import SFT.MathematicsTranslation.Arithmetic007
import SFT.MathematicsTranslation.Binding1697
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Arithmetic
private theorem positiveDiff {a b : Nat} (h : b < a) : 0 < a - b := by
  induction b generalizing a with
  | zero => exact h
  | succ b ih =>
    cases a with
    | zero => exact False.elim (Nat.not_lt_zero _ h)
    | succ a => rw [Nat.succ_sub_succ]; exact ih (Nat.lt_of_succ_lt_succ h)

private theorem shrink {n d : Nat} (hn : 0 < n) (hd : 2 ≤ d) (h : n%d = 0) :
    n/d + (n/d+1-d) < n + (n+1-d) := by
  have lt := exactQuotientSmaller hn hd h
  exact Nat.add_lt_add_of_lt_of_le lt (Nat.sub_le_sub_right (Nat.succ_le_succ (Nat.le_of_lt lt)) d)

private theorem advance {n d : Nat} (h : d ≤ n) :
    n+(n+1-(d+1)) < n+(n+1-d) := by
  apply Nat.add_lt_add_left
  exact Nat.pred_lt_of_lt (positiveDiff (Nat.lt_succ_of_le h))

private theorem compareFactors (f : Nat → Nat → Nat → List Nat)
    (step : ∀ k n d, f (k+1) n d = if 1 < n then
      if d ≤ n then if n%d == 0 then d :: f k (n/d) d else f k n (d+1) else [] else [])
    (fuel n d : Nat) (hd : 2 ≤ d) (budget : n+(n+1-d) < fuel) :
    trial n d hd = f fuel n d := by
  induction fuel generalizing n d with
  | zero => exact False.elim (Nat.not_lt_zero _ budget)
  | succ k ih =>
    rw [trial_eq,step]
    by_cases hn : 1 < n
    · rw [dite_eq_left hn,ite_eq_left hn]
      by_cases bound : d ≤ n
      · rw [dite_eq_left bound,ite_eq_left bound]
        by_cases hit : (n%d == 0) = true
        · rw [ite_eq_left hit,ite_eq_left hit]
          exact congrArg (d :: ·) (ih _ _ hd (Nat.lt_of_lt_of_le
            (shrink (Nat.lt_trans Nat.zero_lt_one hn) hd (Nat.eq_of_beq_eq_true hit)) (Nat.le_of_lt_succ budget)))
        · rw [ite_eq_right hit,ite_eq_right hit]
          exact ih _ _ _ (Nat.lt_of_lt_of_le (advance bound) (Nat.le_of_lt_succ budget))
      · rw [dite_eq_right bound,ite_eq_right bound]
    · rw [dite_eq_right hn,ite_eq_right hn]

theorem factorAgreement (n d : Nat) (hd : 2 ≤ d) :
    trial n d hd = ArithmeticIndependent.splitFactors n d hd := by
  unfold ArithmeticIndependent.splitFactors
  apply compareFactors
  · intros; rfl
  · exact Nat.lt_succ_self _

private theorem timesAssoc (a b c : Nat) : (a*b)*c = a*(b*c) := by
  induction c with
  | zero => rfl
  | succ c ih => rw [Nat.mul_succ,Nat.mul_succ b,ih,Nat.mul_add]

private theorem composeDiv {a b c : Nat} (h : a ∣ b) (g : b ∣ c) : a ∣ c := by
  obtain ⟨x,rfl⟩ := h
  obtain ⟨y,rfl⟩ := g
  exact ⟨x*y,timesAssoc _ _ _⟩
private theorem multiple (d k : Nat) (hd : 0 < d) : d*k % d = 0 := by
  have sum := SFT.Host.NatFraction.remainder_add_mul_quotient (d*k) d hd
  have le : k ≤ d*k/d := by
    apply Nat.le_of_not_lt
    intro lt
    have h := Nat.mul_le_mul_left d lt
    rw [Nat.mul_succ, Nat.add_comm] at h
    have small := Nat.add_lt_add_right (Nat.mod_lt (d*k) hd) (d*(d*k/d))
    rw [sum] at small
    exact Nat.not_lt_of_ge h small
  cases e : d*k%d with
  | zero => rfl
  | succ r =>
    have inc : d*(d*k/d) < r.succ + d*(d*k/d) := Nat.lt_add_of_pos_left (Nat.succ_pos r)
    rw [e] at sum
    rw [sum] at inc
    exact False.elim (Nat.not_lt_of_ge (Nat.mul_le_mul_left d le) inc)

def IrreducibleCount (d : Nat) : Prop :=
  2 ≤ d ∧ ∀ k, 2 ≤ k → k < d → ¬ k ∣ d

private theorem trialBound (fuel n d : Nat) (hd : 2 ≤ d) (hn : 0 < n)
    (skip : ∀ k, 2 ≤ k → k < d → ¬ k ∣ n) (budget : n+(n+1-d) < fuel) :
    (trial n d hd).prod = n ∧ ∀ q ∈ trial n d hd, IrreducibleCount q := by
  induction fuel generalizing n d with
  | zero => exact False.elim (Nat.not_lt_zero _ budget)
  | succ k ih =>
    rw [trial_eq]
    by_cases large : 1 < n
    · have bound : d ≤ n := Nat.le_of_not_gt (fun lt => skip n large lt ⟨1,(Nat.mul_one n).symm⟩)
      rw [dite_eq_left large,dite_eq_left bound]
      by_cases hit : (n%d == 0) = true
      · rw [ite_eq_left hit]
        have e := Nat.eq_of_beq_eq_true hit
        have prod := exactProduct hd e
        have lift : n/d ∣ n := ⟨d,prod.symm.trans (Nat.mul_comm _ _)⟩
        obtain ⟨p,qs⟩ := ih (n/d) d hd (quotientPositive hn hd e)
          (fun i hi lt t => skip i hi lt (composeDiv t lift))
          (Nat.lt_of_lt_of_le (shrink hn hd e) (Nat.le_of_lt_succ budget))
        constructor
        · rw [List.prod_cons,p]; exact prod
        · intro q mem
          cases mem with
          | head => exact ⟨hd,fun i hi lt t => skip i hi lt (composeDiv t ⟨n/d,prod.symm⟩)⟩
          | tail _ t => exact qs _ t
      · rw [ite_eq_right hit]
        apply ih n (d+1) (Nat.le_succ_of_le hd) hn _ (Nat.lt_of_lt_of_le (advance bound) (Nat.le_of_lt_succ budget))
        intro i hi lt t
        cases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ lt) with
        | inl eq =>
          subst i
          obtain ⟨x,hx⟩ := t
          have zero := (congrArg (· % d) hx).trans (multiple d x (Nat.lt_trans Nat.zero_lt_one hd))
          exact hit (by rw [zero]; rfl)
        | inr less => exact skip i hi less t
    · rw [dite_eq_right large]
      exact ⟨Nat.le_antisymm hn (Nat.le_of_not_gt large),fun _ t => nomatch t⟩

theorem trialProduct (n d : Nat) (hd : 2 ≤ d) (hn : 0 < n)
    (skip : ∀ k, 2 ≤ k → k < d → ¬ k ∣ n) :
    (trial n d hd).prod = n ∧ ∀ q ∈ trial n d hd, IrreducibleCount q :=
  trialBound _ _ _ hd hn skip (Nat.lt_succ_self _)
theorem factorProduct (n : Nat) (hn : 0 < n) : (factors n).prod = n :=
  (trialProduct n 2 (by decide) hn (fun _ hk lt => False.elim (Nat.not_lt_of_ge hk lt))).1

theorem factorIrreducible (n : Nat) (hn : 0 < n) :
    ∀ q ∈ factors n, IrreducibleCount q :=
  (trialProduct n 2 (by decide) hn (fun _ hk lt => False.elim (Nat.not_lt_of_ge hk lt))).2

end SFT.MathematicsTranslation.Arithmetic

namespace SFT.MathematicsTranslation.Arithmetic007Execution
open Arithmetic.Entry007

def binding := binding1697
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

private def factorSteps : Nat → Nat → Nat → List Nat
  | 0, _, _ => []
  | fuel+1, n, d =>
    if n > 1 ∧ d ≤ n then
      if n % d == 0 then d :: factorSteps fuel (n/d) d else factorSteps fuel n (d+1)
    else []

private theorem factorStepsAgree (fuel n d : Nat) (hd : 2 ≤ d)
    (budget : n + (n+1-d) < fuel) :
    Arithmetic.trial n d hd = factorSteps fuel n d ∧
    ArithmeticIndependent.splitFactors n d hd = factorSteps fuel n d := by
  have primary : Arithmetic.trial n d hd = factorSteps fuel n d := by
    apply Arithmetic.compareFactors
    · intro k x y
      rw [factorSteps]
      by_cases a : 1 < x
      · rw [ite_eq_left a]
        by_cases b : y ≤ x
        · rw [ite_eq_left (And.intro a b),ite_eq_left b]
        · rw [ite_eq_right (fun h => b h.2),ite_eq_right b]
      · rw [ite_eq_right (fun h => a h.1),ite_eq_right a]
    · exact budget
  exact ⟨primary,(Arithmetic.factorAgreement n d hd).symm.trans primary⟩

private def factorsForReduction (n : Nat) := factorSteps (n+(n+1-2)+1) n 2

private theorem primaryReduction (n : Nat) : Arithmetic.factors n = factorsForReduction n :=
  (factorStepsAgree _ n 2 (by decide) (Nat.lt_succ_self _)).1

private theorem independentReduction (n : Nat) :
    ArithmeticIndependent.splitFactors n 2 (by decide) = factorsForReduction n :=
  (factorStepsAgree _ n 2 (by decide) (Nat.lt_succ_self _)).2

theorem independentObservation : ArithmeticIndependent.witness 7 = true := by
  decide +kernel

theorem exactObservation : observed = true := by
  decide +kernel

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by
  decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carrier","generated-positive-finite-carrier"), ("relation","least-divisor-prime-factor-trace"), ("identity","canonical-held-identity"), ("enumeration","complete-declared-census"), ("proof","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Arithmetic.dimensions]
    refine Admitted.step (c := ⟨"generated-positive-finite-carrier",true,"The carrier is a complete positive finite Fold trace."⟩) rfl ?_
    refine Admitted.step (c := ⟨"least-divisor-prime-factor-trace",true,"The relation is reconstructed from complete generated incidences."⟩) rfl ?_
    refine Admitted.step (c := ⟨"canonical-held-identity",true,"Canonical form and every held orientation are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every candidate in the declared positive-finite grammar is enumerated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The dependency trace reaches the premise-free root and forces forward."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observations open only after the value-free registry."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"Base and successor preserve the law at every supplied finite depth."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"The dated family is complete and open only to lawful versioned extension."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Arithmetic007Execution
