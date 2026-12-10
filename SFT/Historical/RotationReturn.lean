import SFT.Historical.Temporal
import SFT.Foundation.FoldUniform

namespace HistoricalRotation
open Temporal HistoricalFidelity HistoricalPhase
open SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactValueIdentity SFT.Foundation.FractionReduction
open SFT.Foundation.FoldCastLaws SFT.Foundation.FoldUniform
open SFT.Mathematics.OrbitOrderIdentity SFT.Mathematics.OrbitBinaryDepth

-- Positive ranks use q for ONE. Remainder zero is used only for comparison.
def valid (q a : Nat) := 0 < a ∧ a ≤ q

theorem wrapped (q a b : Nat) (ha : valid q a) (hb : valid q b) :
 valid q (wrap q (a+b)) ∧ wrap q (a+b) = ExactCast.castNumerator (a+b) q := by
 have hq := Nat.lt_of_lt_of_le ha.1 ha.2
 unfold wrap
 by_cases h : q < a+b
 · have bound : a+b-q ≤ q := by
     apply FoldFibres.cancelAddedBound _ _ q
     rw [subtractAdd _ _ (Nat.le_of_lt h)]
     exact Nat.add_le_add ha.2 hb.2
   rw [ite_eq_left h,ExactCast.castRemoves _ _ hq h,ExactCast.castRetains _ _ hq bound]
   exact ⟨⟨ExactCast.subtractPositive _ _ h,bound⟩,rfl⟩
 · have bound := Nat.le_of_not_gt h
   rw [ite_eq_right h,ExactCast.castRetains _ _ hq bound]
   exact ⟨⟨Nat.add_pos_left ha.1 _,bound⟩,rfl⟩

theorem twiceRank (q a : Nat) (ha : valid q a) : twice q a = foldRank a q :=
 (wrapped q a a ha ha).2.trans (sameRank a q ha.1 (Nat.lt_of_lt_of_le ha.1 ha.2))

def step (q : Nat) (x : Nat × Nat) :=
 (twice q x.1,twice q (wrap q (x.2+x.1)))

def path (q c m : Nat) : Nat → Nat × Nat
 | 0 => (c,m)
 | t+1 => step q (path q c m t)

theorem sourceStep (q c m : Nat) : evolve q c m "rotate" = some (step q (c,m)).2 := by
 change some (twice q (wrap q (c+m))) = some (twice q (wrap q (m+c)))
 rw [Nat.add_comm c m]

theorem pathValid (q c m t : Nat) (hc : valid q c) (hm : valid q m) :
 valid q (path q c m t).1 ∧ valid q (path q c m t).2 := by
 induction t with
 | zero => exact ⟨hc,hm⟩
 | succ t ih =>
   have sum := (wrapped q _ _ ih.2 ih.1).1
   exact ⟨(wrapped q _ _ ih.1 ih.1).1,(wrapped q _ _ sum sum).1⟩

-- Clearing denominators commutes with the original positive cast.
theorem castEqual (a b c d : Nat) (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d)
 (cross : a*d=c*b) :
 ExactOperations.castPositive (normalizePositive a b ha hb) =
 ExactOperations.castPositive (normalizePositive c d hc hd) := by
 rw [normalizedCast,normalizedCast]
 have numerator : d*ExactCast.castNumerator a b = b*ExactCast.castNumerator c d := by
   rw [← castScale d a b hd hb,← castScale b c d hb hd,Nat.mul_comm d a,cross,
       Nat.mul_comm c b,Nat.mul_comm d b]
 exact (normalizationScale d _ _ hd (ExactCast.castPositive a b ha hb)
   (ExactCast.castWithinOne a b hb)).symm.trans
   (normalizationByFactors _ _ _ _ b _ _ _ _ numerator (Nat.mul_comm d b))

theorem sumCross (a b q : Nat) (x y : Part)
 (hx : a*x.denominator=x.numerator*q) (hy : b*y.denominator=y.numerator*q) :
 (x.numerator*y.denominator+y.numerator*x.denominator)*q =
 (a+b)*(x.denominator*y.denominator) := by
 rw [addMul,addMul a b]
 have first : x.numerator*y.denominator*q = a*(x.denominator*y.denominator) := by
   rw [mulAssoc,Nat.mul_comm y.denominator q,← mulAssoc,← hx,mulAssoc]
 have second : y.numerator*x.denominator*q = b*(x.denominator*y.denominator) := by
   rw [mulAssoc,Nat.mul_comm x.denominator q,← mulAssoc,← hy,mulAssoc,Nat.mul_comm y.denominator x.denominator]
 rw [first,second]

def point (q a : Nat) (h : valid q a) := divisionPoint q a h.1 h.2

