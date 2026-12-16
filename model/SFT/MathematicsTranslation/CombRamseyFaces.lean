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
  · exact atVertex f 0 1 2 5 6 9 h (.head _) (.tail _ (.head _)) (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))
  · exact atVertex f 0 1 3 5 7 10 h (.head _) (.tail _ (.tail _ (.head _))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))
  · exact atVertex f 0 1 4 5 8 11 h (.head _) (.tail _ (.tail _ (.tail _ (.head _)))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))
  · exact atVertex f 0 2 3 6 7 12 h (.tail _ (.head _)) (.tail _ (.tail _ (.head _))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))
  · exact atVertex f 0 2 4 6 8 13 h (.tail _ (.head _)) (.tail _ (.tail _ (.tail _ (.head _)))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))
  · exact atVertex f 0 3 4 7 8 14 h (.tail _ (.tail _ (.head _))) (.tail _ (.tail _ (.tail _ (.head _)))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))
  · exact atVertex f 1 2 3 9 10 12 h (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))))
  · exact atVertex f 1 2 4 9 11 13 h (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))))
  · exact atVertex f 1 3 4 10 11 14 h (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))))))
  · exact atVertex f 2 3 4 12 13 14 h (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))) (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))))))

private def reply {α : Type} [BEq α] (a b c : α) :=
  let values := [some a,some b,some c]
  values.all Option.isSome && values.eraseDups.length == 1

private theorem boolReply (a b c : Bool) : reply a b c = sameThree a b c := by
  cases a <;> cases b <;> cases c <;> decide
private theorem natReply (a b c : Bool) : reply a.toNat b.toNat c.toNat = sameThree a b c := by
  cases a <;> cases b <;> cases c <;> decide
private def bit (m i : Nat) := decide (m / 2^i % 2 = 1)
private theorem modBit (m i : Nat) : m / 2^i % 2 = (bit m i).toNat := by
  unfold bit
  generalize hx : m / 2^i % 2 = x
  have h := Nat.mod_lt (m/2^i) (by decide : 0 < 2)
  rw [hx] at h
  cases x with
  | zero => rfl
  | succ x =>
    cases x with
    | zero => rfl
    | succ x => exact False.elim (Nat.not_lt_of_ge (Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le x))) h)

private theorem checkAll {α : Type} {xs : List α} {f : α → Bool}
    (h : ∀ x, f x = true) : xs.all f = true := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (f x && xs.all f) = true
    rw [h,ih]; rfl

private theorem checkAny {α : Type} {xs : List α} {f : α → Bool}
    (h : ∃ x ∈ xs, f x = true) : xs.any f = true := by
  obtain ⟨x,hx,yes⟩ := h
  induction hx with
  | head xs =>
    change (f x || xs.any f) = true
    rw [yes]; rfl
  | @tail y ys _ ih =>
    change (f y || ys.any f) = true
    rw [ih]; cases f y <;> rfl

theorem primaryRamsey : ramseyK6 = true := by
  apply checkAll
  intro m
  obtain ⟨t, ht, mono⟩ := everyColouring (CombEnumeration.maskBit m)
  change t ∈ [(0,1,5),(0,2,6),(0,3,7),(0,4,8),(1,2,9),(1,3,10),(1,4,11),(2,3,12),(2,4,13),(3,4,14),(5,6,9),(5,7,10),(5,8,11),(6,7,12),(6,8,13),(7,8,14),(9,10,12),(9,11,13),(10,11,14),(12,13,14)] at ht
  repeat' rcases ht with _ | ⟨_, ht⟩
  · apply checkAny
    refine ⟨[0,1,2], (.head _), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 0) ((CombEnumeration.maskBit m) 1) ((CombEnumeration.maskBit m) 5)).trans mono
  · apply checkAny
    refine ⟨[0,1,3], (.tail _ (.head _)), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 0) ((CombEnumeration.maskBit m) 2) ((CombEnumeration.maskBit m) 6)).trans mono
  · apply checkAny
    refine ⟨[0,1,4], (.tail _ (.tail _ (.head _))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 0) ((CombEnumeration.maskBit m) 3) ((CombEnumeration.maskBit m) 7)).trans mono
  · apply checkAny
    refine ⟨[0,1,5], (.tail _ (.tail _ (.tail _ (.head _)))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 0) ((CombEnumeration.maskBit m) 4) ((CombEnumeration.maskBit m) 8)).trans mono
  · apply checkAny
    refine ⟨[0,2,3], (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 1) ((CombEnumeration.maskBit m) 2) ((CombEnumeration.maskBit m) 9)).trans mono
  · apply checkAny
    refine ⟨[0,2,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 1) ((CombEnumeration.maskBit m) 3) ((CombEnumeration.maskBit m) 10)).trans mono
  · apply checkAny
    refine ⟨[0,2,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 1) ((CombEnumeration.maskBit m) 4) ((CombEnumeration.maskBit m) 11)).trans mono
  · apply checkAny
    refine ⟨[0,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 2) ((CombEnumeration.maskBit m) 3) ((CombEnumeration.maskBit m) 12)).trans mono
  · apply checkAny
    refine ⟨[0,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 2) ((CombEnumeration.maskBit m) 4) ((CombEnumeration.maskBit m) 13)).trans mono
  · apply checkAny
    refine ⟨[0,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 3) ((CombEnumeration.maskBit m) 4) ((CombEnumeration.maskBit m) 14)).trans mono
  · apply checkAny
    refine ⟨[1,2,3], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 5) ((CombEnumeration.maskBit m) 6) ((CombEnumeration.maskBit m) 9)).trans mono
  · apply checkAny
    refine ⟨[1,2,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 5) ((CombEnumeration.maskBit m) 7) ((CombEnumeration.maskBit m) 10)).trans mono
  · apply checkAny
    refine ⟨[1,2,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 5) ((CombEnumeration.maskBit m) 8) ((CombEnumeration.maskBit m) 11)).trans mono
  · apply checkAny
    refine ⟨[1,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 6) ((CombEnumeration.maskBit m) 7) ((CombEnumeration.maskBit m) 12)).trans mono
  · apply checkAny
    refine ⟨[1,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 6) ((CombEnumeration.maskBit m) 8) ((CombEnumeration.maskBit m) 13)).trans mono
  · apply checkAny
    refine ⟨[1,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 7) ((CombEnumeration.maskBit m) 8) ((CombEnumeration.maskBit m) 14)).trans mono
  · apply checkAny
    refine ⟨[2,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 9) ((CombEnumeration.maskBit m) 10) ((CombEnumeration.maskBit m) 12)).trans mono
  · apply checkAny
    refine ⟨[2,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 9) ((CombEnumeration.maskBit m) 11) ((CombEnumeration.maskBit m) 13)).trans mono
  · apply checkAny
    refine ⟨[2,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 10) ((CombEnumeration.maskBit m) 11) ((CombEnumeration.maskBit m) 14)).trans mono
  · apply checkAny
    refine ⟨[3,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))))))), ?_⟩
    exact (boolReply ((CombEnumeration.maskBit m) 12) ((CombEnumeration.maskBit m) 13) ((CombEnumeration.maskBit m) 14)).trans mono

