import SFT.MathematicsTranslation.CombOperations
import SFT.MathematicsTranslation.CombIndependent

namespace SFT.MathematicsTranslation.Comb.RamseyCertificate
private abbrev Triple := Nat × Nat × Nat

-- Edge indices follow the two-element choices of vertices 0 through 5.
private def triangles : List Triple := [
  (0,1,5), (0,2,6), (0,3,7), (0,4,8), (1,2,9), (1,3,10), (1,4,11), (2,3,12), (2,4,13), (3,4,14), (5,6,9), (5,7,10), (5,8,11), (6,7,12), (6,8,13), (7,8,14), (9,10,12), (9,11,13), (10,11,14), (12,13,14)]

private def sameThree (a b c : Bool) := (a == b) && (a == c)
private def holds (f : Nat → Bool) (t : Triple) := sameThree (f t.1) (f t.2.1) (f t.2.2)

private theorem fourFaces (s a b c : Bool) :
    sameThree s s a = true ∨ sameThree s s b = true ∨ sameThree s s c = true ∨
    sameThree a b c = true := by
  cases s <;> cases a <;> cases b <;> cases c <;> decide

private def covered (f : Nat → Bool) := ∃ t ∈ triangles, holds f t = true

private theorem atVertex (f : Nat → Bool) (i j k ij ik jk : Nat)
    (spokes : f i = f j ∧ f i = f k)
    (m₁ : (i,j,ij) ∈ triangles) (m₂ : (i,k,ik) ∈ triangles)
    (m₃ : (j,k,jk) ∈ triangles) (m₄ : (ij,ik,jk) ∈ triangles) : covered f := by
  rcases fourFaces (f i) (f ij) (f ik) (f jk) with h | h | h | h
  · exact ⟨_,m₁,by simpa only [holds, ← spokes.1] using h⟩
  · exact ⟨_,m₂,by simpa only [holds, ← spokes.2] using h⟩
  · exact ⟨_,m₃,by simpa only [holds, ← spokes.1, ← spokes.2] using h⟩
  · exact ⟨_,m₄,h⟩

private theorem everyColouring (f : Nat → Bool) : covered f := by
  have pigeon : ∀ a b c d e : Bool, (a = b ∧ a = c) ∨ (a = b ∧ a = d) ∨ (a = b ∧ a = e) ∨ (a = c ∧ a = d) ∨ (a = c ∧ a = e) ∨ (a = d ∧ a = e) ∨ (b = c ∧ b = d) ∨ (b = c ∧ b = e) ∨ (b = d ∧ b = e) ∨ (c = d ∧ c = e) := by decide +kernel
  rcases pigeon (f 0) (f 1) (f 2) (f 3) (f 4) with h | h | h | h | h | h | h | h | h | h
  · exact atVertex f 0 1 2 5 6 9 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 0 1 3 5 7 10 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 0 1 4 5 8 11 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 0 2 3 6 7 12 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 0 2 4 6 8 13 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 0 3 4 7 8 14 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 1 2 3 9 10 12 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 1 2 4 9 11 13 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 1 3 4 10 11 14 h (by decide) (by decide) (by decide) (by decide)
  · exact atVertex f 2 3 4 12 13 14 h (by decide) (by decide) (by decide) (by decide)

private def reply {α : Type} [BEq α] (a b c : α) :=
  let values := [some a,some b,some c]
  values.all Option.isSome && values.eraseDups.length == 1

private theorem boolReply (a b c : Bool) : reply a b c = sameThree a b c := by
  cases a <;> cases b <;> cases c <;> decide
private theorem natReply (a b c : Bool) : reply a.toNat b.toNat c.toNat = sameThree a b c := by
  cases a <;> cases b <;> cases c <;> decide
private theorem modBit (m i : Nat) : m / 2^i % 2 = (m.testBit i).toNat := by
  rw [Nat.testBit_eq_decide_div_mod_eq]
  have h := Nat.mod_lt (m/2^i) (by decide : 0 < 2)
  by_cases eq : m/2^i%2 = 1
  · simp [eq]
  · have zero : m/2^i%2 = 0 := by omega
    simp [zero]

