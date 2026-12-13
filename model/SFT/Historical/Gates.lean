import SFT.Historical.Phase

namespace HistoricalGates
open HistoricalPhase SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
def lo := normalizePart 1 3 (by decide) (by decide)
def hi := normalizePart 2 3 (by decide) (by decide)
def bit (b : Bool) := if b then hi else lo

set_option genInjectivity false in
inductive Expr where
 | x | y | unit
 | fold (a : Expr)
 | rotate (a b : Expr)
 | take (a b : Expr)

theorem _root_.HistoricalGates.Expr.fold.inj : ∀ {a a_1 : HistoricalGates.Expr}, HistoricalGates.Expr.fold a = HistoricalGates.Expr.fold a_1 → a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalGates.Expr.fold.inj_iff : ∀ (a a_1 : HistoricalGates.Expr), HistoricalGates.Expr.fold a = HistoricalGates.Expr.fold a_1 ↔ a = a_1 := by
  intros
  constructor
  · exact HistoricalGates.Expr.fold.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalGates.Expr.rotate.inj : ∀ {a b a_1 b_1 : HistoricalGates.Expr},
  HistoricalGates.Expr.rotate a b = HistoricalGates.Expr.rotate a_1 b_1 → a = a_1 ∧ b = b_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalGates.Expr.rotate.inj_iff : ∀ (a b a_1 b_1 : HistoricalGates.Expr),
  HistoricalGates.Expr.rotate a b = HistoricalGates.Expr.rotate a_1 b_1 ↔ a = a_1 ∧ b = b_1 := by
  intros
  constructor
  · exact HistoricalGates.Expr.rotate.inj
  · rintro ⟨rfl, rfl⟩
    rfl

theorem _root_.HistoricalGates.Expr.take.inj : ∀ {a b a_1 b_1 : HistoricalGates.Expr},
  HistoricalGates.Expr.take a b = HistoricalGates.Expr.take a_1 b_1 → a = a_1 ∧ b = b_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalGates.Expr.take.inj_iff : ∀ (a b a_1 b_1 : HistoricalGates.Expr),
  HistoricalGates.Expr.take a b = HistoricalGates.Expr.take a_1 b_1 ↔ a = a_1 ∧ b = b_1 := by
  intros
  constructor
  · exact HistoricalGates.Expr.take.inj
  · rintro ⟨rfl, rfl⟩
    rfl

-- A failed Take has no successful evaluation.
inductive Eval (x y : Part) : Expr → Part → Prop where
 | xval : Eval x y .x x
 | yval : Eval x y .y y
 | unit : Eval x y .unit one
 | fold : Eval x y a u → Eval x y (.fold a) (foldPart u)
 | rot : Eval x y a u → Eval x y b v → Eval x y (.rotate a b) (rotate u v)
 | take : Eval x y a u → Eval x y b v → takePart u v = .ok w → Eval x y (.take a b) w

inductive Opp : Part → Part → Prop where
 | low : Opp lo hi
 | high : Opp hi lo
 | unit : Opp one one

theorem foldOpp (h : Opp a b) : Opp (foldPart a) (foldPart b) := by
 cases h
 · exact .high
 · exact .low
 · exact .unit

theorem rotOpp (h : Opp a b) (k : Opp c d) : Opp (rotate a c) (rotate b d) := by
 cases h <;> cases k <;> first | exact .low | exact .high | exact .unit

theorem takeOpp (h : Opp a b) (k : Opp c d)
 (u : takePart a c = .ok p) (v : takePart b d = .ok q) : Opp p q := by
 cases h <;> cases k <;> cases u <;> cases v
 · exact .high
 · exact .low

theorem opposite (hx : Opp x x') (hy : Opp y y')
 (h : Eval x y e u) (k : Eval x' y' e v) : Opp u v := by
 induction h generalizing v with
 | xval => cases k; exact hx
 | yval => cases k; exact hy
 | unit => cases k; exact .unit
 | fold _ ih => cases k with | fold t => exact foldOpp (ih t)
 | rot _ _ i j => cases k with | rot s t => exact rotOpp (i s) (j t)
 | take _ _ u i j => cases k with | take s t v => exact takeOpp (i s) (j t) u v

theorem flipBit (x : Bool) : Opp (bit x) (bit (!x)) := by
 cases x
 · exact .low
 · exact .high

theorem different (a b : Bool) (h : Opp (bit a) (bit b)) : b = !a := by
 have mirror : ∀ {x y}, Opp x y → unison y hi = unison x lo := by
   intro x y t
   cases t <;> rfl
 have left : unison (bit b) hi = b := by cases b <;> rfl
 have right : unison (bit a) lo = !a := by cases a <;> rfl
 exact left.symm.trans ((mirror h).trans right)

def realizes (e : Expr) (f : Bool → Bool → Bool) :=
 ∀ a b, Eval (bit a) (bit b) e (bit (f a b))

theorem selfDual (h : realizes e f) (a b : Bool) : f (!a) (!b) = !(f a b) :=
 different _ _ (opposite (flipBit a) (flipBit b) (h a b) (h (!a) (!b)))

theorem noAnd (e : Expr) : ¬ realizes e (fun a b => a && b) := by
 intro h
 cases selfDual h false true
theorem noOr (e : Expr) : ¬ realizes e (fun a b => a || b) := by
 intro h
 cases selfDual h false true
theorem noNand (e : Expr) : ¬ realizes e (fun a b => !(a && b)) := by
 intro h
 cases selfDual h false true
theorem noNor (e : Expr) : ¬ realizes e (fun a b => !(a || b)) := by
 intro h
 cases selfDual h false true
theorem noXor (e : Expr) : ¬ realizes e (fun a b => xor a b) := by
 intro h
 cases selfDual h false false

theorem projections : realizes .x (fun a _ => a) ∧ realizes .y (fun _ b => b) :=
 ⟨fun _ _ => .xval,fun _ _ => .yval⟩
theorem negations : realizes (.fold .x) (fun a _ => !a) ∧
 realizes (.fold .y) (fun _ b => !b) := by
 constructor
 · intro a b
   cases a <;> exact Eval.fold Eval.xval
 · intro a b
   cases b <;> exact Eval.fold Eval.yval

theorem mixed : rotate lo hi = one ∧ rotate hi lo = one ∧
 takePart one (rotate lo hi) = .error "Take requires the first exact part to be strictly larger" :=
 ⟨rfl,rfl,rfl⟩

/-- In order FF, FT, TF, TT the first two entries determine the last two.
    Together with projections and negations this exhausts the Boolean outputs. -/
theorem classification (h : realizes e f) :
 (f false false, f false true, f true false, f true true) =
 (f false false, f false true, !(f false true), !(f false false)) := by
 have a : f true true = !(f false false) := selfDual h false false
 have b : f true false = !(f false true) := selfDual h false true
 rw [a,b]

theorem takeNot : realizes (.take .unit .x) (fun a _ => !a) := by
 intro a b
 cases a <;> exact Eval.take Eval.unit Eval.xval rfl
end HistoricalGates
