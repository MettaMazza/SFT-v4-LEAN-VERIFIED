import SFT.Host.RationalArithmetic
import SFT.Foundation.FractionReduction

namespace SFT.Host.NaturalRatLaws
open SFT.Foundation.FractionReduction
open SFT.Host.NatFraction (ratio ofInt ratioComponents)
open scoped SFT.Host.RationalArithmetic

/-- A nonnegative reduced rational has numerator n and denominator d before reduction. -/
def Represents (a : Rat) (n d : Nat) : Prop :=
  a.num = Int.ofNat a.num.natAbs ∧ a.num.natAbs*d = n*a.den

private theorem commonScale (s m n : Nat) (hs : 0<s) (h : m.Coprime n) :
    Nat.gcd (s*m) (s*n) = s := by
  let g := Nat.gcd (s*m) (s*n)
  obtain ⟨t, ht⟩ := commonDivisorDividesGcd s (s*m) (s*n) ⟨m,rfl⟩ ⟨n,rfl⟩
  change g = s*t at ht
  have divide (a : Nat) (ha : g ∣ s*a) : t ∣ a := by
    obtain ⟨u,hu⟩ := ha
    rw [ht,mulAssoc] at hu
    exact ⟨u,Nat.eq_of_mul_eq_mul_left hs hu⟩
  have divisors := gcdDivides (s*m) (s*n)
  have dv := commonDivisorDividesGcd t m n (divide m divisors.1) (divide n divisors.2)
  change Nat.gcd m n = 1 at h
  rw [h] at dv
  obtain ⟨k,hk⟩ := dv
  rw [factorOfOne _ _ hk.symm,Nat.mul_one] at ht
  exact ht

private theorem rotate (a b c : Nat) : a*b*c = a*c*b := by
  rw [mulAssoc, Nat.mul_comm b c, ← mulAssoc]

private theorem cancelRight {a b k : Nat} (hk : 0<k) (h : a*k=b*k) : a=b := by
  rw [Nat.mul_comm a k,Nat.mul_comm b k] at h
  exact Nat.eq_of_mul_eq_mul_left hk h

theorem unique {a b : Rat} {n d : Nat} (hd : 0<d)
    (ha : Represents a n d) (hb : Represents b n d) : a = b := by
  have cross : a.num.natAbs*b.den = b.num.natAbs*a.den := by
    apply cancelRight hd
    calc
      _ = a.num.natAbs*d*b.den := rotate _ _ _
      _ = n*a.den*b.den := congrArg (·*b.den) ha.2
      _ = n*b.den*a.den := rotate _ _ _
      _ = b.num.natAbs*d*a.den := congrArg (·*a.den) hb.2.symm
      _ = _ := rotate _ _ _
  have den : b.den = a.den := by
    calc
      b.den = Nat.gcd (b.den*a.num.natAbs) (b.den*a.den) :=
        (commonScale _ _ _ (Nat.pos_of_ne_zero b.den_nz) a.reduced).symm
      _ = Nat.gcd (a.den*b.num.natAbs) (a.den*b.den) := by
        rw [Nat.mul_comm b.den a.num.natAbs,cross,Nat.mul_comm b.num.natAbs a.den,Nat.mul_comm b.den a.den]
      _ = a.den := commonScale _ _ _ (Nat.pos_of_ne_zero a.den_nz) b.reduced
  rw [den] at cross
  apply Rat.ext
  · exact ha.1.trans ((congrArg Int.ofNat (cancelRight (Nat.pos_of_ne_zero a.den_nz) cross)).trans hb.1.symm)
  · exact den.symm

theorem ofRatio (n d : Nat) (hd : 0<d) : Represents (ratio n d) n d := by
  cases d with
  | zero => cases hd
  | succ d =>
    let r := ratio n (d+1)
    obtain ⟨g,_,hn,hden,hnum⟩ := ratioComponents n d
    refine ⟨hnum,?_⟩
    change r.num.natAbs*(d+1)=n*r.den
    change g*r.num.natAbs=n at hn
    change g*r.den=d+1 at hden
    calc
      _ = r.num.natAbs*(g*r.den) := congrArg (r.num.natAbs*·) hden.symm
      _ = (g*r.num.natAbs)*r.den := (mulAssoc _ _ _).symm.trans (congrArg (·*r.den) (Nat.mul_comm _ _))
      _ = _ := congrArg (·*r.den) hn

