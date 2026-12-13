import SFT.Applications.Discovery.AnchorCallbacks
namespace SFT.Applications.Discovery.Magnitude
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks

set_option genInjectivity false in
structure Polynomial where
 whole : Option Fraction
 terms : List (Int × Fraction)

theorem Polynomial.mk.inj {x0 x1 y0 y1} (h : Polynomial.mk x0 x1 = Polynomial.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Polynomial.mk.inj_iff {x0 x1 y0 y1} : Polynomial.mk x0 x1 = Polynomial.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Polynomial.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def power (x : Fraction) (n : Int) : Except String Fraction := do
 let y := (List.range n.natAbs).foldl (fun y _ => multiply y x) one
 if n < 0 then ratio one y else pure y
def peval (p : Polynomial) (x : Fraction) : Except String Fraction := do
 let parts := match p.whole with | none => [] | some c => [c]
 let terms ← p.terms.mapM (fun (pw,c) => do return multiply c (← power x pw))
 match parts ++ terms with
 | [] => .error "IndexError: list index out of range"
 | a::rest => pure (rest.foldl add a)
def order (p q : Polynomial) (x : Fraction) : Except String Bool := do return le (← peval p x) (← peval q x)
def certifies (p q : Polynomial) (lo hi : Fraction) : Except String Bool := do
 return (← order p q lo) != (← order p q hi)
def refine (p q : Polynomial) (lo hi : Fraction) (steps : Int) : Except String (Fraction × Fraction) :=
 (List.range steps.toNat).foldlM (fun (lo,hi) _ => do
  let mid := multiply (add lo hi) (fraction 1 2)
  if ← certifies p q lo mid then return (lo,mid) else return (mid,hi)) (lo,hi)
set_option genInjectivity false in
structure Value where
 p : Polynomial
 q : Polynomial
 lo : Fraction
 hi : Fraction

theorem Value.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Value.mk x0 x1 x2 x3 = Value.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Value.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Value.mk x0 x1 x2 x3 = Value.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Value.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def create (p q : Polynomial) (lo hi : Fraction) : Except String Value := do
 if ← certifies p q lo hi then return ⟨p,q,lo,hi⟩
 else .error "AssertionError: interval does not isolate a balance point"
def tighten (v : Value) (steps : Int) : Except String Value := do
 let (lo,hi) ← refine v.p v.q v.lo v.hi steps
 return {v with lo,hi}
def brackets (v : Value) : Fraction × Fraction := (v.lo,v.hi)
def above (v : Value) (r : Fraction) : Except String (Value × Bool) := do
 let v ← tighten v 40
 let answer ← if less r v.lo || less v.hi r then pure (less r v.lo) else certifies v.p v.q r v.hi
 return (v,answer)
def sqrtRelation (c : Fraction) : Polynomial × Polynomial :=
 (⟨none,[(2,one)]⟩,⟨some c,[]⟩)
end SFT.Applications.Discovery.Magnitude
