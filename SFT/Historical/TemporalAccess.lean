import SFT.Historical.RotationReturn

namespace HistoricalAccess
open HistoricalFidelity HistoricalPhase HistoricalRotation Temporal
open SFT.Foundation SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactOperations
open SFT.Foundation.FractionReduction SFT.Foundation.ExactValueIdentity
open SFT.Foundation.FoldUniform

-- One derivation tree. Binary operands may reuse any earlier expression.
-- Disabling Rotate gives the first scan's smaller operation set.
inductive Builds (rot : Bool) (c m : Part) : Part → Prop where
 | control : Builds rot c m c
 | matter : Builds rot c m m
 | unit : Builds rot c m one
 | fold {x} : Builds rot c m x → Builds rot c m (foldPart x)
 | take {x y z} : Builds rot c m x → Builds rot c m y →
     takePart x y = .ok z → Builds rot c m z
 | turn {x y} : rot = true → Builds rot c m x → Builds rot c m y →
     Builds rot c m (rotate x y)

theorem forward (rot : Bool) (c m : Part) (t : Nat) : Builds rot c m (walk t m) := by
 induction t with
 | zero => exact .matter
 | succ t ih => exact .fold ih

-- On an odd reduced denominator the original Fold orbit already contains
-- a predecessor at every requested distance, even with Rotate disabled.
theorem recurrentPreimages (rot : Bool) (c m : Part) (odd : m.denominator%2=1) (k : Nat) :
 ∃ t, Builds rot c m (walk t m) ∧ walk k (walk t m) = m := by
 obtain ⟨n,ord,_,ret⟩ := oddReturn m odd
 induction k with
 | zero => exact ⟨0,forward rot c m 0,rfl⟩
 | succ k ih =>
   obtain ⟨t,_,back⟩ := ih
   refine ⟨t+(n-1),forward _ _ _ _,?_⟩
   rw [← composeWalk m (t+(n-1)) (k+1)]
   have e : t+(n-1)+(k+1) = t+k+n := by
     rw [Nat.add_comm k 1,← Nat.add_assoc, Nat.add_assoc t (n-1) 1,
         subtractAdd n 1 ord.1,Nat.add_assoc t n k,Nat.add_comm n k,← Nat.add_assoc]
   rw [e,composeWalk m (t+k) n,composeWalk m t k,back,ret]

def OnGrid (q : Nat) (x : Part) := ∃ a, ∃ h : valid q a, x = point q a h

theorem crossRank (q a : Nat) (h : valid q a) :
 a*(point q a h).denominator = (point q a h).numerator*q :=
 normalizedValuePreserved a q h.1 (Nat.lt_of_lt_of_le h.1 h.2)

theorem scaleCross (q a : Nat) (x : Part) (b : Nat)
 (h : a*x.denominator=x.numerator*q) :
 x.numerator*b*q=a*(x.denominator*b) := by
 rw [mulAssoc,Nat.mul_comm b q,← mulAssoc,← h,mulAssoc]

theorem differenceCross (q a b : Nat) (ha : valid q a) (hb : valid q b) :
 let x := point q a ha
 let y := point q b hb
 takeNumerator x y*q=(a-b)*takeDenominator x y := by
 let x := point q a ha
 let y := point q b hb
 change (x.numerator*y.denominator-y.numerator*x.denominator)*q =
   (a-b)*(x.denominator*y.denominator)
 have f := scaleCross q a x y.denominator (crossRank q a ha)
 have g := scaleCross q b y x.denominator (crossRank q b hb)
 rw [Nat.mul_comm y.denominator x.denominator] at g
 rw [Nat.mul_comm _ q,← mulSubtract, Nat.mul_comm q (x.numerator*y.denominator),
     Nat.mul_comm q (y.numerator*x.denominator),f,g,Nat.mul_comm (a-b),← mulSubtract,
     Nat.mul_comm (x.denominator*y.denominator) a,Nat.mul_comm (x.denominator*y.denominator) b]