theorem primaryRamsey : ramseyK6 = true := by
  apply List.all_eq_true.mpr
  intro m _
  obtain ⟨t, ht, mono⟩ := everyColouring (CombEnumeration.maskBit m)
  simp only [triangles, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · apply List.any_eq_true.mpr
    refine ⟨[0,1,2], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 0) ((CombEnumeration.maskBit m) 1) ((CombEnumeration.maskBit m) 5)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,1,3], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 0) ((CombEnumeration.maskBit m) 2) ((CombEnumeration.maskBit m) 6)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,1,4], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 0) ((CombEnumeration.maskBit m) 3) ((CombEnumeration.maskBit m) 7)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,1,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 0) ((CombEnumeration.maskBit m) 4) ((CombEnumeration.maskBit m) 8)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,2,3], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 1) ((CombEnumeration.maskBit m) 2) ((CombEnumeration.maskBit m) 9)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,2,4], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 1) ((CombEnumeration.maskBit m) 3) ((CombEnumeration.maskBit m) 10)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,2,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 1) ((CombEnumeration.maskBit m) 4) ((CombEnumeration.maskBit m) 11)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,3,4], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 2) ((CombEnumeration.maskBit m) 3) ((CombEnumeration.maskBit m) 12)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,3,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 2) ((CombEnumeration.maskBit m) 4) ((CombEnumeration.maskBit m) 13)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,4,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 3) ((CombEnumeration.maskBit m) 4) ((CombEnumeration.maskBit m) 14)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,2,3], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 5) ((CombEnumeration.maskBit m) 6) ((CombEnumeration.maskBit m) 9)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,2,4], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 5) ((CombEnumeration.maskBit m) 7) ((CombEnumeration.maskBit m) 10)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,2,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 5) ((CombEnumeration.maskBit m) 8) ((CombEnumeration.maskBit m) 11)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,3,4], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 6) ((CombEnumeration.maskBit m) 7) ((CombEnumeration.maskBit m) 12)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,3,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 6) ((CombEnumeration.maskBit m) 8) ((CombEnumeration.maskBit m) 13)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,4,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 7) ((CombEnumeration.maskBit m) 8) ((CombEnumeration.maskBit m) 14)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[2,3,4], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 9) ((CombEnumeration.maskBit m) 10) ((CombEnumeration.maskBit m) 12)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[2,3,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 9) ((CombEnumeration.maskBit m) 11) ((CombEnumeration.maskBit m) 13)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[2,4,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 10) ((CombEnumeration.maskBit m) 11) ((CombEnumeration.maskBit m) 14)).trans mono
  · apply List.any_eq_true.mpr
    refine ⟨[3,4,5], by decide +kernel, ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 12) ((CombEnumeration.maskBit m) 13) ((CombEnumeration.maskBit m) 14)).trans mono

theorem independentRamsey : CombIndependent.ramsey = true := by
  apply List.all_eq_true.mpr
  intro m _
  obtain ⟨t, ht, mono⟩ := everyColouring m.testBit
  simp only [triangles, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · apply List.any_eq_true.mpr
    refine ⟨[0,1,2], by decide +kernel, ?_⟩
    change reply (m / 2^0 % 2) (m / 2^1 % 2) (m / 2^5 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,1,3], by decide +kernel, ?_⟩
    change reply (m / 2^0 % 2) (m / 2^2 % 2) (m / 2^6 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,1,4], by decide +kernel, ?_⟩
    change reply (m / 2^0 % 2) (m / 2^3 % 2) (m / 2^7 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,1,5], by decide +kernel, ?_⟩
    change reply (m / 2^0 % 2) (m / 2^4 % 2) (m / 2^8 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,2,3], by decide +kernel, ?_⟩
    change reply (m / 2^1 % 2) (m / 2^2 % 2) (m / 2^9 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,2,4], by decide +kernel, ?_⟩
    change reply (m / 2^1 % 2) (m / 2^3 % 2) (m / 2^10 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,2,5], by decide +kernel, ?_⟩
    change reply (m / 2^1 % 2) (m / 2^4 % 2) (m / 2^11 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,3,4], by decide +kernel, ?_⟩
    change reply (m / 2^2 % 2) (m / 2^3 % 2) (m / 2^12 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,3,5], by decide +kernel, ?_⟩
    change reply (m / 2^2 % 2) (m / 2^4 % 2) (m / 2^13 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[0,4,5], by decide +kernel, ?_⟩
    change reply (m / 2^3 % 2) (m / 2^4 % 2) (m / 2^14 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,2,3], by decide +kernel, ?_⟩
    change reply (m / 2^5 % 2) (m / 2^6 % 2) (m / 2^9 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,2,4], by decide +kernel, ?_⟩
    change reply (m / 2^5 % 2) (m / 2^7 % 2) (m / 2^10 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,2,5], by decide +kernel, ?_⟩
    change reply (m / 2^5 % 2) (m / 2^8 % 2) (m / 2^11 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,3,4], by decide +kernel, ?_⟩
    change reply (m / 2^6 % 2) (m / 2^7 % 2) (m / 2^12 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,3,5], by decide +kernel, ?_⟩
    change reply (m / 2^6 % 2) (m / 2^8 % 2) (m / 2^13 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[1,4,5], by decide +kernel, ?_⟩
    change reply (m / 2^7 % 2) (m / 2^8 % 2) (m / 2^14 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[2,3,4], by decide +kernel, ?_⟩
    change reply (m / 2^9 % 2) (m / 2^10 % 2) (m / 2^12 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[2,3,5], by decide +kernel, ?_⟩
    change reply (m / 2^9 % 2) (m / 2^11 % 2) (m / 2^13 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[2,4,5], by decide +kernel, ?_⟩
    change reply (m / 2^10 % 2) (m / 2^11 % 2) (m / 2^14 % 2) = true
    simp only [modBit, natReply]
    exact mono
  · apply List.any_eq_true.mpr
    refine ⟨[3,4,5], by decide +kernel, ?_⟩
    change reply (m / 2^12 % 2) (m / 2^13 % 2) (m / 2^14 % 2) = true
    simp only [modBit, natReply]
    exact mono
end SFT.MathematicsTranslation.Comb.RamseyCertificate

