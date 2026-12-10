import SFT.Historical.Collapse
import SFT.Historical.Derivation
import SFT.Foundation.FoldUniform

namespace HistoricalMemory
open HistoricalFidelity HistoricalCollapse SFT.Foundation.ExactOperations
open SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactValueIdentity
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

-- Represent M in [0,1) by its complement C = 1-M in (0,1].
-- Empty memory is C = ONE. This permits exact reduced rational arithmetic
-- even when the register is empty. The second coordinate is one fraction.
abbrev Register := Part × Part

-- M' = (M+b)/2 means C' = C/2 for b=true and (C+1)/2 otherwise.
-- These are precisely the two preimages already used by RED-3.
def push (c : Part) (b : Bool) := undo c (!b)
def top (c : Part) := !(bit c)
def advance (observe : Part → Bool) (r : Register) : Register :=
 (foldPart r.1, push r.2 (observe r.1))

-- Bind the preimage implementation to the actual rational shift formula.
-- For C=i/n, a recorded one gives i/(2n), a zero gives (i+n)/(2n).
open SFT.Foundation.FoldUniform SFT.Foundation.FoldFibres
theorem packedFormula (c : Part) :
 push c true = divisionPoint (c.denominator+c.denominator) c.numerator c.positive
   (Nat.le_trans c.throughOne (Nat.le_add_right _ _)) ∧
 push c false = divisionPoint (c.denominator+c.denominator) (c.numerator+c.denominator)
   (Nat.add_pos_left c.positive _) (Nat.add_le_add_right c.throughOne _) := by
 let n := c.denominator
 let i := c.numerator
 let upper := divisionPoint (n+n) (i+n) (Nat.add_pos_left c.positive n)
   (Nat.add_le_add_right c.throughOne n)
 have image : foldPart upper = c :=
   (upperIndexImage n i c.positive c.throughOne).trans
     (normalizedRepresents i n c.positive c.throughOne c rfl)
 refine ⟨rfl,?_⟩
 cases preimageExhaustion upper c image with
 | inr e => exact e.symm
 | inl e =>
   have bad := divisionPointInjective (n+n) (i+n) i (Nat.add_pos_left c.positive n)
     c.positive (Nat.add_le_add_right c.throughOne n)
     (Nat.le_trans c.throughOne (Nat.le_add_right n n)) e
   exact False.elim (Nat.ne_of_gt (Nat.lt_add_of_pos_right (denominatorPositive c)) bad)

theorem popPush (c : Part) (b : Bool) :
 top (push c b) = b ∧ foldPart (push c b) = c := by
 unfold top push
 rw [storedUndo,forwardUndo]
 cases b <;> exact ⟨rfl,rfl⟩

theorem pushPop (c : Part) : push (foldPart c) (top c) = c := by
 unfold push top
 have twice : ∀ b : Bool, (!(!b)) = b := by intro b; cases b <;> rfl
 rw [twice,inverse]

def run (f : Register → Register) : Nat → Register → Register
 | 0,r => r
 | n+1,r => f (run f n r)

theorem runAdd (f : Register → Register) (i n : Nat) (r : Register) :
 run f (i+n) r = run f n (run f i r) := by
 induction n with
 | zero => rfl
 | succ n ih => rw [Nat.add_succ,run,ih,run]

theorem runFirst (f : Register → Register) (n : Nat) (r : Register) :
 run f (n+1) r = run f n (f r) := by
 rw [Nat.add_comm n 1]
 exact runAdd f 1 n r

theorem coordinate (observe : Part → Bool) (n : Nat) (r : Register) :
 (run (advance observe) n r).1 = walk n r.1 := by
 induction n with
 | zero => rfl
 | succ n ih =>
   change foldPart (run (advance observe) n r).1 = foldPart (walk n r.1)
   rw [ih]

-- Most recent bit first, exactly the order in which the source reads M.
def readBits : Nat → Part → List Bool
 | 0,_ => []
 | n+1,c => top c :: readBits n (foldPart c)
def emitted (observe : Part → Bool) (x : Part) : Nat → List Bool
 | 0 => []
 | n+1 => observe (walk n x) :: emitted observe x n

