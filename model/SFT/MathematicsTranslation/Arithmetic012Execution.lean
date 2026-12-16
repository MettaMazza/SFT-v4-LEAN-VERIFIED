import SFT.MathematicsTranslation.Arithmetic012
import SFT.MathematicsTranslation.Binding1702
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Arithmetic012Execution
open Arithmetic.Entry012

def binding := binding1702
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ArithmeticIndependent.witness 12 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-positive-finite-carrier"), ("relation","counted-prime-factor-depth"), ("identity","canonical-held-identity"), ("enumeration","complete-declared-census"), ("proof","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Arithmetic.dimensions]
    refine Admitted.step (c := ⟨"generated-positive-finite-carrier",true,"The carrier is a complete positive finite Fold trace."⟩) rfl ?_
    refine Admitted.step (c := ⟨"counted-prime-factor-depth",true,"The relation is reconstructed from complete generated incidences."⟩) rfl ?_
    refine Admitted.step (c := ⟨"canonical-held-identity",true,"Canonical form and every held orientation are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every candidate in the declared positive-finite grammar is enumerated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The dependency trace reaches the premise-free root and forces forward."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observations open only after the value-free registry."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"Base and successor preserve the law at every supplied finite depth."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"The dated family is complete and open only to lawful versioned extension."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Arithmetic012Execution

namespace SFT.MathematicsTranslation.Arithmetic

theorem valuationResidual (n p : Nat) (hn : 0 < n) (hp : 1 < p) :
    ∃ r : Nat, 0 < r ∧ r % p ≠ 0 ∧ n = p ^ valuation n p hn hp * r := by
  have assoc (a b c : Nat) : a*b*c = a*(b*c) := by
    induction c with
    | zero => rfl
    | succ c ih => exact (congrArg (· + a*b) ih).trans (Nat.mul_add a (b*c) b).symm
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n % p = 0
    · have pos := quotientPositive hn hp h
      obtain ⟨r,hr,stop,eq⟩ := ih (n/p) (exactQuotientSmaller hn hp h) pos
      refine ⟨r,hr,stop,?_⟩
      rw [valuation_unfold, dite_eq_left h, Nat.add_comm 1, Nat.pow_succ', assoc, ← eq]
      exact (exactProduct hp h).symm
    · exact ⟨n,hn,h,by rw [valuation_unfold, dite_eq_right h, Nat.pow_zero, Nat.one_mul]⟩

end SFT.MathematicsTranslation.Arithmetic

namespace SFT.MathematicsTranslation.Arithmetic
theorem valuationAgreement (n p : Nat) (hn : 0 < n) (hp : 1 < p) :
    valuation n p hn hp = ArithmeticIndependent.val n p hn hp :=
  (ArithmeticIndependent.val_agrees n p hn hp).symm
end SFT.MathematicsTranslation.Arithmetic
