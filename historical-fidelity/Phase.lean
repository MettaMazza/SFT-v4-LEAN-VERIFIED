import HostIdentity
namespace HistoricalPhase
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier HistoricalFidelity
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

def rotate (x y : Part) : Part :=
 castPositive (normalizePositive
  (x.numerator*y.denominator + y.numerator*x.denominator)
  (x.denominator*y.denominator)
  (Nat.add_pos_left (Nat.mul_pos x.positive (denominatorPositive y)) _)
  (Nat.mul_pos (denominatorPositive x) (denominatorPositive y)))

def phase (x y : Part) : Except String Part := do
 if unison y one then return x
 return rotate x (← takePart one y)

def waves (a b : Part) : Nat → Part → Part → Except String (List Part)
 | 0,_,_ => .ok []
 | n+1,x,y => do
   let u := rotate x a
   let v := rotate y b
   return (← phase u v) :: (← waves a b n u v)

theorem phases : waves R(1,3) R(1,5) 10 R(1,3) R(1,5) =
 .ok [R(4,15),R(2,5),R(8,15),R(2,3),R(4,5),R(14,15),R(1,15),R(1,5),R(1,3),R(7,15)] := rfl

theorem residual : foldPart R(7,24) = R(7,12) ∧ foldPart R(7,12) = R(1,6) ∧
 foldPart R(1,6) = R(1,3) ∧ foldPart R(1,3) = R(2,3) ∧ foldPart R(2,3) = R(1,3) ∧
 takePart R(1,3) R(1,5) = .ok R(2,15) ∧ takePart R(1,5) R(2,15) = .ok R(1,15) := by
 repeat' first | constructor | rfl

def returns (x : Part) (n : Nat) := unison (walk n x) x
theorem periods :
 [1,2,3,4].map (returns R(1,3)) = [false,true,false,true] ∧
 [1,2,3,4].map (returns R(1,5)) = [false,false,false,true] ∧
 Nat.lcm 3 5 = 15 := ⟨rfl,rfl,rfl⟩

theorem contact : rotate R(1,7) R(1,5) = R(12,35) ∧
 rotate R(1,5) R(1,7) = R(12,35) ∧
 rotate R(12,35) R(1,11) = R(167,385) ∧ Nat.gcd 35 385 = 35 :=
 ⟨rfl,rfl,rfl,rfl⟩

-- An additional contact may cancel a factor even though independent folds preserve it.
theorem cancellation : rotate R(12,35) R(23,35) = one ∧
 Nat.gcd 35 (rotate R(12,35) R(23,35)).denominator = 1 ∧
 takePart R(4,15) R(1,15) = .ok R(1,5) := ⟨rfl,rfl,rfl⟩

theorem preserved (p d q e m n : Nat) (hp : 0<p) (hq : 0<q)
 (pd : p≤d) (qe : q≤e) (od : d%2=1) (oe : e%2=1)
 (rp : Nat.gcd p d=1) (rq : Nat.gcd q e=1) :
 Nat.gcd (walk m (state p d hp pd)).denominator (walk n (state q e hq qe)).denominator = Nat.gcd d e := by
 have aux (a b k : Nat) (ha : 0<a) (ab : a≤b) (o : b%2=1) (r : Nat.gcd a b=1) :
    (walk k (state a b ha ab)).denominator=b := by
   have h := invariant a b 0 k ha (Nat.lt_of_lt_of_le ha ab) o
      (by rw [Nat.pow_zero,Nat.one_mul]; exact ab)
      (by rw [Nat.pow_zero,Nat.one_mul]; exact r)
   have z : 0-k=0 := cleared (Nat.zero_le k)
   rw [z] at h
   have transport (t : Nat) (atBound : a≤t) (eq : t=b)
      (w : (walk k (state a t ha atBound)).denominator=t) :
      (walk k (state a b ha ab)).denominator=b := by
     subst t
     exact w
   exact transport _ _ ((congrArg (fun t => t*b) (Nat.pow_zero 2)).trans (Nat.one_mul b)) h
 rw [aux p d m hp pd od rp,aux q e n hq qe oe rq]
#print axioms phases
#print axioms residual
#print axioms periods
#print axioms contact
#print axioms cancellation
#print axioms preserved
end HistoricalPhase

namespace HistoricalPhase
open SFT.Foundation.ExactOperations HistoricalFidelity
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)
theorem signalTable :
 takePart R(2,7) R(1,7) = .ok R(1,7) ∧
 takePart R(1,15) R(1,21) = .ok R(2,105) ∧
 takePart R(1,21) R(1,35) = .ok R(2,105) := ⟨rfl,rfl,rfl⟩

theorem coprimeRepeat (t : Nat) :
 phase (walk (15+t) R(1,7)) (walk (15+t) R(1,31)) =
 phase (walk t R(1,7)) (walk t R(1,31)) := by
 rw [composeWalk,composeWalk  R(1,31)]
 have a : walk 15 R(1,7) = R(1,7) := rfl
 have b : walk 15 R(1,31) = R(1,31) := rfl
 rw [a,b]
#print axioms signalTable
#print axioms coprimeRepeat
end HistoricalPhase
