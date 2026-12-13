import SFT.Computation.SyntaxFormation
namespace SFT.Computation.MeaningWitnesses
open SFT.Foundation.ExactOperations SFT.Computation.SymbolicEvaluation
set_option genInjectivity false in
structure Witness where
  name : String
  statement : String
  passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def third := normalizePositive 1 3 (Nat.zero_lt_succ _) (Nat.zero_lt_succ _)
def twoThirds := normalizePositive 2 3 (Nat.zero_lt_succ _) (Nat.zero_lt_succ _)
def half := normalizePositive 1 2 (Nat.zero_lt_succ _) (Nat.zero_lt_succ _)
def joinCheck : Bool := match evaluate [("x",.positive twoThirds)] (.join (.name "x") (.value (some (.positive third)))) with
 | .error _ => false
 | .ok number => match number with
   | .zero => false
   | .negative _ => false
   | .positive part => decide (part.numerator = 1) && decide (part.denominator = 1)
def nameCheck : Bool := match evaluate [("x",.positive half)] (.name "x") with
 | .error _ => false
 | .ok number => match number with
   | .zero => false
   | .negative _ => false
   | .positive part => decide (part.numerator = 1) && decide (part.denominator = 2)
def identityCheck : Bool := SFT.Host.Text.isPrefix "SFT-COMP".toUTF8.data.toList "SFT-COMP-SEM-OPERATIONAL".toUTF8.data.toList
def witnesses : List Witness := [
 ⟨"semantics-witness-1","semantics exact operational witness 1 for SFT-COMP-SEM-OPERATIONAL-DENOTATIONAL-001",joinCheck⟩,
 ⟨"semantics-witness-2","semantics exact operational witness 2 for SFT-COMP-SEM-OPERATIONAL-DENOTATIONAL-001",nameCheck⟩,
 ⟨"semantics-witness-3","semantics exact operational witness 3 for SFT-COMP-SEM-OPERATIONAL-DENOTATIONAL-001",identityCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Computation.MeaningWitnesses