theorem everyRecordedBit (observe : Part → Bool) (n : Nat) (r : Register) :
 readBits n (run (advance observe) n r).2 = emitted observe r.1 n := by
 induction n with
 | zero => rfl
 | succ n ih =>
   let y := run (advance observe) n r
   have h := popPush y.2 (observe y.1)
   change readBits (n+1) (push y.2 (observe y.1)) = emitted observe r.1 (n+1)
   rw [readBits,h.1,h.2,emitted]
   change observe (run (advance observe) n r).1 ::
     readBits n (run (advance observe) n r).2 = _
   rw [coordinate,ih]

-- The original permanent-field, retrieval and black-hole programs record
-- the midpoint as true and choose half when the current state equals ONE.
def inclusive (x : Part) := decide (x.denominator ≤ x.numerator+x.numerator)
def originalBack (r : Register) : Register :=
 ((if r.1.denominator = 1 then R(1,2) else undo r.1 (top r.2)), foldPart r.2)

theorem denominatorOne (x : Part) (h : x.denominator = 1) : x = one := by
 have bound := x.throughOne
 rw [h] at bound
 exact partEquality x one (Nat.le_antisymm bound x.positive) h

theorem midpoint (x : Part) (h : x.numerator+x.numerator=x.denominator) :
 x = R(1,2) := by
 symm
 apply normalizedRepresents 1 2 (by decide) (by decide) x
 rw [Nat.one_mul,Nat.mul_two,h]

theorem onlyMidpointChanges (x : Part) : inclusive x ≠ bit x ↔ x = R(1,2) := by
 constructor
 · intro different
   cases Nat.lt_or_ge x.denominator (x.numerator+x.numerator) with
   | inl gt =>
     apply False.elim
     apply different
     unfold inclusive bit
     rw [decide_eq_true (Nat.le_of_lt gt),decide_eq_true gt]
   | inr le =>
     cases Nat.lt_or_eq_of_le le with
     | inr eq => exact midpoint x eq
     | inl lt =>
       apply False.elim
       apply different
       unfold inclusive bit
       rw [decide_eq_false (Nat.not_le_of_gt lt),decide_eq_false (Nat.not_lt_of_ge le)]
 · intro eq
   subst x
   intro impossible
   change true = false at impossible
   cases impossible

theorem sameAwayFromMidpoint (x : Part) (h : (foldPart x).denominator ≠ 1) :
 inclusive x = bit x := by
 by_cases equal : inclusive x = bit x
 · exact equal
 · have e := (onlyMidpointChanges x).mp equal
   rw [e] at h
   exact False.elim (h rfl)

-- The entire rational memory agrees between conventions until the first
-- arrival at ONE. For non-dyadic states the condition holds at every depth.
theorem sameRegister (r : Register) (n : Nat)
 (away : ∀ j, j ≤ n → (walk j r.1).denominator ≠ 1) :
 run (advance inclusive) n r = run (advance bit) n r := by
 induction n with
 | zero => rfl
 | succ n ih =>
   have prior := ih (fun j hj => away j (Nat.le_trans hj (Nat.le_succ n)))
   let y := run (advance bit) n r
   have bound : (foldPart y.1).denominator ≠ 1 := by
     change (foldPart (run (advance bit) n r).1).denominator ≠ 1
     rw [coordinate]
     exact away (n+1) (Nat.le_refl _)
   change advance inclusive (run (advance inclusive) n r) = advance bit y
   rw [prior]
   change (foldPart y.1,push y.2 (inclusive y.1)) = (foldPart y.1,push y.2 (bit y.1))
   rw [sameAwayFromMidpoint y.1 bound]

theorem nonDyadicAgreement (p d a n : Nat) (hp : 0<p) (hd : 0<d) (odd : d%2=1)
 (bound : p≤2^a*d) (reduced : Nat.gcd p (2^a*d)=1) (nontrivial : d ≠ 1) (c : Part) :
 let r := (state p (2^a*d) hp bound,c)
 run (advance inclusive) n r = run (advance bit) n r := by
 dsimp only
 apply sameRegister
 intro j _ hit
 exact nontrivial ((reachesOneExactly p d a j hp hd odd bound reduced).mp hit).1

