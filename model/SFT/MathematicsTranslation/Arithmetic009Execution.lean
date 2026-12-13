import SFT.MathematicsTranslation.Arithmetic009
import SFT.MathematicsTranslation.Binding1699
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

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

def restorePair (q : Nat) (tail : Nat × Nat) : Nat × Nat :=
  (tail.2 + tail.1 * q, tail.1)

theorem quotientReconstruction (a b : Nat) :
    (continuedFraction a b).foldr restorePair (Nat.gcd a b,0) = (a,b) := by
  induction b using Nat.strongRecOn generalizing a with
  | ind b ih =>
    by_cases hz : b = 0
    · subst b
      rw [continuedFraction_unfold]
      simp
    · have smaller := Nat.mod_lt a (Nat.pos_of_ne_zero hz)
      have g : Nat.gcd a b = Nat.gcd b (a%b) := by
        rw [Nat.gcd_comm a b, Nat.gcd_rec b a, Nat.gcd_comm (a%b) b]
      rw [continuedFraction_unfold, dif_neg hz, List.foldr_cons, g, ih (a%b) smaller b]
      exact Prod.ext (Nat.mod_add_div a b) rfl
end SFT.MathematicsTranslation.Arithmetic

namespace SFT.MathematicsTranslation.Arithmetic
theorem quotientListAgreement (a b : Nat) :
    continuedFraction a b = ArithmeticIndependent.cf a b := by
  induction b using Nat.strongRecOn generalizing a with
  | ind b ih =>
    rw [continuedFraction_unfold, ArithmeticIndependent.cf]
    by_cases hz : b = 0
    · simp [hz]
    · have divIdentity := Nat.mod_add_div' a b
      have remainder : a - a/b*b = a%b := by omega
      simp only [dif_neg hz, remainder]
      exact congrArg (List.cons (a/b)) (ih (a%b) (Nat.mod_lt a (Nat.pos_of_ne_zero hz)) b)
end SFT.MathematicsTranslation.Arithmetic
