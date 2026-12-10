import SFT.Historical.LoopReturn
namespace HistoricalLoop
private theorem squareExpand (n : Nat) : n^2=n*n := by
 rw [Nat.pow_succ,Nat.pow_succ,Nat.pow_zero,Nat.one_mul]
private theorem distribute (a b c : Nat) : (a+b)*c=a*c+b*c := by
 rw [Nat.mul_comm (a+b),Nat.mul_add,Nat.mul_comm c a,Nat.mul_comm c b]
private theorem associate (a b c : Nat) : a*b*c=a*(b*c) := by
 induction c with
 | zero => rw [Nat.mul_zero,Nat.mul_zero,Nat.mul_zero]
 | succ c ih => rw [Nat.mul_succ,Nat.mul_succ,Nat.mul_add,ih]

-- At term n the unused part of the bound is at least 1/n.
-- t is an exact numerator for that reserve in the unreduced denominator.
def reserve (n : Nat) (q : Q) : Prop :=
 ∃ t : Nat, 0<t ∧ q.2=t*n ∧ q.1+t ≤ 2*q.2

theorem stepBudget (n : Nat) : n+n*(n+1) ≤ (n+1)^2 := by
 rw [squareExpand, distribute, Nat.one_mul, Nat.add_comm n (n*(n+1))]
 exact Nat.add_le_add_left (Nat.le_succ n) _

theorem extendReserve (n : Nat) (hn : 0<n) (q : Q) (h : reserve n q) :
 reserve (n+1) (add q (1,(n+1)^2)) := by
 obtain ⟨t,ht,hd,hb⟩ := h
 have pos : 0<q.2 := hd.symm ▸ Nat.mul_pos ht hn
 refine ⟨q.2*(n+1),Nat.mul_pos pos (Nat.succ_pos n),?_,?_⟩
 · change q.2*(n+1)^2=q.2*(n+1)*(n+1)
   rw [squareExpand,associate]
 · change q.1*(n+1)^2+1*q.2+q.2*(n+1) ≤ 2*(q.2*(n+1)^2)
   have e : q.2+q.2*(n+1) ≤ t*(n+1)^2 := by
     rw [hd,associate,←Nat.mul_add]
     exact Nat.mul_le_mul_left t (stepBudget n)
   have f := Nat.mul_le_mul_right ((n+1)^2) hb
   rw [distribute,associate 2] at f
   rw [Nat.one_mul,Nat.add_assoc]
   exact Nat.le_trans (Nat.add_le_add_left e _) f

theorem allReserves (n : Nat) : reserve (n+1) (squares (n+1)) := by
 induction n with
 | zero => exact ⟨1,by decide,rfl,by decide⟩
 | succ n ih => exact extendReserve (n+1) (Nat.succ_pos n) _ ih

theorem everyPositiveDepth (n : Nat) : ltQ (squares (n+1)) (2,1) := by
 obtain ⟨t,ht,hd,hb⟩ := allReserves n
 have pos : 0<(squares (n+1)).2 := hd.symm ▸ Nat.mul_pos ht (Nat.succ_pos n)
 refine ⟨pos,Nat.zero_lt_succ 0,?_⟩
 change (squares (n+1)).1*1 < 2*(squares (n+1)).2
 rw [Nat.mul_one]
 exact Nat.lt_of_lt_of_le (Nat.lt_add_of_pos_right ht) hb
end HistoricalLoop
