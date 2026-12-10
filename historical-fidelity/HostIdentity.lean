import SFT.Biology.SomaticGermlineOrbit
namespace HistoricalFidelity
open SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.Biology.SomaticGermlineOrbit
def state (p q : Nat) (hp : 0<p) (hq : p≤q) : Part := normalizePart p q hp hq
local notation "R(" a "," b ")" => state a b (by decide) (by decide)
def walk : Nat → Part → Part
| 0,x => x
| n+1,x => foldPart (walk n x)

theorem hosts :
 walk 2 R(3,20) = R(3,5) ∧ walk 3 R(7,40) = R(2,5) ∧
 foldPart R(3,5) = R(1,5) ∧ foldPart R(1,5) = R(2,5) ∧
 foldPart R(2,5) = R(4,5) ∧ foldPart R(4,5) = R(3,5) := by
 repeat' first | constructor | rfl

def left (x : Part) := x = R(1,7) ∨ x = R(2,7) ∨ x = R(4,7)
def right (x : Part) := x = R(3,7) ∨ x = R(6,7) ∨ x = R(5,7)
theorem staysLeft (n : Nat) : left (walk n R(1,7)) := by
 induction n with
 | zero => exact Or.inl rfl
 | succ n ih =>
   rw [walk]
   rcases ih with h|h|h <;> rw [h]
   exact Or.inr (Or.inl rfl)
   exact Or.inr (Or.inr rfl)
   exact Or.inl rfl
theorem staysRight (n : Nat) : right (walk n R(3,7)) := by
 induction n with
 | zero => exact Or.inl rfl
 | succ n ih =>
   rw [walk]
   rcases ih with h|h|h <;> rw [h]
   exact Or.inr (Or.inl rfl)
   exact Or.inr (Or.inr rfl)
   exact Or.inl rfl
theorem disjoint (m n : Nat) : walk m R(1,7) ≠ walk n R(3,7) := by
 intro h
 have e := congrArg Part.numerator h
 rcases staysLeft m with l|l|l <;> rcases staysRight n with r|r|r <;>
   rw [l,r] at e <;> exact (by decide : _ ≠ _) e
#print axioms hosts
#print axioms disjoint
end HistoricalFidelity

namespace HistoricalFidelity
open SFT.Foundation SFT.Foundation.ExactOperations
open SFT.Mathematics.OrbitOrderIdentity SFT.Mathematics.OrbitBinaryDepth
open SFT.Foundation.FractionReduction SFT.Foundation.ExactValueIdentity
theorem positiveResidue {q n r : Nat} (hq : 0<q) (h : ExactCast.Removal q n r)
 (hn : 0<n) : r = if n%q=0 then q else n%q := by
 induction h with
 | retain n le =>
   cases Nat.lt_or_eq_of_le le with
   | inl lt =>
     rw [moduloBelow n q hq lt,ite_eq_right (Nat.ne_of_gt hn)]
   | inr eq =>
     subst n
     rw [moduloSelf q hq,ite_eq_left rfl]
 | step n r lt _ ih =>
   rw [moduloRemoves n q hq (Nat.le_of_lt lt)]
   exact ih (ExactCast.subtractPositive n q lt)

theorem sameRank (p q : Nat) (hp : 0<p) (hq : 0<q) :
 ExactCast.castNumerator (p+p) q = foldRank p q := by
 unfold foldRank
 rw [Nat.mul_two]
 exact positiveResidue hq (ExactCast.castHasRemovalTrace _ _ hq) (Nat.add_pos_left hp _)

theorem actualWalk (p q k : Nat) (hp : 0<p) (bound : p≤q) :
 walk k (state p q hp bound) =
 normalizePart (rankIterate p q k) q (iterateBounds p q k hp bound).1
   (iterateBounds p q k hp bound).2 := by
 induction k with
 | zero => rfl
 | succ k ih =>
   rw [walk,ih,FoldCastLaws.foldNormalized]
   have e := sameRank _ q (iterateBounds p q k hp bound).1 (Nat.lt_of_lt_of_le hp bound)
   exact (show ∀ (u v : Nat) (a : 0<u) (b : u≤q) (c : 0<v) (d : v≤q), u=v →
     normalizePart u q a b = normalizePart v q c d from by
       intro u v a b c d h
       subst v
       rfl) _ _ _ _ _ _ e

theorem restore {a b : Nat} (h : a≤b) : a+(b-a)=b :=
 (Nat.add_comm _ _).trans (subtractAdd b a h)
theorem cleared {a b : Nat} (h : a≤b) : a-b=0 := by
 induction b generalizing a with
 | zero => exact Nat.eq_zero_of_le_zero h
 | succ b ih =>
   cases a with
   | zero => exact Nat.zero_sub _
   | succ a => rw [Nat.succ_sub_succ_eq_sub]; exact ih (Nat.le_of_succ_le_succ h)

