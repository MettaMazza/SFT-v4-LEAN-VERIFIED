import SFT.Foundation.ExactOperations
namespace HistoricalVacuum
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)
def half := R(1,2)
def lower := R(1,3)
def sixth := R(1,6)
def upper := R(2,3)
set_option genInjectivity false in
structure Cycle where
 initial : Part
 residual : Part
 first : Part
 recurrent : Part
 second : Part
 final : Part

theorem Cycle.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Cycle.mk x0 x1 x2 x3 x4 x5 = Cycle.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Cycle.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Cycle.mk x0 x1 x2 x3 x4 x5 = Cycle.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Cycle.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def cycle : Except String Cycle := do
 let first ← takePart half lower
 let recurrent := foldPart lower
 let second ← takePart recurrent half
 let final ← takePart recurrent second
 return ⟨half,lower,first,recurrent,second,final⟩

theorem exactCycle : cycle = .ok ⟨half,lower,sixth,upper,sixth,half⟩ := rfl
theorem combined :
 (sixth.numerator*sixth.denominator + sixth.numerator*sixth.denominator)*lower.denominator =
 lower.numerator*(sixth.denominator*sixth.denominator) := rfl
theorem directRepayment : takePart half sixth = .ok lower ∧ foldPart lower = upper := ⟨rfl,rfl⟩

def ready := ["ready","outward-port-armed","return-port-armed"]
def trace := ["initial-half-One","outward-third-plus-sixth","Fold-third-to-two-thirds",
 "return-half-plus-sixth","final-half-One"]
set_option genInjectivity false in
structure Ledger where
 vacuum : Part
 controller : List String
 outputs : List (Part × Part)
 audit : List (List String)

theorem Ledger.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Ledger.mk x0 x1 x2 x3 = Ledger.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Ledger.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Ledger.mk x0 x1 x2 x3 = Ledger.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Ledger.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def initial : Ledger := ⟨half,ready,[],[]⟩
def same (a b : Part) : Bool := a.numerator == b.numerator && a.denominator == b.denominator

def advance (l : Ledger) : Except String Ledger := do
 let c ← cycle
 unless same l.vacuum c.initial do throw "successive cycle boundary did not match"
 return ⟨c.final,l.controller,l.outputs ++ [(c.first,c.second)],l.audit ++ [trace]⟩

def run : Nat → Except String Ledger
 | 0 => .ok initial
 | n+1 => do advance (← run n)

def checked (n : Int) (isBool : Bool) : Except String Ledger :=
 if isBool || n<1 then .error "cycle count must be a positive finite count" else run n.toNat

def copies {α : Type} (x : α) : Nat → List α
 | 0 => []
 | n+1 => copies x n ++ [x]

theorem appendOne {α : Type} (xs : List α) (x : α) :
 (xs ++ [x]).length = xs.length+1 := by
 induction xs with
 | nil => rfl
 | cons y ys ih => exact congrArg Nat.succ ih

theorem countCopies {α : Type} (x : α) (n : Nat) : (copies x n).length=n := by
 induction n with
 | zero => rfl
 | succ n ih => rw [copies,appendOne,ih]

theorem repeatExact (n : Nat) :
 run n = .ok ⟨half,ready,copies (sixth,sixth) n,copies trace n⟩ := by
 induction n with
 | zero => rfl
 | succ n ih => rw [run,ih]; rfl

theorem boundary (n : Nat) :
 ∃ l, run (n+1) = .ok l ∧ l.vacuum=half ∧ l.controller=ready ∧
 l.outputs.length=n+1 ∧ l.audit.length=n+1 ∧ l≠initial := by
 refine ⟨_,repeatExact _,rfl,rfl,countCopies _ _,countCopies _ _,?_⟩
 intro h
 have e : (copies (sixth,sixth) (n+1)).length=0 :=
   congrArg (fun l : Ledger => l.outputs.length) h
 rw [countCopies] at e
 cases e

theorem guards :
 checked 0 false = .error "cycle count must be a positive finite count" ∧
 checked (-1) false = .error "cycle count must be a positive finite count" ∧
 checked 1 true = .error "cycle count must be a positive finite count" ∧
 advance ⟨lower,ready,[],[]⟩ = .error "successive cycle boundary did not match" :=
 ⟨rfl,rfl,rfl,rfl⟩
end HistoricalVacuum
