import SFT.Chemistry.MolecularGraphRuntime
import SFT.Chemistry.MolecularGraphFiniteWord
namespace SFT.Chemistry.MolecularGraphIsomorphism
open MolecularGraphCarrier MolecularGraphEnumeration MolecularGraphCanonical MolecularGraphWordOrder
-- V3 graph_isomorphic compares the two complete canonical words.
def compareWords (left right : Code) : Bool := codeLE left right && codeLE right left

theorem comparisonReflexive (word : Code) : compareWords word word=true := by
 unfold compareWords
 rw [codeOrder.reflexive]
 rfl

theorem comparisonSound (left right : Code) (passed : compareWords left right=true) : left=right := by
 unfold compareWords at passed
 cases h : codeLE left right <;> cases j : codeLE right left
 · rw [h,j] at passed; cases passed
 · rw [h,j] at passed; cases passed
 · rw [h,j] at passed; cases passed
 · exact codeOrder.antisymmetric left right h j

theorem comparisonComplete (left right : Code) (same : left=right) : compareWords left right=true := by
 cases same
 exact comparisonReflexive left

theorem comparisonExact (left right : Code) : compareWords left right=true ↔ left=right :=
 ⟨comparisonSound left right,comparisonComplete left right⟩

theorem comparisonSymmetric (left right : Code) : compareWords left right=compareWords right left := by
 unfold compareWords
 cases codeLE left right <;> cases codeLE right left <;> rfl

theorem comparisonTransitive (a b c : Code) (ab : compareWords a b=true) (bc : compareWords b c=true) :
 compareWords a c=true := comparisonComplete a c ((comparisonSound a b ab).trans (comparisonSound b c bc))

theorem comparisonRejectsDistinction (left right : Code) (different : left≠right) : compareWords left right=false := by
 cases h : compareWords left right with
 | false=>rfl
 | true=>exact False.elim (different (comparisonSound left right h))

theorem runtimeUsesExactComparison (left right : Graph) :
 MolecularGraphRuntime.graphIsomorphic left right=
 (do let a ← MolecularGraphRuntime.canonicalGraphCode left
     let b ← MolecularGraphRuntime.canonicalGraphCode right
     pure (compareWords a b)) := rfl

theorem successfulTraceDecision (left right : Graph) (steps : Nat) (a b : Code)
 (leftReturned : canonicalGraphCodeAt left steps=some (.ok a))
 (rightReturned : canonicalGraphCodeAt right steps=some (.ok b)) :
 graphIsomorphicAt left right steps=some (.ok (compareWords a b)) := by
 unfold graphIsomorphicAt
 rw [leftReturned,rightReturned]
 rfl

theorem successfulTraceAccepted (left right : Graph) (steps : Nat) (a b : Code)
 (leftReturned : canonicalGraphCodeAt left steps=some (.ok a))
 (rightReturned : canonicalGraphCodeAt right steps=some (.ok b)) :
 graphIsomorphicAt left right steps=some (.ok true) ↔ a=b := by
 rw [successfulTraceDecision left right steps a b leftReturned rightReturned]
 constructor
 · intro h
   exact comparisonSound a b (Except.ok.inj (Option.some.inj h))
 · intro same
   rw [comparisonComplete a b same]
end SFT.Chemistry.MolecularGraphIsomorphism