theorem originalStep (x c : Part) (h : x ≠ one) :
 originalBack (advance inclusive (x,c)) = (x,c) := by
 have stored := popPush c (inclusive x)
 unfold originalBack advance
 dsimp only
 rw [stored.1,stored.2]
 by_cases endPoint : (foldPart x).denominator = 1
 · rw [ite_eq_left endPoint]
   have e := inverse x
   rw [denominatorOne _ endPoint] at e
   cases b : bit x <;> rw [b] at e
   · exact congrArg (fun y => (y,c)) (show R(1,2) = x from e)
   · exact False.elim (h e.symm)
 · rw [ite_eq_right endPoint,sameAwayFromMidpoint x endPoint,inverse]

-- Recover any earlier time i from the single final pair at i+n.
theorem originalQuery (r : Register) (i n : Nat)
 (valid : ∀ j, j < i+n → walk j r.1 ≠ one) :
 run originalBack n (run (advance inclusive) (i+n) r) = run (advance inclusive) i r := by
 induction n with
 | zero => rfl
 | succ n ih =>
   rw [Nat.add_succ,runFirst originalBack]
   let y := run (advance inclusive) (i+n) r
   have hx : y.1 ≠ one := by
     intro e
     exact valid (i+n) (Nat.lt_succ_self _) ((coordinate inclusive (i+n) r).symm.trans e)
   have back : originalBack (advance inclusive y) = y := originalStep y.1 y.2 hx
   change run originalBack n (originalBack (advance inclusive y)) = _
   rw [back]
   exact ih (fun j hj => valid j (Nat.lt_succ_of_lt hj))

theorem sourceDomain (p d a i n : Nat) (hp : 0<p) (hd : 0<d) (odd : d%2=1)
 (bound : p≤2^a*d) (reduced : Nat.gcd p (2^a*d)=1) (c : Part)
 (domain : d ≠ 1 ∨ i+n ≤ a) :
 let r := (state p (2^a*d) hp bound,c)
 run originalBack n (run (advance inclusive) (i+n) r) = run (advance inclusive) i r := by
 dsimp only
 apply originalQuery
 intro j hj e
 have den : (walk j (state p (2^a*d) hp bound)).denominator = 1 :=
   congrArg Part.denominator e
 have hit := (reachesOneExactly p d a j hp hd odd bound reduced).mp den
 cases domain with
 | inl h => exact h hit.1
 | inr h => exact Nat.not_lt_of_ge hit.2 (Nat.lt_of_lt_of_le hj h)

-- Apply the author's RED-3 bit to the same packed register.
def strictBack (r : Register) : Register := (undo r.1 (top r.2),foldPart r.2)

theorem backwardForward (r : Register) : strictBack (advance bit r) = r := by
 have h := popPush r.2 (bit r.1)
 unfold strictBack advance
 dsimp only
 rw [h.1,h.2,inverse]

theorem forwardBackward (r : Register) : advance bit (strictBack r) = r := by
 unfold advance strictBack
 dsimp only
 rw [forwardUndo,storedUndo,pushPop]

theorem cancelRuns (f g : Register → Register) (h : ∀ r, g (f r) = r)
 (n : Nat) (r : Register) : run g n (run f n r) = r := by
 induction n with
 | zero => rfl
 | succ n ih =>
   rw [runFirst g]
   change run g n (g (f (run f n r))) = r
   rw [h,ih]

theorem bothDirections (n : Nat) (r : Register) :
 run strictBack n (run (advance bit) n r) = r ∧
 run (advance bit) n (run strictBack n r) = r :=
 ⟨cancelRuns _ _ backwardForward n r,cancelRuns _ _ forwardBackward n r⟩

theorem strictQuery (r : Register) (i n : Nat) :
 run strictBack n (run (advance bit) (i+n) r) = run (advance bit) i r := by
 rw [runAdd]
 exact (bothDirections n _).1

theorem originalCollision (c : Part) :
 advance inclusive (R(1,2),c) = advance inclusive (one,c) := by
 unfold advance
 dsimp only
 have h : inclusive R(1,2) = inclusive one := by decide
 rw [h]
 rfl

theorem originalStepExactly (x c : Part) :
 originalBack (advance inclusive (x,c)) = (x,c) ↔ x ≠ one := by
 constructor
 · intro recovered eq
   subst x
   have distinct : R(1,2) ≠ one := by
     intro same
     have bad : (2 : Nat) = 1 := congrArg Part.denominator same
     exact Nat.ne_of_gt (by decide : 1<2) bad
   rw [← originalCollision c,originalStep _ c distinct] at recovered
   have bad : (2 : Nat) = 1 := congrArg (fun r : Register => r.1.denominator) recovered
   exact Nat.ne_of_gt (by decide : 1<2) bad
 · exact originalStep x c