theorem equalParts (a b i q : Nat) (ha : 0<a) (hb : a≤b) (hi : valid q i)
 (same : a*q=i*b) : normalizePart a b ha hb = point q i hi := by
 let y := point q i hi
 apply normalizedRepresents
 apply Nat.eq_of_mul_eq_mul_left (Nat.lt_of_lt_of_le hi.1 hi.2)
 change q*(a*y.denominator)=q*(y.numerator*b)
 have h : i*y.denominator=y.numerator*q := crossRank q i hi
 rw [← mulAssoc,Nat.mul_comm q a,same,mulAssoc,Nat.mul_comm b y.denominator,
     ← mulAssoc,h,Nat.mul_comm y.numerator q,mulAssoc]

theorem takeOnGrid (q : Nat) (x y z : Part) (hx : OnGrid q x) (hy : OnGrid q y)
 (ok : takePart x y = .ok z) : OnGrid q z := by
 obtain ⟨a,ha,rfl⟩ := hx
 obtain ⟨b,hb,rfl⟩ := hy
 let u := point q a ha
 let v := point q b hb
 by_cases guard : strictlyLarger u v
 · have pos := takePositive u v guard
   have bound := Nat.le_of_lt (takeStrictlyBelowOne u v guard)
   have h : takeNumerator u v*q=(a-b)*takeDenominator u v := differenceCross q a b ha hb
   have nonzero : 0<a-b := by
     have hp := Nat.mul_pos pos (Nat.lt_of_lt_of_le ha.1 ha.2)
     rw [h] at hp
     by_cases e : a-b=0
     · rw [e,Nat.zero_mul] at hp
       exact False.elim (Nat.lt_irrefl 0 hp)
     · exact Nat.pos_of_ne_zero e
   have hi : valid q (a-b) := ⟨nonzero,Nat.le_trans (Nat.sub_le _ _) ha.2⟩
   change takePart u v = .ok z at ok
   rw [takeAdmitted u v guard] at ok
   cases ok
   exact ⟨_,hi,equalParts _ _ _ _ pos bound hi h⟩
 · change takePart u v = .ok z at ok
   rw [takeRejected u v guard] at ok
   cases ok

theorem closedGrid (q : Nat) (rot : Bool) (c m z : Part)
 (hc : OnGrid q c) (hm : OnGrid q m) (built : Builds rot c m z) : OnGrid q z := by
 induction built with
 | control => exact hc
 | matter => exact hm
 | unit =>
   obtain ⟨a,h,_⟩ := hm
   have hq := Nat.lt_of_lt_of_le h.1 h.2
   refine ⟨q,⟨hq,Nat.le_refl _⟩,?_⟩
   exact (normalizedRepresents q q hq (Nat.le_refl _) one
     (by change q*1=1*q; rw [Nat.mul_one,Nat.one_mul])).symm
 | fold _ ih =>
   obtain ⟨a,h,rfl⟩ := ih
   exact ⟨_,(wrapped q a a h h).1,foldOnGrid q a h⟩
 | take _ _ ok ix iy => exact takeOnGrid q _ _ _ ix iy ok
 | turn _ _ _ ix iy =>
   obtain ⟨a,ha,rfl⟩ := ix
   obtain ⟨b,hb,rfl⟩ := iy
   exact ⟨_,(wrapped q a b ha hb).1,rotationOnGrid q a b ha hb⟩

