import SFT.Historical.Coupling
import SFT.Physics.LandauerDemonLedgerDerivation

namespace HistoricalDemon
open SFT.Foundation ExactOperations ExactPartCarrier FoldDynamics FoldFibres FoldPhaseFull
set_option maxRecDepth 20000
set_option maxHeartbeats 4000000
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

def half := HistoricalCoupling.half
def one : Part := R(1,1)
def doubled (x : Part) := x.numerator+x.numerator

-- The V1 simulation records equality on the high side, but Take is strict.
def recorded (x : Part) : Bool := decide (x.denominator ≤ doubled x)
def upper (x : Part) : Bool := decide (x.denominator < doubled x)
def feedback (x : Part) : Except String Part := do
 let y ← if x.denominator < doubled x then takePart x half
          else if doubled x = x.denominator then pure one else pure x
 return foldPart y

theorem atHalf (x : Part) (h : doubled x = x.denominator) : x = half := by
 apply ExactValueIdentity.reducedValueIdentity
 change x.numerator*2 = 1*x.denominator
 rw [Nat.mul_two,Nat.one_mul]
 exact h

theorem feedbackIsFold (x : Part) : feedback x = .ok (foldPart x) := by
 unfold feedback
 by_cases h : x.denominator < doubled x
 · have guard : strictlyLarger x HistoricalCoupling.half := by
    change 1*x.denominator < x.numerator*2
    rw [Nat.one_mul,Nat.mul_two]
    exact h
   obtain ⟨y,take,image⟩ := HistoricalCoupling.stabilize x guard
   rw [if_pos h,half,take]
   change (Except.ok (foldPart y) : Except String Part) = .ok (foldPart x)
   rw [image]
 · rw [if_neg h]
   by_cases boundary : doubled x = x.denominator
   · rw [if_pos boundary,atHalf x boundary]
     rfl
   · rw [if_neg boundary]
     rfl

set_option genInjectivity false in
structure Trace where
 states : List Part
 bits : List Bool
 last : Part