theorem ofWhole (n : Nat) : Represents (ofInt (Int.ofNat n)) n 1 := ⟨rfl,rfl⟩

theorem transfer {x : Rat} {m e n d : Nat} (hx : Represents x m e)
    (he : 0<e) (h : m*d=n*e) : Represents x n d := by
  refine ⟨hx.1,cancelRight he ?_⟩
  calc
    _ = x.num.natAbs*e*d := rotate _ _ _
    _ = m*x.den*d := congrArg (·*d) hx.2
    _ = m*d*x.den := rotate _ _ _
    _ = n*e*x.den := congrArg (·*x.den) h
    _ = _ := rotate _ _ _

private theorem shuffle (a b c d : Nat) : (a*b)*(c*d) = (a*c)*(b*d) := by
  exact (mulAssoc _ _ _).symm.trans ((congrArg (·*d) (rotate a b c)).trans (mulAssoc _ _ _))

private theorem distribute (a b k : Nat) : (a+b)*k = a*k+b*k := by
  rw [Nat.mul_comm (a+b),Nat.mul_add,Nat.mul_comm k a,Nat.mul_comm k b]

theorem times {x y : Rat} {m d n e : Nat} (hx : Represents x m d) (hy : Represents y n e) :
    Represents (x*y) (m*n) (d*e) := by
  change Represents (NatFraction.signedRatio (x.num*y.num) (x.den*y.den)) _ _
  rw [hx.1,hy.1]
  change Represents (ratio (x.num.natAbs*y.num.natAbs) (x.den*y.den)) _ _
  have hp := Nat.mul_pos (Nat.pos_of_ne_zero x.den_nz) (Nat.pos_of_ne_zero y.den_nz)
  apply transfer (ofRatio _ _ hp) hp
  calc
    _ = (x.num.natAbs*d)*(y.num.natAbs*e) := shuffle _ _ _ _
    _ = (m*x.den)*(n*y.den) := by rw [hx.2,hy.2]
    _ = _ := shuffle _ _ _ _

theorem plus {x y : Rat} {m n d : Nat} (hx : Represents x m d) (hy : Represents y n d) :
    Represents (x+y) (m+n) d := by
  change Represents (NatFraction.signedRatio (x.num*y.den+y.num*x.den) (x.den*y.den)) _ _
  rw [hx.1,hy.1]
  change Represents (ratio (x.num.natAbs*y.den+y.num.natAbs*x.den) (x.den*y.den)) _ _
  have hp := Nat.mul_pos (Nat.pos_of_ne_zero x.den_nz) (Nat.pos_of_ne_zero y.den_nz)
  apply transfer (ofRatio _ _ hp) hp
  rw [distribute, rotate x.num.natAbs, rotate y.num.natAbs, hx.2,hy.2,
      mulAssoc m, mulAssoc n, Nat.mul_comm y.den x.den,distribute]

theorem inverse {x : Rat} {n d : Nat} (hx : Represents x n d) (hn : 0<n) :
    Represents (RationalArithmetic.inv x) d n := by
  have ha : 0<x.num.natAbs := by
    apply Nat.pos_of_ne_zero
    intro h
    have cross := hx.2
    rw [h,Nat.zero_mul] at cross
    exact Nat.ne_of_gt (Nat.mul_pos hn (Nat.pos_of_ne_zero x.den_nz)) cross.symm
  unfold RationalArithmetic.inv
  rw [hx.1]
  apply transfer (ofRatio _ _ ha) ha
  exact (Nat.mul_comm _ _).trans (hx.2.symm.trans (Nat.mul_comm _ _))

theorem naturalDivision (n d : Nat) : ratio n d = (n : Rat) / (d : Rat) := by
  cases d with
  | zero => rfl
  | succ d =>
    have result := times (ofWhole n) (inverse (ofWhole (d+1)) (Nat.succ_pos d))
    rw [Nat.mul_one, Nat.one_mul] at result
    exact unique (Nat.succ_pos d) (ofRatio _ _ (Nat.succ_pos d)) result

theorem wholeAt (n d : Nat) : Represents (NatFraction.ofInt (Int.ofNat n)) (n*d) d :=
  transfer (ofWhole n) Nat.zero_lt_one (Nat.mul_one _).symm

end SFT.Host.NaturalRatLaws
