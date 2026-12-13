import SFT.MathematicsTranslation.Arithmetic007
import SFT.MathematicsTranslation.Binding1697
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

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
  induction fuel generalizing n d with
  | zero => omega
  | succ fuel ih =>
    rw [Arithmetic.trial_eq, ArithmeticIndependent.splitFactors, factorSteps]
    by_cases hn : 1 < n
    · by_cases bound : d ≤ n
      · simp only [hn, bound, dite_true, and_self, if_true]
        by_cases h : (n % d == 0) = true
        · have smaller := Nat.div_lt_self (show 0 < n by omega) (show 1 < d by omega)
          obtain ⟨a,b⟩ := ih (n/d) d hd (by omega)
          simp [h,a,b]
        · obtain ⟨a,b⟩ := ih n (d+1) (by omega) (by omega)
          simp [h,a,b]
      · simp [hn,bound]
    · simp [hn]

private def factorsForReduction (n : Nat) := factorSteps (n+(n+1-2)+1) n 2

private theorem primaryReduction (n : Nat) : Arithmetic.factors n = factorsForReduction n :=
  (factorStepsAgree _ n 2 (by decide) (Nat.lt_succ_self _)).1

private theorem independentReduction (n : Nat) :
    ArithmeticIndependent.splitFactors n 2 (by decide) = factorsForReduction n :=
  (factorStepsAgree _ n 2 (by decide) (Nat.lt_succ_self _)).2

theorem independentObservation : ArithmeticIndependent.witness 7 = true := by
  simp only [ArithmeticIndependent.witness, independentReduction]
  decide +kernel

theorem exactObservation : observed = true := by
  simp only [observed, Arithmetic.observation007, primaryReduction]
  decide +kernel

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

namespace SFT.MathematicsTranslation.Arithmetic

def IrreducibleCount (d : Nat) : Prop :=
  2 ≤ d ∧ ∀ k, 2 ≤ k → k < d → ¬ k ∣ d

theorem trialProduct (n d : Nat) (hd : 2 ≤ d) (hn : 0 < n)
    (skip : ∀ k, 2 ≤ k → k < d → ¬ k ∣ n) :
    (trial n d hd).prod = n ∧ ∀ q ∈ trial n d hd, IrreducibleCount q := by
  by_cases large : 1 < n
  · have bound : d ≤ n := by
      by_cases h : d ≤ n
      · exact h
      · exact False.elim (skip n (by omega) (by omega) (Nat.dvd_refl n))
    rw [trial_eq, dif_pos large, dif_pos bound]
    by_cases hit : n % d = 0
    · have dvd := Nat.dvd_of_mod_eq_zero hit
      have pos : 0 < n/d := Nat.div_pos bound (by omega)
      have prior : ∀ k, 2 ≤ k → k < d → ¬ k ∣ n/d := by
        intro k hk lt divides
        exact skip k hk lt (Nat.dvd_trans divides (Nat.div_dvd_of_dvd dvd))
      obtain ⟨product,prime⟩ := trialProduct (n/d) d hd pos prior
      rw [if_pos (show (n % d == 0) = true from beq_iff_eq.mpr hit)]
      constructor
      · rw [List.prod_cons, product]
        exact Nat.mul_div_cancel' dvd
      · intro q member
        rcases List.mem_cons.mp member with eq | tail
        · subst q
          exact ⟨hd, fun k hk lt divides => skip k hk lt (Nat.dvd_trans divides dvd)⟩
        · exact prime q tail
    · have prior : ∀ k, 2 ≤ k → k < d+1 → ¬ k ∣ n := by
        intro k hk lt divides
        by_cases eq : k = d
        · subst k
          exact hit (Nat.mod_eq_zero_of_dvd divides)
        · exact skip k hk (by omega) divides
      rw [if_neg (show ¬ (n % d == 0) = true from fun h => hit (beq_iff_eq.mp h))]
      exact trialProduct n (d+1) (by omega) hn prior
  · have one : n = 1 := by omega
    rw [trial_eq, dif_neg large]
    simp [one]
termination_by (n,n+1-d)
decreasing_by
  · exact Prod.Lex.left _ _ (Nat.div_lt_self hn (by omega))
  · exact Prod.Lex.right _ (by omega)

theorem factorProduct (n : Nat) (hn : 0 < n) : (factors n).prod = n :=
  (trialProduct n 2 (by decide) hn (by intro k hk lt; omega)).1

theorem factorIrreducible (n : Nat) (hn : 0 < n) :
    ∀ q ∈ factors n, IrreducibleCount q :=
  (trialProduct n 2 (by decide) hn (by intro k hk lt; omega)).2

end SFT.MathematicsTranslation.Arithmetic