theorem independentRamsey : CombIndependent.ramsey = true := by
  apply checkAll
  intro m
  obtain ⟨t, ht, mono⟩ := everyColouring (bit m)
  change t ∈ [(0,1,5),(0,2,6),(0,3,7),(0,4,8),(1,2,9),(1,3,10),(1,4,11),(2,3,12),(2,4,13),(3,4,14),(5,6,9),(5,7,10),(5,8,11),(6,7,12),(6,8,13),(7,8,14),(9,10,12),(9,11,13),(10,11,14),(12,13,14)] at ht
  repeat' rcases ht with _ | ⟨_, ht⟩
  · apply checkAny
    refine ⟨[0,1,2], (.head _), ?_⟩
    change reply (m / 2^0 % 2) (m / 2^1 % 2) (m / 2^5 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,1,3], (.tail _ (.head _)), ?_⟩
    change reply (m / 2^0 % 2) (m / 2^2 % 2) (m / 2^6 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,1,4], (.tail _ (.tail _ (.head _))), ?_⟩
    change reply (m / 2^0 % 2) (m / 2^3 % 2) (m / 2^7 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,1,5], (.tail _ (.tail _ (.tail _ (.head _)))), ?_⟩
    change reply (m / 2^0 % 2) (m / 2^4 % 2) (m / 2^8 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,2,3], (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))), ?_⟩
    change reply (m / 2^1 % 2) (m / 2^2 % 2) (m / 2^9 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,2,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))), ?_⟩
    change reply (m / 2^1 % 2) (m / 2^3 % 2) (m / 2^10 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,2,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))), ?_⟩
    change reply (m / 2^1 % 2) (m / 2^4 % 2) (m / 2^11 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))), ?_⟩
    change reply (m / 2^2 % 2) (m / 2^3 % 2) (m / 2^12 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))), ?_⟩
    change reply (m / 2^2 % 2) (m / 2^4 % 2) (m / 2^13 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[0,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))), ?_⟩
    change reply (m / 2^3 % 2) (m / 2^4 % 2) (m / 2^14 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[1,2,3], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))), ?_⟩
    change reply (m / 2^5 % 2) (m / 2^6 % 2) (m / 2^9 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[1,2,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))), ?_⟩
    change reply (m / 2^5 % 2) (m / 2^7 % 2) (m / 2^10 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[1,2,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))), ?_⟩
    change reply (m / 2^5 % 2) (m / 2^8 % 2) (m / 2^11 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[1,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))), ?_⟩
    change reply (m / 2^6 % 2) (m / 2^7 % 2) (m / 2^12 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[1,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))), ?_⟩
    change reply (m / 2^6 % 2) (m / 2^8 % 2) (m / 2^13 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[1,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))), ?_⟩
    change reply (m / 2^7 % 2) (m / 2^8 % 2) (m / 2^14 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[2,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))), ?_⟩
    change reply (m / 2^9 % 2) (m / 2^10 % 2) (m / 2^12 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[2,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))))), ?_⟩
    change reply (m / 2^9 % 2) (m / 2^11 % 2) (m / 2^13 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[2,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))))), ?_⟩
    change reply (m / 2^10 % 2) (m / 2^11 % 2) (m / 2^14 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
  · apply checkAny
    refine ⟨[3,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))))))), ?_⟩
    change reply (m / 2^12 % 2) (m / 2^13 % 2) (m / 2^14 % 2) = true
    rw [modBit, modBit, modBit, natReply]
    exact mono
end SFT.MathematicsTranslation.Comb.RamseyCertificate