theorem evenBarrier (q m k : Nat) (hm : valid q m) (even : q%2=0) (odd : m%2=1)
 (rot : Bool) (c z : Part) (hc : OnGrid q c) (built : Builds rot c (point q m hm) z) :
 walk (k+1) z ≠ point q m hm := by
 obtain ⟨a,ha,rfl⟩ := closedGrid q rot c _ z hc ⟨m,hm,rfl⟩ built
 have step : ∀ t, ∃ i, ∃ hi : valid q i, walk t (point q a ha) = point q i hi := by
   intro t
   induction t with
   | zero => exact ⟨a,ha,rfl⟩
   | succ t ih =>
     obtain ⟨i,hi,e⟩ := ih
     rw [walk,e]
     exact ⟨_,(wrapped q i i hi hi).1,foldOnGrid q i hi⟩
 obtain ⟨i,hi,e⟩ := step k
 intro eq
 rw [walk,e,foldOnGrid] at eq
 have h := (wrapped q i i hi hi).1
 have same := divisionPointInjective q (twice q i) m h.1 hm.1 h.2 hm.2 eq
 have parity := wrappedEven q i even
 rw [same,odd] at parity
 cases parity

open SFT.Mathematics.OrbitOrderIdentity

theorem parity (n : Nat) : n%2=0 ∨ n%2=1 := by
 have h := Nat.mod_lt n (show 0<2 by decide)
 cases e : n%2 with
 | zero => exact .inl rfl
 | succ k =>
   rw [e] at h
   have z := Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ (Nat.lt_of_succ_lt_succ h))
   subst k
   exact .inr rfl

theorem twoDivides (n : Nat) (even : n%2=0) : 2 ∣ n := by
 have h := remainderQuotient n 2 (by decide)
 rw [even,Nat.zero_add] at h
 exact ⟨_,h.symm⟩

theorem reducedOdd (m : Part) (even : m.denominator%2=0) : m.numerator%2=1 := by
 cases parity m.numerator with
 | inr h => exact h
 | inl h =>
   have d := commonDivisorDividesGcd 2 _ _ (twoDivides _ h) (twoDivides _ even)
   rw [m.reduced] at d
   exact False.elim ((show ¬ 2≤1 by decide) (divisorBound 2 1 (by decide) d))

theorem scaled (x : Part) (d : Nat) (hd : 0<d) :
 ∃ h : valid (d*x.denominator) (d*x.numerator), x = point _ _ h := by
 have h : valid (d*x.denominator) (d*x.numerator) :=
   ⟨Nat.mul_pos hd x.positive,Nat.mul_le_mul_left d x.throughOne⟩
 refine ⟨h,?_⟩
 exact ((FoldCastLaws.normalizationScale d _ _ hd x.positive x.throughOne).trans
   (normalizedRepresents _ _ _ _ x rfl)).symm

theorem evenDenominator (rot : Bool) (c m z : Part) (odd : c.denominator%2=1)
 (even : m.denominator%2=0) (k : Nat) (built : Builds rot c m z) : walk (k+1) z ≠ m := by
 have hc : OnGrid (c.denominator*m.denominator) c := by
   rw [Nat.mul_comm]
   obtain ⟨h,e⟩ := scaled c m.denominator (denominatorPositive m)
   exact ⟨_,h,e⟩
 obtain ⟨hm,e⟩ := scaled m c.denominator (denominatorPositive c)
 have gridEven : (c.denominator*m.denominator)%2=0 := by
   rw [Nat.mul_comm,← moduloMulReduce _ _ 2 (by decide),even,Nat.zero_mul] <;> rfl
 have rankOdd : (c.denominator*m.numerator)%2=1 := by
   rw [← moduloMulReduce _ _ 2 (by decide),odd,Nat.one_mul,reducedOdd m even]
 have b := evenBarrier _ _ k hm gridEven rankOdd rot c z hc
 have transport : ∀ x y, x=y → Builds rot c x z → Builds rot c y z := by
   intro x y eq
   cases eq
   exact fun h => h
 exact fun eq => b (transport _ _ e built) (eq.trans e)

-- Exact boundary at each positive lookback, with no depth limit on construction.
theorem pastIffOdd (rot : Bool) (c m : Part) (odd : c.denominator%2=1) (k : Nat) :
 (∃ z, Builds rot c m z ∧ walk (k+1) z=m) ↔ m.denominator%2=1 := by
 constructor
 · rintro ⟨z,b,e⟩
   cases parity m.denominator with
   | inr h => exact h
   | inl h => exact False.elim (evenDenominator rot c m z odd h k b e)
 · intro h
   obtain ⟨t,b,e⟩ := recurrentPreimages rot c m h (k+1)
   exact ⟨_,b,e⟩