theorem rotationOnGrid (q a b : Nat) (ha : valid q a) (hb : valid q b) :
 rotate (point q a ha) (point q b hb) = point q (wrap q (a+b)) (wrapped q a b ha hb).1 := by
 have hq := Nat.lt_of_lt_of_le ha.1 ha.2
 have cross := sumCross a b q (point q a ha) (point q b hb)
   (normalizedValuePreserved a q ha.1 hq) (normalizedValuePreserved b q hb.1 hq)
 unfold rotate
 let x := point q a ha
 let y := point q b hb
 have num := Nat.add_pos_left (Nat.mul_pos x.positive (denominatorPositive y)) (y.numerator*x.denominator)
 have den := Nat.mul_pos (denominatorPositive x) (denominatorPositive y)
 rw [castEqual _ _ (a+b) q num den (Nat.add_pos_left ha.1 b) hq cross,normalizedCast]
 exact divisionPointCongr q _ _ _ _ _ _ (wrapped q a b ha hb).2.symm

theorem foldOnGrid (q a : Nat) (ha : valid q a) :
 foldPart (point q a ha) = point q (twice q a) (wrapped q a a ha ha).1 := by
 unfold point divisionPoint
 rw [foldNormalized]
 exact divisionPointCongr q _ _ _ _ _ _ (wrapped q a a ha ha).2.symm

def coupled : Nat → Part × Part → Part × Part
 | 0,x => x
 | t+1,x =>
   let y := coupled t x
   (foldPart y.1,foldPart (rotate y.2 y.1))

theorem exactGrid (q c m t : Nat) (hc : valid q c) (hm : valid q m) :
 coupled t (point q c hc,point q m hm) =
 (point q (path q c m t).1 (pathValid q c m t hc hm).1,
  point q (path q c m t).2 (pathValid q c m t hc hm).2) := by
 induction t with
 | zero => rfl
 | succ t ih =>
   rw [coupled,ih]
   dsimp only
   rw [rotationOnGrid,foldOnGrid,foldOnGrid] <;> rfl

-- Congruence arithmetic uses the project's constructive remainder lemmas.
theorem reduceLeft (a b q : Nat) (hq : 0<q) : (a%q+b)%q=(a+b)%q := by
 have e : a%q+b+q*(a/q)=a+b := by
   rw [Nat.add_assoc,Nat.add_comm b (q*(a/q)),← Nat.add_assoc,remainderQuotient a q hq]
 exact (moduloAddMultiple (a%q+b) q (a/q) hq).symm.trans (congrArg (fun z => z%q) e)

theorem sumResidue (a b x y q : Nat) (hq : 0<q) (ha : a%q=x%q) (hb : b%q=y%q) :
 (a+b)%q=(x+y)%q := by
 rw [← reduceLeft a b q hq,ha,reduceLeft x b q hq,Nat.add_comm x b,
     ← reduceLeft b x q hq,hb,reduceLeft y x q hq,Nat.add_comm y x]

theorem wrapResidue (q z : Nat) (hq : 0<q) : wrap q z % q = z%q := by
 unfold wrap
 by_cases h : q<z
 · rw [ite_eq_left h]
   exact (moduloRemoves z q hq (Nat.le_of_lt h)).symm
 · rw [ite_eq_right h]

theorem doubleResidue (q a b : Nat) (hq : 0<q) (same : a%q=b%q) :
 twice q a % q = (b*2)%q := by
 unfold twice
 rw [wrapResidue _ _ hq,Nat.mul_two]
 exact sumResidue a a b b q hq same same

theorem closedForm (q c m t : Nat) (hq : 0<q) :
 (path q c m t).1%q=(c*2^t)%q ∧
 (path q c m t).2%q=((m+t*c)*2^t)%q := by
 induction t with
 | zero =>
   rw [Nat.pow_zero,Nat.mul_one,Nat.zero_mul,Nat.add_zero,Nat.mul_one]
   exact ⟨rfl,rfl⟩
 | succ t ih =>
   have sum := sumResidue _ _ _ _ q hq ih.2 ih.1
   have wrappedSum := (wrapResidue q _ hq).trans sum
   constructor
   · rw [Nat.pow_succ,← mulAssoc c (2^t) 2]
     exact doubleResidue _ _ _ hq ih.1
   · rw [Nat.succ_mul t c,← Nat.add_assoc m (t*c) c,Nat.pow_succ,
         ← mulAssoc (m+t*c+c) (2^t) 2,addMul (m+t*c) c (2^t)]
     exact doubleResidue _ _ _ hq wrappedSum

theorem shiftSame (a b q : Nat) (hq : 0<q) : (a+b)%q=a%q ↔ q ∣ b := by
 constructor
 · intro same
   have h := equalRemainderDividesDifference (a+b) a q hq same
   have e := subtractCommonLeft a b 0
   rw [Nat.add_zero,Nat.sub_zero] at e
   rw [e] at h
   exact h
 · rintro ⟨k,hk⟩
   rw [hk,moduloAddMultiple _ _ _ hq]