theorem Trace.mk.inj {x0 x1 x2 y0 y1 y2} (h : Trace.mk x0 x1 x2 = Trace.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Trace.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Trace.mk x0 x1 x2 = Trace.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Trace.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def prepend (x : Part) (b : Bool) (tail : Trace) : Except String Trace :=
 .ok ⟨x::tail.states,b::tail.bits,tail.last⟩

def run (step : Part → Except String Part) (bit : Part → Bool) : Nat → Part → Except String Trace
 | 0,x => .ok ⟨[],[],x⟩
 | n+1,x => do
   let y ← step x
   run step bit n y >>= prepend x (bit x)

def direct (x : Part) : Except String Part := .ok (foldPart x)
theorem identicalTraces (bit : Part → Bool) (n : Nat) (x : Part) :
 run feedback bit n x = run direct bit n x := by
 induction n generalizing x with
 | zero => rfl
 | succ n ih =>
   rw [run,run,feedbackIsFold]
   change (run feedback bit n (foldPart x) >>= prepend x (bit x)) =
     (run direct bit n (foldPart x) >>= prepend x (bit x))
   rw [ih]

-- A known upper branch has a unique inverse. The lower branch has its own.
def recover (bit : Bool) (image : Part) : Part :=
 if bit then phaseAntipode (lowerPreimage image) else lowerPreimage image

theorem upperRecovered (x : Part) (h : x.denominator < doubled x) :
 recover true (foldPart x) = x := by
 have low := firstHalfRecovered (phaseAntipode x) (secondHalfPhaseOnFirst x h)
 rw [fullPhaseCollision] at low
 change phaseAntipode (lowerPreimage (foldPart x)) = x
 rw [low,fullPhaseInvolution]

theorem strictRecovered (x : Part) : recover (upper x) (foldPart x) = x := by
 unfold upper
 by_cases h : x.denominator < doubled x
 · rw [decide_eq_true h]
   exact upperRecovered x h
 · rw [decide_eq_false h]
   exact firstHalfRecovered x (Nat.le_of_not_gt h)

theorem upperInjective (x y : Part) (hx : x.denominator < doubled x)
    (hy : y.denominator < doubled y) (same : foldPart x = foldPart y) : x = y := by
 exact (upperRecovered x hx).symm.trans
   ((congrArg (recover true) same).trans (upperRecovered y hy))

theorem originalBitAwayFromTie (x : Part) (h : doubled x ≠ x.denominator) :
 recorded x = upper x := by
 unfold recorded upper
 by_cases a : x.denominator ≤ doubled x
 · rw [decide_eq_true a,decide_eq_true (Nat.lt_of_le_of_ne a (Ne.symm h))]
 · have hn : ¬ x.denominator < doubled x := fun lt => a (Nat.le_of_lt lt)
   rw [decide_eq_false a,decide_eq_false hn]

def observation (bit : Part → Bool) : Nat → Part → List Bool × Part
 | 0,x => ([],x)
 | n+1,x =>
   let later := observation bit n (foldPart x)
   (bit x::later.1,later.2)

theorem observedRun (bit : Part → Bool) (n : Nat) (x : Part) :
 ∃ t, run feedback bit n x = .ok t ∧ (t.bits,t.last) = observation bit n x := by
 induction n generalizing x with
 | zero => exact ⟨⟨[],[],x⟩,rfl,rfl⟩
 | succ n ih =>
   obtain ⟨t,success,obs⟩ := ih (foldPart x)
   refine ⟨⟨x::t.states,bit x::t.bits,t.last⟩,?_,?_⟩
   · rw [run,feedbackIsFold]
     change (run feedback bit n (foldPart x) >>= prepend x (bit x)) = _
     rw [success] <;> rfl
   · rw [observation,← obs] <;> rfl

def rewind : List Bool → Part → Part
 | [],x => x
 | b::bs,x => recover b (rewind bs x)

theorem strictHistoryRecovered (n : Nat) (x : Part) :
 rewind (observation upper n x).1 (observation upper n x).2 = x := by
 induction n generalizing x with
 | zero => rfl
 | succ n ih =>
   change recover (upper x) (rewind (observation upper n (foldPart x)).1
     (observation upper n (foldPart x)).2) = x
   rw [ih,strictRecovered]

def avoidsTie : Nat → Part → Prop
 | 0,_ => True
 | n+1,x => doubled x ≠ x.denominator ∧ avoidsTie n (foldPart x)

theorem originalHistoryRecovered (n : Nat) (x : Part) (h : avoidsTie n x) :
 rewind (observation recorded n x).1 (observation recorded n x).2 = x := by
 induction n generalizing x with
 | zero => rfl
 | succ n ih =>
   change doubled x ≠ x.denominator ∧ avoidsTie n (foldPart x) at h
   change recover (recorded x) (rewind (observation recorded n (foldPart x)).1
     (observation recorded n (foldPart x)).2) = x
   rw [ih _ h.2,originalBitAwayFromTie x h.1,strictRecovered]

theorem originalCollision (n : Nat) :
 observation recorded (n+1) half = observation recorded (n+1) one := by
 exact rfl

theorem noOriginalDecoder (n : Nat) (decode : List Bool × Part → Part)
    (correct : ∀ x, decode (observation recorded (n+1) x) = x) : False := by
 have collision := (correct half).symm.trans
   ((congrArg decode (originalCollision n)).trans (correct one))
 have impossible : (2 : Nat) = 1 := congrArg Part.denominator collision
 exact Nat.ne_of_gt (by decide : 1<2) impossible

-- Three original upper-half examples and the closed endpoint remain admitted.
theorem upperExamples :
 feedback R(3,4) = .ok half ∧ feedback R(5,8) = .ok R(1,4) ∧
 feedback R(7,8) = .ok R(3,4) ∧ feedback one = .ok one ∧
 feedback half = .ok one := ⟨rfl,rfl,rfl,rfl,rfl⟩

-- V2 used image 1/3. The later reset ledger uses image 1/2.
theorem atomicChecks :
 strictlyLarger one half ∧ half.numerator + half.numerator = half.denominator := by
 constructor
 · change 1*1 < 1*2
   decide
 · rfl

theorem twoResetExamples :
 foldPart R(1,6) = R(1,3) ∧ foldPart R(2,3) = R(1,3) ∧
 foldPart R(1,4) = half ∧ foldPart R(3,4) = half ∧
 recover true R(1,3) = R(2,3) ∧ recover true half = R(3,4) :=
 ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

-- On the specific V1 orbit the next state alone has a left inverse.
-- Each displayed transition reduces separately in the kernel.
def advance : Nat → Part → Part
 | 0,x => x
 | n+1,x => advance n (foldPart x)

theorem commute (n : Nat) (x : Part) :
 advance n (foldPart x) = foldPart (advance n x) := by
 induction n generalizing x with
 | zero => rfl
 | succ n ih => exact ih (foldPart x)

theorem cycleReturn : advance 36 R(1,109) = R(1,109) := by
 calc
  advance 36 R(1,109) = advance 35 R(2,109) := congrArg (advance 35) (show foldPart R(1,109) = R(2,109) from rfl)
  _ = advance 34 R(4,109) := congrArg (advance 34) (show foldPart R(2,109) = R(4,109) from rfl)
  _ = advance 33 R(8,109) := congrArg (advance 33) (show foldPart R(4,109) = R(8,109) from rfl)
  _ = advance 32 R(16,109) := congrArg (advance 32) (show foldPart R(8,109) = R(16,109) from rfl)
  _ = advance 31 R(32,109) := congrArg (advance 31) (show foldPart R(16,109) = R(32,109) from rfl)
  _ = advance 30 R(64,109) := congrArg (advance 30) (show foldPart R(32,109) = R(64,109) from rfl)
  _ = advance 29 R(19,109) := congrArg (advance 29) (show foldPart R(64,109) = R(19,109) from rfl)
  _ = advance 28 R(38,109) := congrArg (advance 28) (show foldPart R(19,109) = R(38,109) from rfl)
  _ = advance 27 R(76,109) := congrArg (advance 27) (show foldPart R(38,109) = R(76,109) from rfl)
  _ = advance 26 R(43,109) := congrArg (advance 26) (show foldPart R(76,109) = R(43,109) from rfl)
  _ = advance 25 R(86,109) := congrArg (advance 25) (show foldPart R(43,109) = R(86,109) from rfl)
  _ = advance 24 R(63,109) := congrArg (advance 24) (show foldPart R(86,109) = R(63,109) from rfl)
  _ = advance 23 R(17,109) := congrArg (advance 23) (show foldPart R(63,109) = R(17,109) from rfl)
  _ = advance 22 R(34,109) := congrArg (advance 22) (show foldPart R(17,109) = R(34,109) from rfl)
  _ = advance 21 R(68,109) := congrArg (advance 21) (show foldPart R(34,109) = R(68,109) from rfl)
  _ = advance 20 R(27,109) := congrArg (advance 20) (show foldPart R(68,109) = R(27,109) from rfl)
  _ = advance 19 R(54,109) := congrArg (advance 19) (show foldPart R(27,109) = R(54,109) from rfl)
  _ = advance 18 R(108,109) := congrArg (advance 18) (show foldPart R(54,109) = R(108,109) from rfl)
  _ = advance 17 R(107,109) := congrArg (advance 17) (show foldPart R(108,109) = R(107,109) from rfl)
  _ = advance 16 R(105,109) := congrArg (advance 16) (show foldPart R(107,109) = R(105,109) from rfl)
  _ = advance 15 R(101,109) := congrArg (advance 15) (show foldPart R(105,109) = R(101,109) from rfl)
  _ = advance 14 R(93,109) := congrArg (advance 14) (show foldPart R(101,109) = R(93,109) from rfl)
  _ = advance 13 R(77,109) := congrArg (advance 13) (show foldPart R(93,109) = R(77,109) from rfl)
  _ = advance 12 R(45,109) := congrArg (advance 12) (show foldPart R(77,109) = R(45,109) from rfl)
  _ = advance 11 R(90,109) := congrArg (advance 11) (show foldPart R(45,109) = R(90,109) from rfl)
  _ = advance 10 R(71,109) := congrArg (advance 10) (show foldPart R(90,109) = R(71,109) from rfl)
  _ = advance 9 R(33,109) := congrArg (advance 9) (show foldPart R(71,109) = R(33,109) from rfl)
  _ = advance 8 R(66,109) := congrArg (advance 8) (show foldPart R(33,109) = R(66,109) from rfl)
  _ = advance 7 R(23,109) := congrArg (advance 7) (show foldPart R(66,109) = R(23,109) from rfl)
  _ = advance 6 R(46,109) := congrArg (advance 6) (show foldPart R(23,109) = R(46,109) from rfl)
  _ = advance 5 R(92,109) := congrArg (advance 5) (show foldPart R(46,109) = R(92,109) from rfl)
  _ = advance 4 R(75,109) := congrArg (advance 4) (show foldPart R(92,109) = R(75,109) from rfl)
  _ = advance 3 R(41,109) := congrArg (advance 3) (show foldPart R(75,109) = R(41,109) from rfl)
  _ = advance 2 R(82,109) := congrArg (advance 2) (show foldPart R(41,109) = R(82,109) from rfl)
  _ = advance 1 R(55,109) := congrArg (advance 1) (show foldPart R(82,109) = R(55,109) from rfl)
  _ = advance 0 R(1,109) := congrArg (advance 0) (show foldPart R(55,109) = R(1,109) from rfl)
  _ = R(1,109) := rfl

theorem periodicAlongOrbit (n : Nat) :
 advance 36 (advance n R(1,109)) = advance n R(1,109) := by
 induction n with
 | zero => exact cycleReturn
 | succ n ih =>
   change advance 36 (advance n (foldPart R(1,109))) = advance n (foldPart R(1,109))
   rw [commute n,commute 36,ih]

theorem noBitNeededOnOrbit (n : Nat) :
 advance 35 (foldPart (advance n R(1,109))) = advance n R(1,109) :=
 periodicAlongOrbit n

-- Exact integer bounds on the displayed binary frequency entropy for
-- counts 49 and 51. Raising to the 200th power clears the log thresholds.

set_option maxRecDepth 100000 in
set_option maxHeartbeats 100000000 in
theorem frequencyRounding :
 2^19993 * (49^49 * 51^51)^200 < (100^100 : Nat)^200 ∧
 (100^100 : Nat)^200 < 2^19995 * (49^49 * 51^51)^200 := by decide
end HistoricalDemon
