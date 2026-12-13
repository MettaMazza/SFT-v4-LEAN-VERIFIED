import SFT.MathematicsTranslation.CombExtremalFamilies

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation.CombEnumeration

theorem memberAtBit {α : Type} (xs : List α) (unique : xs.Nodup) (m i : Nat) (hi : i < xs.length) :
    xs[i] ∈ selected xs m ↔ m.testBit i = true := by
  rw [Nat.testBit_eq_decide_div_mod_eq, ← Nat.shiftRight_eq_div_pow]
  unfold selected
  constructor
  · intro h
    obtain ⟨⟨x,j⟩,mem,eq⟩ := List.mem_map.mp h
    obtain ⟨inList,bit⟩ := List.mem_filter.mp mem
    obtain ⟨hj,atJ⟩ := List.mem_zipIdx' inList
    have same : i = j := unique.getElem_inj.mp (eq.symm.trans atJ)
    subst j
    exact bit
  · intro bit
    apply List.mem_map.mpr
    exact ⟨(xs[i],i),List.mem_filter.mpr ⟨List.mk_mem_zipIdx_iff_getElem?.mpr (by simp [hi]),bit⟩,rfl⟩

theorem boundedMaskInjective {α : Type} (xs : List α) (unique : xs.Nodup) (m n : Nat)
    (hm : m < 2^xs.length) (hn : n < 2^xs.length) (eq : selected xs m = selected xs n) : m = n := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < xs.length
  · have h := (memberAtBit xs unique m i hi).symm.trans (show xs[i] ∈ selected xs m ↔ xs[i] ∈ selected xs n by rw [eq])
    have iffBits := h.trans (memberAtBit xs unique n i hi)
    cases a : m.testBit i <;> cases b : n.testBit i <;> simp_all
  · have power : 2^xs.length ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hm power), Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hn power)]

theorem onlyRetainedMask (m : Nat) (h : m ∈ maximalMasks) : m = 2016 :=
  boundedMaskInjective fourLabelSubsets (by decide +kernel) m 2016
    ((maximalMasks_exact _).1 h).1 (by decide +kernel)
    ((retainedFamilyUnique _ h).trans (retainedFamilyUnique _ middleLayerRetained).symm)

end SFT.Translation1750.ExtremalSetReview