-- Strict subtraction alone generates the gcd. A zero remainder means that
-- the divisor is already present, so no illegal equal-input Take is needed.
def Available (q : Nat) (rot : Bool) (c m : Part) (a : Nat) :=
 ∃ h : valid q a, Builds rot c m (point q a h)

theorem subtractAvailable {q a b : Nat} {rot : Bool} {c m : Part}
 (ha : Available q rot c m a) (hb : Available q rot c m b) (lt : b<a) :
 Available q rot c m (a-b) := by
 obtain ⟨ia,x⟩ := ha
 obtain ⟨ib,y⟩ := hb
 let u := point q a ia
 let v := point q b ib
 have hi : valid q (a-b) :=
   ⟨ExactCast.subtractPositive _ _ lt,Nat.le_trans (Nat.sub_le _ _) ia.2⟩
 have cross : takeNumerator u v*q=(a-b)*takeDenominator u v := differenceCross q a b ia ib
 have pos := Nat.mul_pos hi.1 (takeDenominatorPositive u v)
 rw [← cross] at pos
 have guard : strictlyLarger u v := by
   by_cases g : strictlyLarger u v
   · exact g
   · have le := Nat.le_of_not_gt g
     have zero : takeNumerator u v = 0 := HistoricalFidelity.cleared le
     rw [zero,Nat.zero_mul] at pos
     exact False.elim (Nat.lt_irrefl 0 pos)
 refine ⟨hi,Builds.take x y ?_⟩
 change takePart u v = _
 rw [takeAdmitted u v guard,equalParts _ _ _ _ (takePositive u v guard) (Nat.le_of_lt (takeStrictlyBelowOne u v guard)) hi cross]

theorem removalAvailable {q a b r : Nat} {rot : Bool} {c m : Part}
 (trace : ExactCast.Removal b a r) (ha : Available q rot c m a)
 (hb : Available q rot c m b) : Available q rot c m r := by
 induction trace with
 | retain => exact ha
 | step _ _ lt _ ih => exact ih (subtractAvailable ha hb lt)

theorem gcdAvailable {q : Nat} {rot : Bool} {c m : Part} (fuel a b : Nat)
 (bound : a<fuel) (ha : Available q rot c m a) (hb : Available q rot c m b) :
 Available q rot c m (Nat.gcd a b) := by
 induction fuel generalizing a b with
 | zero => exact False.elim (Nat.not_lt_zero _ bound)
 | succ fuel ih =>
   have pa : 0<a := by obtain ⟨h,_⟩ := ha; exact h.1
   have pb : 0<b := by obtain ⟨h,_⟩ := hb; exact h.1
   rw [gcdStep a b (Nat.ne_of_gt pa)]
   by_cases zero : b%a=0
   · rw [zero,gcdZero]
     exact ha
   · have trace := ExactCast.castHasRemovalTrace b a pa
     have r := removalAvailable trace hb ha
     have eq := positiveResidue pa trace pb
     rw [ite_eq_right zero] at eq
     rw [eq] at r
     exact ih _ _ (Nat.lt_of_lt_of_le (Nat.mod_lt b pa) (Nat.le_of_lt_succ bound)) r ha

theorem descend {q : Nat} {rot : Bool} {c m : Part}
 (unit : Available q rot c m 1) (fuel a i : Nat) (bound : a<fuel)
 (ha : Available q rot c m a) (pos : 0<i) (le : i≤a) : Available q rot c m i := by
 revert pos le
 induction fuel generalizing a with
 | zero => exact False.elim (Nat.not_lt_zero _ bound)
 | succ fuel ih =>
   intro pos le
   cases Nat.lt_or_eq_of_le le with
   | inr eq => rw [eq]; exact ha
   | inl lt =>
     cases a with
     | zero => exact False.elim (Nat.not_lt_zero _ lt)
     | succ a =>
       exact ih a (Nat.lt_of_succ_lt_succ bound)
         (subtractAvailable ha unit (Nat.succ_lt_succ (Nat.lt_of_lt_of_le pos (Nat.le_of_lt_succ lt))))
         pos (Nat.le_of_lt_succ lt)

