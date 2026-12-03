import SFT.Chemistry.PolymerChain
import SFT.Chemistry.PolymerDistribution
namespace SFT.Chemistry.DegreeOfPolymerization
open SFT.Foundation.ExactOperations SFT.Mathematics.FoldScalar
open SFT.Mathematics.ExactRatioRelations
-- Pinned V3 polymer_chemistry_laws_v1.py:57-69. Scalar carries exact
-- signed fractions; a separate Option represents the source EmptyOne default.
def positiveFraction : Scalar → Except String PositiveFraction
 | .positive .forward p => .ok p
 | .emptyOne | .positive .counter _ =>
   .error "polymer quantities require positive exact support"
def terminalRemainder (total : PositiveFraction) (terminal : Option PositiveFraction) :
 Except String PositiveFraction :=
 match terminal with
 | none => .ok total
 | some ending =>
   if h : rightCross total ending < leftCross total ending then
     .ok (leftRemainder total ending h)
   else .error "terminal support cannot exhaust the chain carrier"
def degree (chainMass repeatMass : Scalar) (endMass : Option Scalar := none) :
 Except String PositiveFraction := do
 let total ← positiveFraction chainMass
 let unitMass ← positiveFraction repeatMass
 let terminal ← match endMass with
  | none => pure none
  | some value => do let p ← positiveFraction value; pure (some p)
 let retained ← terminalRemainder total terminal
 -- The source's final positive-result guard follows from these positive
 -- numerator/denominator carriers; its failure branch is unreachable.
 pure (quotientMagnitude retained unitMass)
theorem positiveAccepted (p : PositiveFraction) :
 positiveFraction (.positive .forward p) = .ok p := rfl
theorem emptyRejected : positiveFraction .emptyOne =
 .error "polymer quantities require positive exact support" := rfl
theorem counterRejected (p : PositiveFraction) : positiveFraction (.positive .counter p) =
 .error "polymer quantities require positive exact support" := rfl
theorem absentTerminal (total : PositiveFraction) : terminalRemainder total none = .ok total := rfl
theorem retainedTerminal (total ending : PositiveFraction)
 (h : rightCross total ending < leftCross total ending) :
 terminalRemainder total (some ending) = .ok (leftRemainder total ending h) := by
 dsimp only [terminalRemainder]
 rw [dite_eq_left h]
theorem exhaustedTerminal (total ending : PositiveFraction)
 (h : ¬ rightCross total ending < leftCross total ending) :
 terminalRemainder total (some ending) = .error "terminal support cannot exhaust the chain carrier" := by
 dsimp only [terminalRemainder]
 rw [dite_eq_right h]
theorem degreeWithoutEnd (total unitMass : PositiveFraction) :
 degree (.positive .forward total) (.positive .forward unitMass) none =
 .ok (quotientMagnitude total unitMass) := rfl
theorem degreeWithEnd (total unitMass ending : PositiveFraction)
 (h : rightCross total ending < leftCross total ending) :
 degree (.positive .forward total) (.positive .forward unitMass) (some (.positive .forward ending)) =
 .ok (quotientMagnitude (leftRemainder total ending h) unitMass) := by
 change (terminalRemainder total (some ending)).bind _ = _
 rw [retainedTerminal total ending h]
 rfl
theorem quotientExact (retained unitMass : PositiveFraction) :
 (retained.numerator * unitMass.denominator) * (quotientMagnitude retained unitMass).denominator =
 (quotientMagnitude retained unitMass).numerator * (retained.denominator * unitMass.numerator) :=
 composeRepresents retained (reciprocal unitMass) retained.numerator retained.denominator
 unitMass.denominator unitMass.numerator rfl (reciprocalValue unitMass)
theorem retainedMassExact (total ending : PositiveFraction)
 (h : rightCross total ending < leftCross total ending) :
 (leftCross total ending - rightCross total ending) * (leftRemainder total ending h).denominator =
 (leftRemainder total ending h).numerator * denominator total ending :=
 leftRemainderExact total ending h
theorem resultPositive (retained unitMass : PositiveFraction) :
 0 < (quotientMagnitude retained unitMass).numerator :=
 (quotientMagnitude retained unitMass).positive
-- Exact mass custody M_retained = n*m identifies the same finite unitMass
-- extent n; this is the source mass reading, without rounding or fitting.
theorem completeRepeatCount (retained unitMass : PositiveFraction) (n : Nat)
 (massCustody : retained.numerator * unitMass.denominator =
 n * (retained.denominator * unitMass.numerator)) :
 (quotientMagnitude retained unitMass).numerator =
 n * (quotientMagnitude retained unitMass).denominator := by
 have h := quotientExact retained unitMass
 rw [massCustody] at h
 apply cancelPositive (retained.denominator * unitMass.numerator) _ _
   (Nat.mul_pos (Nat.pos_of_ne_zero retained.denominatorNonzero) unitMass.positive)
 calc
  (retained.denominator * unitMass.numerator) * (quotientMagnitude retained unitMass).numerator =
   (quotientMagnitude retained unitMass).numerator * (retained.denominator * unitMass.numerator) := Nat.mul_comm _ _
  _ = (n * (retained.denominator * unitMass.numerator)) * (quotientMagnitude retained unitMass).denominator := h.symm
  _ = (retained.denominator * unitMass.numerator) * (n * (quotientMagnitude retained unitMass).denominator) := by
   rw [Nat.mul_comm n (retained.denominator * unitMass.numerator), SFT.Foundation.FractionReduction.mulAssoc]
theorem chainMassReading {unit : Functional.Group} {Word Cell : Type}
 (chain : PolymerChain.Incidence unit Word Cell) (retained unitMass : PositiveFraction)
 (massCustody : retained.numerator * unitMass.denominator =
 PolymerChain.extent chain * (retained.denominator * unitMass.numerator)) :
 0 < PolymerChain.extent chain ∧
 (quotientMagnitude retained unitMass).numerator =
 PolymerChain.extent chain * (quotientMagnitude retained unitMass).denominator :=
 ⟨PolymerChain.positiveExtent chain,completeRepeatCount retained unitMass (PolymerChain.extent chain) massCustody⟩
end SFT.Chemistry.DegreeOfPolymerization
