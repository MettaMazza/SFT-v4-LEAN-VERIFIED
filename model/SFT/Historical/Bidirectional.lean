import SFT.Historical.Search
namespace HistoricalSearch
open HistoricalDerivation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

def part? (p q : Nat) : Option Part :=
 if h : 0<p then if k : p≤q then some (normalizePart p q h k) else none else none

def preimages (x : Part) (n : Nat) : List Part :=
 (List.range n).filterMap fun k =>
   part? (k*x.denominator+x.numerator) (n*x.denominator)

def sum? (x y : Part) :=
 part? (x.numerator*y.denominator+y.numerator*x.denominator) (x.denominator*y.denominator)

abbrev Forward := Part × Proof
abbrev Backward := Part × (Proof → Proof)

def lookup (xs : List (Part × α)) (x : Part) : Option α :=
 (xs.find? fun t => unison t.1 x).map Prod.snd

def difference (a b : Forward) : Option Forward :=
 match takePart a.1 b.1 with
 | .ok x => some (x,.take a.2 b.2)
 | .error _ => (takePart b.1 a.1).toOption.map fun x => (x,.take b.2 a.2)

def inverse (b : Backward) (known : List Forward) : List Backward :=
 let folds := (preimages b.1 2).map fun x => (x,fun p => b.2 (.fold p))
 folds ++ known.filterMap (fun a => (sum? b.1 a.1).map fun x => (x,fun p => b.2 (.take p a.2)))

set_option genInjectivity false in
structure State where
 known : List Forward
 back : List Backward
 nextF : List Forward := []
 nextB : List Backward := []
 found : Option Proof := none

theorem State.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : State.mk x0 x1 x2 x3 x4 = State.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem State.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : State.mk x0 x1 x2 x3 x4 = State.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def untilFound (f : State → α → State) : State → List α → State
 | s,[] => s
 | s,a::as => if s.found.isSome then s else untilFound f (f s a) as

def addForward (s : State) (a : Forward) : State :=
 if s.found.isSome || (lookup s.known a.1).isSome then s
 else match lookup s.back a.1 with
 | some finish => {s with found := some (finish a.2)}
 | none => {s with known := s.known ++ [a], nextF := s.nextF ++ [a]}

def expandForward (fuel : Nat) (ds : List Nat) (s : State) (a : Forward) :=
 let t := addForward s (foldPart a.1,.fold a.2)
 let u := untilFound (fun v b => match difference a b with
   | none => v
   | some d => addForward v d) t t.known
 untilFound (fun v n => untilFound (fun w x =>
   if (lookup w.known x).isNone && (orbit x fuel).isSome then addForward w (x,.hypothesis x)
   else w) v (preimages a.1 n)) u ds

def addBackward (s : State) (b : Backward) : State :=
 if (lookup s.back b.1).isSome then s
 else match lookup s.known b.1 with
 | some p => {s with found := some (b.2 p)}
 | none => {s with back := s.back ++ [b], nextB := s.nextB ++ [b]}

def expandBackward (fuel : Nat) (ds : List Nat) (s : State) (b : Backward) :=
 let t := untilFound addBackward s (inverse b s.known)
 if t.found.isNone && !ds.isEmpty && (orbit b.1 fuel).isSome then
   {t with found := some (b.2 (.hypothesis b.1))}
 else t

def rounds (fuel : Nat) (ds : List Nat) : Nat → State → Option Proof
 | 0,s => s.found
 | n+1,s =>
   let t := untilFound (expandForward fuel ds) {s with nextF := [], nextB := []} s.nextF
   let u := untilFound (expandBackward fuel ds) t s.nextB
   if u.found.isSome then u.found else rounds fuel ds n u

/-- Each backward node carries its entire path back to the target.
    Insertion order breaks ties formerly determined by Python set iteration. -/
def candidate (target : Part) (depth fuel : Nat) (divisors : List Nat) : Option Proof :=
 if unison target one then some .unit else
 let f : List Forward := [(one,.unit)]
 let b : List Backward := [(target,id)]
 rounds fuel divisors (depth/2+1) {known := f,back := b,nextF := f,nextB := b}

def checked (fuel : Nat) (x : Part) : Option Proof → Option Proof
 | none => none
 | some p => if matchesTarget fuel x p then some p else none

def findDerivation (target : Part) (depth := 4) (divisors := [2,3,5]) (fuel := 1500000) :=
 checked fuel target (candidate target depth fuel divisors)

theorem checkedSound (n : Nat) (x : Part) (q : Option Proof) (p : Proof)
 (h : checked n x q = some p) : matchesTarget n x p = true := by
 cases q with
 | none => cases h
 | some r =>
   change (if matchesTarget n x r then some r else none) = some p at h
   cases e : matchesTarget n x r with
   | false => rw [e] at h; cases h
   | true => rw [e] at h; cases h; exact e

theorem searchSound (x : Part) (depth fuel : Nat) (ds : List Nat) (p : Proof)
 (h : findDerivation x depth ds fuel = some p) : matchesTarget fuel x p = true :=
 checkedSound _ _ _ _ h

local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)
theorem inverseBoundary :
 preimages one 2 = [R(1,2),one] ∧ preimages R(3,5) 2 = [R(3,10),R(4,5)] ∧
 preimages one 0 = [] ∧ sum? R(4,5) R(1,2) = none := ⟨rfl,rfl,rfl,rfl⟩
end HistoricalSearch

namespace HistoricalSearch
open HistoricalDerivation SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

theorem exactResult (x : Part) (depth fuel : Nat) (ds : List Nat) (p : Proof)
 (h : findDerivation x depth ds fuel = some p) : verify fuel p = some x := by
 have t := searchSound x depth fuel ds p h
 unfold matchesTarget at t
 cases e : verify fuel p with
 | none => rw [e] at t; cases t
 | some y =>
   rw [e] at t
   have cross := (unisonIff x y).mp t
   rw [Nat.mul_comm x.denominator y.numerator] at cross
   exact congrArg some (ExactValueIdentity.reducedValueIdentity x y cross).symm

end HistoricalSearch