theorem meeting (q c m t : Nat) (hc : valid q c) (hm : valid q m) :
 (path q c m t).2 = rankIterate m q t ↔ q ∣ t*c*2^t := by
 have hq := Nat.lt_of_lt_of_le hc.1 hc.2
 have hp := (pathValid q c m t hc hm).2
 have plain := iterateBounds m q t hm.1 hm.2
 have identity := (closedForm q c m t hq).2
 rw [addMul] at identity
 constructor
 · intro e
   rw [e,iterationRemainder m q t hq] at identity
   exact (shiftSame _ _ _ hq).mp identity.symm
 · intro h
   exact heldRemainderInjective _ _ q hp.1 plain.1 hp.2 plain.2
     (identity.trans (((shiftSame _ _ _ hq).mpr h).trans (iterationRemainder m q t hq).symm))

theorem oddMeetings (d c m t : Nat) (hd : 0<d) (odd : d%2=1)
 (hc : valid (c*d) c) (hm : valid (c*d) m) :
 (path (c*d) c m t).2 = rankIterate m (c*d) t ↔ d ∣ t := by
 have h := meeting (c*d) c m t hc hm
 rw [Nat.mul_comm t c,mulAssoc c t,Nat.mul_comm t (2^t)] at h
 constructor
 · intro same
   obtain ⟨k,hk⟩ := h.mp same
   rw [mulAssoc c d] at hk
   exact cancelReducedFactor _ _ _ hd (binaryPowerCoprimeOdd d t hd odd)
     ⟨k,Nat.eq_of_mul_eq_mul_left hc.1 hk⟩
 · intro divides
   obtain ⟨k,hk⟩ := dividesProduct d (2^t) t divides
   exact h.mpr ⟨k,by rw [hk,mulAssoc c d]⟩

-- Equality of the original normalized fractions reflects equality of ranks.
theorem rationalRanks (q c m t : Nat) (hc : valid q c) (hm : valid q m) :
 (coupled t (point q c hc,point q m hm)).2 = walk t (point q m hm) ↔
 (path q c m t).2 = rankIterate m q t := by
 rw [exactGrid]
 have a := (pathValid q c m t hc hm).2
 have b := iterateBounds m q t hm.1 hm.2
 change divisionPoint q _ a.1 a.2 = walk t (state m q hm.1 hm.2) ↔ _
 rw [actualWalk]
 exact ⟨divisionPointInjective q _ _ a.1 b.1 a.2 b.2,
        divisionPointCongr q _ _ a.1 b.1 a.2 b.2⟩

theorem rationalMeeting (q c m t : Nat) (hc : valid q c) (hm : valid q m) :
 (coupled t (point q c hc,point q m hm)).2 = walk t (point q m hm) ↔ q ∣ t*c*2^t :=
 (rationalRanks q c m t hc hm).trans (meeting q c m t hc hm)

theorem rationalOddMeetings (d c m t : Nat) (hd : 0<d) (odd : d%2=1)
 (hc : valid (c*d) c) (hm : valid (c*d) m) :
 (coupled t (point (c*d) c hc,point (c*d) m hm)).2 = walk t (point (c*d) m hm) ↔ d ∣ t :=
 (rationalRanks _ _ _ _ hc hm).trans (oddMeetings d c m t hd odd hc hm)

theorem firstReturn (d c m : Nat) (hd : 1<d) (odd : d%2=1)
 (hc : valid (c*d) c) (hm : valid (c*d) m) :
 let x := (point (c*d) c hc,point (c*d) m hm)
 (coupled 1 x).2 ≠ walk 1 x.2 ∧ (coupled d x).2 = walk d x.2 ∧
 (∀ t, 0<t → (coupled t x).2 = walk t x.2 → d≤t) := by
 have pos := Nat.lt_trans (Nat.zero_lt_succ 0) hd
 have law := fun t => rationalOddMeetings d c m t pos odd hc hm
 exact ⟨fun h => Nat.not_le_of_gt hd (divisorBound d 1 (Nat.zero_lt_succ 0) ((law 1).mp h)),
   (law d).mpr ⟨1,(Nat.mul_one d).symm⟩,
   fun t ht h => divisorBound d t ht ((law t).mp h)⟩

-- The source tests equality before each update, including the last update.
def takeStep (q : Nat) (x : Nat × Nat) : Option (Nat × Nat) :=
 (evolve q x.1 x.2 "take").map (fun y => (twice q x.1,y))

theorem quarterTake :
 takeStep 12 (4,3) = some (8,2) ∧ takeStep 12 (8,2) = some (4,12) ∧
 takeStep 12 (4,12) = some (8,4) ∧ takeStep 12 (8,4) = some (4,8) ∧
 takeStep 12 (4,8) = some (8,8) ∧ takeStep 12 (8,8) = none :=
 ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

end HistoricalRotation