theorem invariant (p d a k : Nat) (hp : 0<p) (hd : 0<d) (odd : d%2=1)
 (bound : p≤2^a*d) (reduced : Nat.gcd p (2^a*d)=1) :
 (walk k (state p (2^a*d) hp bound)).denominator = 2^(a-k)*d := by
 rw [actualWalk,actualNormalizedDenominator p _ k hp bound]
 cases Nat.le_total k a with
 | inl h =>
   have t := executedDenominatorBeforeDepth p d k (a-k) hd (by
     rw [restore h]
     exact reduced)
   rw [restore h] at t
   exact t
 | inr h =>
   have t := executedDenominatorAfterDepth p d a (k-a) hd odd reduced
   rw [restore h] at t
   rw [cleared h,Nat.pow_zero,Nat.one_mul]
   exact t
#print axioms invariant
end HistoricalFidelity

namespace HistoricalFidelity
open SFT.Mathematics.OrbitBinaryDepth
/-- ONE is the only reduced positive unit-interval state with denominator one. -/
theorem reachesOneExactly (p d a k : Nat) (hp : 0<p) (hd : 0<d) (odd : d%2=1)
 (bound : p≤2^a*d) (reduced : Nat.gcd p (2^a*d)=1) :
 (walk k (state p (2^a*d) hp bound)).denominator = 1 ↔ d=1 ∧ a≤k := by
 constructor
 · intro h
   have e := (invariant p d a k hp hd odd bound reduced).symm.trans h
   have one : d=1 := by
     have le := Nat.mul_le_mul_right d (show 1≤2^(a-k) from Nat.pow_pos (by decide))
     rw [Nat.one_mul,e] at le
     exact Nat.le_antisymm le hd
   refine ⟨one,?_⟩
   cases Nat.lt_or_ge k a with
   | inr ge => exact ge
   | inl lt =>
     have even := (firstOddDenominatorAtDepth p d a hd odd reduced).2.1 k lt
     have t := h
     rw [actualWalk,actualNormalizedDenominator p _ k hp bound] at t
     rw [t] at even
     contradiction
 · intro h
   rw [invariant p d a k hp hd odd bound reduced,cleared h.2,Nat.pow_zero,Nat.one_mul,h.1]

local notation "R(" a "," b ")" => state a b (by decide) (by decide)
theorem fiveEndpoints :
 walk 4 R(13,80) = R(3,5) ∧ walk 3 R(7,24) = R(1,3) ∧
 walk 5 R(11,160) = R(1,5) ∧ walk 5 R(29,224) = R(1,7) ∧
 walk 6 R(15,64) = R(1,1) := by
 repeat' first | constructor | rfl
#print axioms reachesOneExactly
#print axioms fiveEndpoints
end HistoricalFidelity

namespace HistoricalFidelity
open SFT.Foundation SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactValueIdentity
open SFT.Mathematics.OrbitOrderIdentity SFT.Mathematics.OrbitOrderExistence

theorem oddReturn (x : Part) (odd : x.denominator%2=1) :
 ∃ n, FirstBinaryOrder x.denominator n ∧ n≤x.denominator ∧ walk n x=x := by
 have hd := Nat.lt_of_lt_of_le x.positive x.throughOne
 obtain ⟨n,_,ord,le⟩ := firstOrderExists _ hd odd
 have e := (exactExecutedReturnIffOrder _ _ n x.positive x.throughOne x.reduced).mpr ord.2.1
 have start : state x.numerator x.denominator x.positive x.throughOne = x :=
   normalizedRepresents _ _ _ _ x rfl
 refine ⟨n,ord,le,?_⟩
 exact (congrArg (walk n) start.symm).trans
   ((actualWalk _ _ n x.positive x.throughOne).trans
     (normalizedRepresents _ _ _ _ x (congrArg (fun t => t*x.denominator) e)))

theorem composeWalk (x : Part) (a b : Nat) : walk (a+b) x = walk b (walk a x) := by
 induction b with
 | zero => rfl
 | succ b ih => rw [Nat.add_succ,walk,ih,walk]

theorem permanent (p d a : Nat) (hp : 0<p) (hd : 0<d) (odd : d%2=1)
 (bound : p≤2^a*d) (reduced : Nat.gcd p (2^a*d)=1) :
 ∃ n, FirstBinaryOrder d n ∧ n≤d ∧ ∀ t,
 walk (a+n+t) (state p (2^a*d) hp bound) = walk (a+t) (state p (2^a*d) hp bound) := by
 have e := invariant p d a a hp hd odd bound reduced
 rw [cleared (Nat.le_refl a),Nat.pow_zero,Nat.one_mul] at e
 obtain ⟨n,ord,le,ret⟩ := oddReturn _ (e.symm ▸ odd : (walk a (state p (2^a*d) hp bound)).denominator%2=1)
 rw [e] at ord le
 refine ⟨n,ord,le,?_⟩
 intro t
 rw [composeWalk _ (a+n) t,composeWalk _ a n,ret,composeWalk _ a t]
#print axioms permanent
end HistoricalFidelity
