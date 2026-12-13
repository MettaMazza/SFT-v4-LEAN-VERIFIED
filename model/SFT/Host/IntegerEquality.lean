namespace SFT.Host.IntegerEquality

scoped instance equal : BEq Int := ⟨fun a b => decide (a = b)⟩
scoped instance lawful : LawfulBEq Int where
 eq_of_beq := of_decide_eq_true
 rfl := decide_eq_true rfl

private abbrev D := Int.subNatNat
private theorem up (p q : Nat) : D (p+1) (q+1) = D p q := by
 unfold D Int.subNatNat
 rw [Nat.succ_sub_succ_eq_sub,Nat.succ_sub_succ_eq_sub]
private theorem bump (p q k : Nat) : D (p+k) (q+k) = D p q := by
 induction k with
 | zero => rfl
 | succ k ih => exact (up _ _).trans ih
private theorem positive (p : Nat) : D p 0 = .ofNat p := by
 unfold D Int.subNatNat
 rw [Nat.zero_sub]
 rfl
private theorem negative (q : Nat) : D 0 (q+1) = .negSucc q := rfl
private theorem reduce (motive : Nat → Nat → Prop) (pos : ∀ p, motive p 0)
 (neg : ∀ q, motive 0 (q+1)) (both : ∀ p q, motive p q → motive (p+1) (q+1))
 (p q : Nat) : motive p q := by
 induction p generalizing q with
 | zero => cases q with | zero => exact pos _ | succ q => exact neg _
 | succ p ih => cases q with | zero => exact pos _ | succ q => exact both _ _ (ih _)
private theorem sum (p q r s : Nat) : D p q + D r s = D (p+r) (q+s) := by
 apply reduce (fun r s => D p q + D r s = D (p+r) (q+s)) _ _ _ r s
 · intro r
   apply reduce (fun p q => D p q + D r 0 = D (p+r) (q+0)) _ _ _ p q
   · intro p; rw [positive,positive,positive]; rfl
   · intro q; rw [negative,positive,Nat.zero_add]; rfl
   · intro p q ih
     rw [up, Nat.succ_add, Nat.succ_add, up]
     exact ih
 · intro s
   apply reduce (fun p q => D p q + D 0 (s+1) = D (p+0) (q+(s+1))) _ _ _ p q
   · intro p; rw [positive,negative,Nat.zero_add]; rfl
   · intro q
     rw [negative,negative]
     change Int.negSucc (q+s+1) = D 0 ((q+1)+(s+1))
     rw [Nat.succ_add, Nat.add_succ]; rfl
   · intro p q ih
     rw [up,Nat.succ_add,Nat.succ_add,up]
     exact ih
 · intro r s ih
   rw [up,Nat.add_succ,Nat.add_succ,up]
   exact ih
private theorem minus (p q : Nat) : -(D p q) = D q p := by
 apply reduce (fun p q => -(D p q) = D q p) _ _ _ p q
 · intro p; cases p with
   | zero => rfl
   | succ p => rw [positive,negative]; rfl
 · intro q; rw [negative,positive]; rfl
 · intro p q ih; rw [up,up]; exact ih
private def pos : Int → Nat | .ofNat n => n | .negSucc _ => 0
private def neg : Int → Nat | .ofNat _ => 0 | .negSucc n => n+1
private theorem parts (x : Int) : D (pos x) (neg x) = x := by
 cases x with
 | ofNat p => exact positive p
 | negSucc q => exact negative q
private theorem interchange (a b c d : Nat) : (a+b)+(c+d) = (a+c)+(b+d) := by
 rw [Nat.add_assoc,Nat.add_assoc,Nat.add_left_comm b c d]
theorem shiftCancel (x t y : Int) : (x+t)-(y+t) = x-y := by
 conv => lhs; rw [← parts x, ← parts y, ← parts t]
 conv => rhs; rw [← parts x, ← parts y]
 change (_ + _) + -(_ + _) = _ + -_
 rw [sum,sum,minus,sum,minus,sum]
 rw [interchange (pos x) (pos t) (neg y) (neg t),
     interchange (neg x) (neg t) (pos y) (pos t),Nat.add_comm (neg t) (pos t),bump]
theorem shiftLe (x y t : Int) : x+t ≤ y+t ↔ x ≤ y := by
 change Int.NonNeg ((y+t)-(x+t)) ↔ Int.NonNeg (y-x)
 rw [shiftCancel]

theorem balance (p q r s : Nat) (h : p+s = r+q) : D p q = D r s := by
 calc
  D p q = D (p+s) (q+s) := (bump _ _ _).symm
  _ = D (r+q) (s+q) := by rw [h,Nat.add_comm q s]
  _ = D r s := bump _ _ _
private theorem negativeNat (p : Nat) : D 0 p = Int.negOfNat p := by cases p <;> rfl
theorem times (p q r s : Nat) : D p q * D r s = D (p*r+q*s) (p*s+q*r) := by
 let R := fun p q r s => D p q * D r s = D (p*r+q*s) (p*s+q*r)
 have first (p q r s : Nat) (h : R p q r s) : R (p+1) (q+1) r s := by
   unfold R at *
   rw [up,h]
   apply balance
   simp only [Nat.succ_mul]
   conv => lhs; simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
   conv => rhs; simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
 have second (p q r s : Nat) (h : R p q r s) : R p q (r+1) (s+1) := by
   unfold R at *
   rw [up,h]
   apply balance
   simp only [Nat.mul_succ]
   conv => lhs; simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
   conv => rhs; simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
 apply reduce (fun p q => R p q r s) _ _ (fun p q => first p q r s) p q
 · intro p
   apply reduce (R p 0) _ _ (second p 0) r s
   · intro r
     unfold R
     rw [positive,positive,Nat.zero_mul,Nat.zero_mul,Nat.mul_zero,positive]
     rfl
   · intro s
     unfold R
     rw [positive,negative,Nat.zero_mul,Nat.mul_zero,Nat.zero_mul,negativeNat]
     rfl
 · intro q
   apply reduce (R 0 (q+1)) _ _ (second 0 (q+1)) r s
   · intro r
     unfold R
     rw [negative,positive,Nat.zero_mul,Nat.zero_mul,Nat.mul_zero,Nat.zero_add,negativeNat,Nat.zero_add]
     rfl
   · intro s
     unfold R
     rw [negative,negative,Nat.zero_mul,Nat.zero_mul,Nat.mul_zero,Nat.zero_add,positive]
     rfl
theorem differenceCases (motive : Int → Prop) (h : ∀ p q, motive (D p q)) (x : Int) :
    motive x := parts x ▸ h (pos x) (neg x)
theorem addParts (p q r s : Nat) : Int.subNatNat p q + Int.subNatNat r s = Int.subNatNat (p+r) (q+s) := sum _ _ _ _
theorem subtractParts (p q r s : Nat) : Int.subNatNat p q - Int.subNatNat r s = Int.subNatNat (p+s) (q+r) := by
 change D p q + -(D r s) = _
 rw [minus,sum]

end SFT.Host.IntegerEquality

#print axioms SFT.Host.IntegerEquality.equal
#print axioms SFT.Host.IntegerEquality.lawful
