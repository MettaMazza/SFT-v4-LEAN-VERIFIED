namespace SFT.Host.NatFraction

private theorem fuelIndependent {α : Type} (measure : α → Nat)
    (step : (x : α) → ((y : α) → measure y < measure x → Nat) → Nat)
    (ext : ∀ x f g, (∀ y h, f y h = g y h) → step x f = step x g)
    (i j : Nat) (x : α) (hi : measure x < i) (hj : measure x < j) :
    WellFounded.Nat.fix.go measure step i x hi =
      WellFounded.Nat.fix.go measure step j x hj := by
 induction i generalizing j x with
 | zero => exact False.elim (Nat.not_lt_zero _ hi)
 | succ i ih =>
   cases j with
   | zero => exact False.elim (Nat.not_lt_zero _ hj)
   | succ j => exact ext x _ _ (fun y h => ih j y (Nat.lt_of_lt_of_le h (Nat.le_of_lt_succ hi)) _)

private theorem unfoldFix {α : Type} (measure : α → Nat)
    (step : (x : α) → ((y : α) → measure y < measure x → Nat) → Nat)
    (ext : ∀ x f g, (∀ y h, f y h = g y h) → step x f = step x g) (x : α) :
    WellFounded.Nat.fix measure step x =
      step x (fun y _ => WellFounded.Nat.fix measure step y) := by
 unfold WellFounded.Nat.fix
 refine (fuelIndependent measure step ext _ (measure x + 1) x _ (Nat.lt_succ_self _)).trans ?_
 apply ext
 intro y hy
 apply fuelIndependent measure step ext

private theorem gcdEquation (m n : Nat) :
    m.gcd n = if m = 0 then n else (n % m).gcd m := by
 conv => lhs; delta Nat.gcd Nat.gcd._unary
 rw [unfoldFix]
 · delta Nat.gcd Nat.gcd._unary
   cases m <;> rfl
 · intro ⟨a,b⟩ f g pointwise
   cases a with
   | zero => rfl
   | succ k => exact pointwise _ _

theorem gcdZero (y : Nat) : Nat.gcd 0 y = y := gcdEquation 0 y
theorem gcdSucc (x y : Nat) : Nat.gcd x.succ y = Nat.gcd (y % x.succ) x.succ := gcdEquation x.succ y

theorem coprimeOne (n : Nat) : n.Coprime 1 := by
 cases n with
 | zero => exact gcdZero 1
 | succ n =>
   cases n with
   | zero => rfl
   | succ n =>
     refine (gcdSucc _ 1).trans ?_
     change Nat.gcd 1 (n+2) = 1
     exact (gcdSucc 0 _).trans ((congrArg (fun r => Nat.gcd r 1) (Nat.mod_one _)).trans (gcdZero 1))

def ofInt (n : Int) : Rat := ⟨n, 1, by decide, coprimeOne _⟩

private theorem addSub (a b : Nat) : (a + b) - b = a := by
 induction b with
 | zero => rfl
 | succ b ih => exact (Nat.succ_sub_succ _ _).trans ih

private theorem subAdd (a b : Nat) (h : b ≤ a) : (a - b) + b = a := by
 induction b generalizing a with
 | zero => rfl
 | succ b ih =>
   cases a with
   | zero => exact False.elim (Nat.not_succ_le_zero _ h)
   | succ a => rw [Nat.succ_sub_succ]; exact congrArg Nat.succ (ih a (Nat.le_of_succ_le_succ h))

private theorem goValue (d : Nat) (hd : 0 < d) (fuel x : Nat) (h : x < fuel) :
    Nat.modCore.go d hd fuel x h + d * Nat.div.go d hd fuel x h = x := by
 induction fuel generalizing x with
 | zero => exact False.elim (Nat.not_lt_zero _ h)
 | succ fuel ih =>
   rw [Nat.modCore.go.eq_1,Nat.div.go.eq_1]
   by_cases le : d ≤ x
   · rw [dite_eq_left le,dite_eq_left le,Nat.mul_succ,← Nat.add_assoc]
     exact (congrArg (· + d) (ih (x-d) _)).trans (subAdd x d le)
   · rw [dite_eq_right le,dite_eq_right le]; rfl

private theorem remainderGo (x d : Nat) (hd : 0 < d) :
    x % d = Nat.modCore.go d hd (x+1) x (Nat.lt_succ_self _) := by
 cases x with
 | zero => rw [Nat.modCore.go.eq_1,dite_eq_right (Nat.not_le_of_gt hd)]; rfl
 | succ x =>
   change Nat.mod x.succ d = _
   rw [Nat.mod.eq_2]
   by_cases le : d ≤ x+1
   · rw [ite_eq_left le]; delta Nat.modCore; rw [dite_eq_left hd]
   · rw [ite_eq_right le,Nat.modCore.go.eq_1,dite_eq_right le]

private theorem euclidValue (x d : Nat) (hd : 0 < d) : x % d + d * (x / d) = x := by
 rw [remainderGo x d hd]
 change _ + d * Nat.div x d = x
 delta Nat.div
 rw [dite_eq_left hd]
 exact goValue _ _ _ _ _

theorem remainder_add_mul_quotient (x d : Nat) (hd : 0 < d) :
    x % d + d * (x / d) = x := euclidValue x d hd

