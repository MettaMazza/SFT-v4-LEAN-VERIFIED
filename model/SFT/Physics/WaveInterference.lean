import SFT.Physics.WaveSuperposition
namespace SFT.Physics.WaveInterference
open SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations

set_option genInjectivity false in
structure Predecessor (Cell Trace : Type) where
  cell : Cell
  fullTrace : Trace
  held : Orientation
  support : PositiveFraction

theorem Predecessor.mk.inj {Cell Trace : Type} {cell : Cell} {fullTrace : Trace} {held : SFT.Mathematics.FoldScalar.Orientation} {support : SFT.Foundation.ExactOperations.PositiveFraction} {cell_1 : Cell} {fullTrace_1 : Trace} {held_1 : SFT.Mathematics.FoldScalar.Orientation} {support_1 : SFT.Foundation.ExactOperations.PositiveFraction} (h : Predecessor.mk cell fullTrace held support = Predecessor.mk cell_1 fullTrace_1 held_1 support_1) :
    cell = cell_1 ∧ fullTrace = fullTrace_1 ∧ held = held_1 ∧ support = support_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Predecessor.mk.inj_iff {Cell Trace : Type} {cell : Cell} {fullTrace : Trace} {held : SFT.Mathematics.FoldScalar.Orientation} {support : SFT.Foundation.ExactOperations.PositiveFraction} {cell_1 : Cell} {fullTrace_1 : Trace} {held_1 : SFT.Mathematics.FoldScalar.Orientation} {support_1 : SFT.Foundation.ExactOperations.PositiveFraction} :
    Predecessor.mk cell fullTrace held support = Predecessor.mk cell_1 fullTrace_1 held_1 support_1 ↔ cell = cell_1 ∧ fullTrace = fullTrace_1 ∧ held = held_1 ∧ support = support_1 := by
  constructor
  · exact Predecessor.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Merge (Cell Trace : Type) where
  left : Predecessor Cell Trace
  right : Predecessor Cell Trace
  sameCell : left.cell = right.cell

theorem Merge.mk.inj {Cell Trace : Type} {left right : Predecessor Cell Trace} {sameCell : Predecessor.cell left = Predecessor.cell right} {left_1 right_1 : Predecessor Cell Trace} {sameCell_1 : Predecessor.cell left_1 = Predecessor.cell right_1} (h : Merge.mk left right sameCell = Merge.mk left_1 right_1 sameCell_1) :
    left = left_1 ∧ right = right_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Merge.mk.inj_iff {Cell Trace : Type} {left right : Predecessor Cell Trace} {sameCell : Predecessor.cell left = Predecessor.cell right} {left_1 right_1 : Predecessor Cell Trace} {sameCell_1 : Predecessor.cell left_1 = Predecessor.cell right_1} :
    Merge.mk left right sameCell = Merge.mk left_1 right_1 sameCell_1 ↔ left = left_1 ∧ right = right_1 := by
  constructor
  · exact Merge.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


variable {Cell Trace : Type}

def mergedSupport (m : Merge Cell Trace) :=
  add (.positive m.left.held m.left.support) (.positive m.right.held m.right.support)

def observation (m : Merge Cell Trace) := (m.left.cell,mergedSupport m,m.left,m.right)

theorem matchingLabelsRetainSupport (h : Orientation) (x y : PositiveFraction) :
    add (.positive h x) (.positive h y) = .positive h (sumMagnitude x y) := by cases h <;> rfl

theorem matchingSupportExact (x y : PositiveFraction) :
    (leftCross x y + rightCross x y) * (sumMagnitude x y).denominator =
      (sumMagnitude x y).numerator * denominator x y := normalizedValuePreserved _ _ _ _

theorem opposedLabelsUseHeldRemainder (h : Orientation) (x y : PositiveFraction) :
    add (.positive h x) (.positive (opposite h) y) = opposed h (opposite h) x y := by cases h <;> rfl

theorem equalOpposedSupportCloses (h : Orientation) (x y : PositiveFraction)
    (same : leftCross x y = rightCross x y) :
    add (.positive h x) (.positive (opposite h) y) = .emptyOne := by
  rw [opposedLabelsUseHeldRemainder]
  exact opposedEqual _ _ _ _ same

theorem closureExactlyEqualSupport (h : Orientation) (x y : PositiveFraction) :
    add (.positive h x) (.positive (opposite h) y) = .emptyOne ↔ leftCross x y = rightCross x y := by
  rw [opposedLabelsUseHeldRemainder]
  exact opposedEmptyIff _ _ _ _

theorem unequalLeftSupportRetained (h : Orientation) (x y : PositiveFraction)
    (greater : rightCross x y < leftCross x y) :
    add (.positive h x) (.positive (opposite h) y) = .positive h (leftRemainder x y greater) := by
  rw [opposedLabelsUseHeldRemainder]
  exact opposedLeft _ _ _ _ greater

theorem unequalRightSupportRetained (h : Orientation) (x y : PositiveFraction)
    (greater : leftCross x y < rightCross x y) :
    add (.positive h x) (.positive (opposite h) y) = .positive (opposite h) (rightRemainder x y greater) := by
  rw [opposedLabelsUseHeldRemainder]
  exact opposedRight _ _ _ _ greater

theorem bothPredecessorsRetained (m : Merge Cell Trace) :
    (observation m).2.2.1 = m.left ∧ (observation m).2.2.2 = m.right := ⟨rfl,rfl⟩

theorem commonObservationCell (m : Merge Cell Trace) :
    (observation m).1 = m.right.cell := m.sameCell

theorem changedSourceTraceDistinguished (a b : Merge Cell Trace)
    (h : a.left.fullTrace ≠ b.left.fullTrace ∨ a.right.fullTrace ≠ b.right.fullTrace) : a ≠ b := by
  intro eq
  cases h with
  | inl h => exact h (congrArg (fun m => m.left.fullTrace) eq)
  | inr h => exact h (congrArg (fun m => m.right.fullTrace) eq)
end SFT.Physics.WaveInterference