theorem fullGrid (q a b : Nat) (ha : valid q a) (hb : valid q b)
 (primitive : Nat.gcd (Nat.gcd a b) q=1) (rot : Bool) (i : Nat) (hi : valid q i) :
 Builds rot (point q a ha) (point q b hb) (point q i hi) := by
 have hq := Nat.lt_of_lt_of_le ha.1 ha.2
 let A := Available q rot (point q a ha) (point q b hb)
 have top : A q := by
   have e := normalizedRepresents q q hq (Nat.le_refl _) one
     (by change q*1=1*q; rw [Nat.mul_one,Nat.one_mul])
   refine ⟨⟨hq,Nat.le_refl _⟩,?_⟩
   change Builds rot (point q a ha) (point q b hb) (normalizePart q q hq (Nat.le_refl _))
   rw [e]
   exact .unit
 have x : A a := ⟨ha,.control⟩
 have y : A b := ⟨hb,.matter⟩
 have g : A (Nat.gcd a b) := gcdAvailable _ a b (Nat.lt_succ_self _) x y
 have oneRank : A 1 := by
   rw [← primitive]
   exact gcdAvailable _ _ _ (Nat.lt_succ_self _) g top
 obtain ⟨_,built⟩ := descend oneRank _ q i (Nat.lt_succ_self _) top hi.1 hi.2
 exact built

-- Specialize the closure result to both sides of the comparison.
-- With no extra control, using the matter value again leaves the seed set unchanged.
theorem steeringGrid (rot : Bool) (i : Nat) (hi : valid 217 i) :
 Builds rot (point 217 31 ⟨by decide,by decide⟩) (point 217 21 ⟨by decide,by decide⟩)
   (point 217 i hi) :=
 fullGrid 217 31 21 ⟨by decide,by decide⟩ ⟨by decide,by decide⟩ (by decide) rot i hi

theorem matterGrid (rot : Bool) (i : Nat) (hi : valid 31 i) :
 Builds rot (point 31 3 ⟨by decide,by decide⟩) (point 31 3 ⟨by decide,by decide⟩)
   (point 31 i hi) :=
 fullGrid 31 3 3 ⟨by decide,by decide⟩ ⟨by decide,by decide⟩ (by decide) rot i hi

theorem plainFive :
 (List.range 6).map (future 217 21) = [21,42,84,168,119,21] := rfl

theorem steeringFive :
 (List.range 6).map steering =
 [(31,21),(62,104),(124,115),(31,44),(62,150),(124,207)] := rfl

-- Identify the fixed recurrence with the rational operation at every time.
theorem steeringPath (t : Nat) : steering t = path 217 31 21 t := by
 induction t with
 | zero => rfl
 | succ t ih =>
   rw [steering,ih,path]
   simp only [HistoricalRotation.step]
   rw [Nat.add_comm (path 217 31 21 t).1]

theorem steeringRational (t : Nat) :
 let c := normalizePart 1 7 (by decide) (by decide)
 let m := normalizePart 3 31 (by decide) (by decide)
 ∃ h : valid 217 (steering t).2, (coupled t (c,m)).2 = point 217 (steering t).2 h := by
 have hc : valid 217 31 := ⟨by decide,by decide⟩
 have hm : valid 217 21 := ⟨by decide,by decide⟩
 rw [steeringPath]
 exact ⟨(pathValid 217 31 21 t hc hm).2,
   congrArg Prod.snd (exactGrid 217 31 21 t hc hm)⟩

end HistoricalAccess