private theorem remainderOfParts (r d k : Nat) (hr : r < d) : (r + d*k) % d = r := by
 have hd := Nat.lt_of_le_of_lt (Nat.zero_le _) hr
 rw [remainderGo _ _ hd]
 have go (k fuel : Nat) (bound : r + d*k < fuel) :
     Nat.modCore.go d hd fuel (r + d*k) bound = r := by
  induction k generalizing fuel with
  | zero =>
    cases fuel with
    | zero => exact False.elim (Nat.not_lt_zero _ bound)
    | succ f =>
      change Nat.modCore.go d hd f.succ r _ = r
      rw [Nat.modCore.go.eq_1,dite_eq_right (Nat.not_le_of_gt hr)]
  | succ k ih =>
    cases fuel with
    | zero => exact False.elim (Nat.not_lt_zero _ bound)
    | succ f =>
      have e : r + d*(k+1) = (r + d*k) + d :=
        (congrArg (r + ·) (Nat.mul_succ d k)).trans (Nat.add_assoc _ _ _).symm
      have le : d ≤ r + d*(k+1) := e ▸ Nat.le_add_left _ _
      rw [Nat.modCore.go.eq_1,dite_eq_left le]
      have sub : (r + d*(k+1)) - d = r + d*k := (congrArg (· - d) e).trans (addSub _ _)
      have transport (z : Nat) (eq : z = r + d*k) (hz : z < f) :
          Nat.modCore.go d hd f z hz = r := by
        subst z
        exact ih _ _
      exact transport _ sub _
 exact go _ _ _

private theorem mulAssoc (a b c : Nat) : a*b*c = a*(b*c) := by
 induction c with
 | zero => rfl
 | succ c ih =>
   exact (congrArg (· + a*b) ih).trans (Nat.mul_add a (b*c) b).symm

set_option genInjectivity false in
private structure Reduced (m n : Nat) where
 left : Nat
 right : Nat
 scale : Nat
 rightPos : 0 < right
 coprime : left.Coprime right
 leftValue : scale * left = m
 rightValue : scale * right = n

private def reduce (fuel m n : Nat) (bound : m < fuel) (hn : 0 < n) : Reduced m n :=
 match fuel with
 | 0 => False.elim (Nat.not_lt_zero _ bound)
 | f+1 =>
   match m with
   | 0 => ⟨0,1,n,Nat.zero_lt_one,gcdZero 1,rfl,Nat.mul_one n⟩
   | a+1 =>
     let d := a+1
     let k := n / d
     let hr := Nat.mod_lt n (Nat.succ_pos a)
     let recPart := reduce f (n % d) d (Nat.lt_of_lt_of_le hr (Nat.le_of_lt_succ bound)) (Nat.succ_pos a)
     let u := recPart.left
     let v := recPart.right
     let g := recPart.scale
     have lt : u < v := by
       apply Nat.lt_of_not_ge
       intro h
       have bad := Nat.mul_le_mul_left g h
       apply Nat.not_le_of_gt hr
       change d ≤ n % d
       calc d = g*v := recPart.rightValue.symm
            _ ≤ g*u := bad
            _ = n % d := recPart.leftValue
     have value : g*(u+v*k) = n := by
       rw [Nat.mul_add,← mulAssoc,recPart.leftValue,recPart.rightValue]
       exact euclidValue n d (Nat.succ_pos a)
     have positive : 0 < u+v*k := by
       cases h : u+v*k with
       | zero => exact False.elim ((Nat.ne_of_gt hn) (value.symm.trans (congrArg (g * ·) h)))
       | succ j => exact Nat.succ_pos j
     have primitive : v.Coprime (u+v*k) := by
       have e := gcdEquation v (u+v*k)
       rw [ite_eq_right (Nat.ne_of_gt recPart.rightPos),remainderOfParts u v k lt] at e
       exact e.trans recPart.coprime
     ⟨v,u+v*k,g,positive,primitive,recPart.rightValue,value⟩

def ratio (m : Nat) : Nat → Rat
 | 0 => ofInt 0
 | n+1 =>
   let r := reduce (m+1) m (n+1) (Nat.lt_succ_self _) (Nat.succ_pos n)
   ⟨Int.ofNat r.left, r.right, Nat.ne_of_gt r.rightPos, r.coprime⟩

theorem ratioComponents (m n : Nat) : ∃ g : Nat, g ≠ 0 ∧
    g * (ratio m (n+1)).num.natAbs = m ∧ g * (ratio m (n+1)).den = n+1 ∧
    (ratio m (n+1)).num = Int.ofNat (ratio m (n+1)).num.natAbs := by
 let r := reduce (m+1) m (n+1) (Nat.lt_succ_self _) (Nat.succ_pos n)
 have nonzero : r.scale ≠ 0 := by
   intro h
   have bad := r.rightValue
   rw [h,Nat.zero_mul] at bad
   exact Nat.noConfusion bad
 exact ⟨r.scale,nonzero,r.leftValue,r.rightValue,rfl⟩

def signedRatio : Int → Nat → Rat
 | .ofNat m, d => ratio m d
 | .negSucc m, d => -(ratio (m+1) d)

def add (a b : Rat) : Rat :=
 signedRatio (a.num * b.den + b.num * a.den) (a.den * b.den)

def sum : List Rat → Rat
 | [] => ofInt 0
 | x :: xs => add x (sum xs)

#print axioms add
#print axioms sum
#print axioms ratioComponents
#print axioms ratio

#print axioms euclidValue
#print axioms remainderOfParts
#print axioms ofInt
#print axioms gcdZero
#print axioms gcdSucc
end SFT.Host.NatFraction