theorem quarterBoundary :
 run (advance inclusive) 2 (R(1,4),one) = (one,R(1,2)) ∧
 run originalBack 2 (one,R(1,2)) = (R(1,4),one) ∧
 run (advance inclusive) 3 (R(1,4),one) = (one,R(1,4)) ∧
 run originalBack 3 (one,R(1,4)) = (R(3,8),one) ∧
 run (advance bit) 3 (R(1,4),one) = (one,R(1,2)) ∧
 run strictBack 3 (one,R(1,2)) = (R(1,4),one) := by
 repeat' first | constructor | rfl

-- If ONE keeps its original bit, any reversible shift of this form must
-- assign the opposite bit to half. This isolates the change at the boundary.
theorem midpointRequired (observe : Part → Bool) (back : Register → Register)
 (recovers : ∀ r, back (advance observe r) = r) (atOne : observe one = true) :
 observe R(1,2) = false := by
 cases h : observe R(1,2) with
 | false => rfl
 | true =>
   have same : advance observe (R(1,2),one) = advance observe (one,one) := by
     unfold advance
     dsimp only
     rw [h,atOne]
     rfl
   have e := congrArg back same
   rw [recovers,recovers] at e
   have bad : (2 : Nat) = 1 := congrArg (fun r : Register => r.1.denominator) e
   exact False.elim (Nat.ne_of_gt (by decide : 1<2) bad)

-- Reproduce the source battery. Count the denominator's powers of two
-- independently of the first repeated state, as in analyze_trajectory.
def factors : Nat → Nat → Nat × Nat
 | 0,d => (0,d)
 | fuel+1,d =>
   if d%2 = 0 then
     let rest := factors fuel (d/2)
     (rest.1+1,rest.2)
   else (0,d)

def cycleStates : Nat → Part → List Part
 | 0,_ => []
 | n+1,x =>
   let rest := cycleStates n (foldPart x)
   if rest.any (unison x) then rest else x::rest

def battery := [R(3,20),R(5,7),R(7,12),R(11,30),R(1,4),R(3,14),R(13,31),R(1,3)]

-- Columns are transient, period, final state, complement of memory,
-- recovered state and the original conjunction of verdict checks.
def study (x : Part) : Nat × Nat × Part × Part × Part × Bool :=
 let (k,period) := match HistoricalDerivation.orbit x 199 with
   | some o => (o.start,o.period)
   | none => (200,1)
 let (a,d) := factors x.denominator x.denominator
 let final := run (advance inclusive) (k+period) (x,one)
 let recovered := (run originalBack (k+period) final).1
 let passed := 2^a*d == x.denominator && a == k &&
   (d == 1 || (2^period-1)%d == 0) && unison recovered x &&
   (cycleStates (period+1) final.1).length == period
 (k,period,final.1,final.2,recovered,passed)

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
theorem allEight : battery.map study =
 [(2,4,R(3,5),R(7,16),R(3,20),true),
  (0,3,R(5,7),R(3,8),R(5,7),true),
  (2,2,R(1,3),R(7,16),R(7,12),true),
  (1,4,R(11,15),R(3,16),R(11,30),true),
  (2,1,one,R(1,4),R(3,8),false),
  (1,3,R(3,7),R(1,4),R(3,14),true),
  (0,5,R(13,31),R(5,16),R(13,31),true),
  (0,2,R(1,3),R(1,2),R(1,3),true)] := rfl

theorem originalBuffers :
 run (advance inclusive) 6 (R(3,5),one) = (R(2,5),R(39,64)) ∧
 run (advance inclusive) 8 (R(5,7),one) = (R(6,7),R(147,256)) ∧
 run (advance inclusive) 10 (R(7,15),one) = (R(13,15),R(137,512)) ∧
 run (advance inclusive) 12 (R(17,30),one) = (R(1,15),R(1911,4096)) ∧
 (run originalBack 7 (R(1,15),R(1911,4096))).1 = R(2,15) := by
 repeat' first | constructor | rfl

end HistoricalMemory
