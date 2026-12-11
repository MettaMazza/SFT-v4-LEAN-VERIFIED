import SFT.MathematicsTranslation.Arithmetic015
import SFT.MathematicsTranslation.Binding1705
import SFT.MathematicsTranslation.ArithmeticExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Arithmetic015Execution
open Arithmetic.Entry015

def binding := binding1705
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ArithmeticIndependent.witness 15 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-positive-finite-carrier"), ("relation","coefficient-support-composition"), ("identity","canonical-held-identity"), ("enumeration","complete-declared-census"), ("proof","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Arithmetic.dimensions]
    refine Admitted.step (c := ⟨"generated-positive-finite-carrier",true,"The carrier is a complete positive finite Fold trace."⟩) rfl ?_
    refine Admitted.step (c := ⟨"coefficient-support-composition",true,"The relation is reconstructed from complete generated incidences."⟩) rfl ?_
    refine Admitted.step (c := ⟨"canonical-held-identity",true,"Canonical form and every held orientation are explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-census",true,"Every candidate in the declared positive-finite grammar is enumerated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The dependency trace reaches the premise-free root and forces forward."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Exact observations open only after the value-free registry."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"Base and successor preserve the law at every supplied finite depth."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"The dated family is complete and open only to lawful versioned extension."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Arithmetic015Execution

namespace SFT.MathematicsTranslation.Arithmetic

theorem uniqueComplement (a n m : Nat) (ha : a ≤ n) (hm : n-a < m) :
    (List.range m).filter (fun b => a+b == n) = [n-a] := by
  induction m with
  | zero => omega
  | succ m ih =>
    rw [List.range_succ, List.filter_append]
    by_cases h : a+m = n
    · have empty : (List.range m).filter (fun b => a+b == n) = [] := by
        apply List.filter_eq_nil_iff.mpr
        intro b hb
        have lt := List.mem_range.mp hb
        simp only [beq_iff_eq]
        omega
      rw [empty, show n-a = m by omega]
      simp [h]
    · have miss : (a+m == n) = false := by simp [h]
      rw [ih (by omega)]
      simp [miss]

theorem diagonalRows (n : Nat) (xs : List Nat) (bound : ∀ a ∈ xs, a ≤ n) :
    (xs.flatMap (fun a => (List.range (n+1)).map (fun b => (a,b)))).filter
      (fun p => p.1+p.2 == n) = xs.map (fun a => (a,n-a)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := bound a (by simp)
    have rest := ih (fun b hb => bound b (by simp [hb]))
    rw [List.flatMap_cons, List.filter_append, rest, List.filter_map]
    change (((List.range (n+1)).filter (fun b => a+b == n)).map (fun b => (a,b))) ++
      xs.map (fun b => (b,n-b)) = (a :: xs).map (fun b => (b,n-b))
    rw [uniqueComplement a n (n+1) ha (by omega)]
    rfl

theorem diagonalCount (n : Nat) :
    ((pairs (n+1) (n+1)).filter (fun p => p.1+p.2 == n)).length = n+1 := by
  unfold pairs
  rw [diagonalRows n _ (by intro a ha; have := List.mem_range.mp ha; omega)]
  simp
end SFT.MathematicsTranslation.Arithmetic
