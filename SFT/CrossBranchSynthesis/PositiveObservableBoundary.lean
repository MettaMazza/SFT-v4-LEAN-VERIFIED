import SFT.EarthEnvironment.TippingFoldLock
import SFT.Mathematics.FoldScalar
namespace SFT.CrossBranchSynthesis.PositiveObservableBoundary
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations HalfOneDerivation
open SFT.EarthEnvironment.TippingFoldLock (partValue)
open SFT.Mathematics.FoldScalar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def magnitudes : List Part := [halfOne,normalizePart 1 4 (by decide) (by decide),normalizePart 1 8 (by decide) (by decide),normalizePart 1 32 (by decide) (by decide)]
def positiveCheck : Bool := magnitudes.all fun p => p.numerator > 0
def absenceRecord : String := "EmptyOne"
def absenceIsNumericalMagnitude : Bool := false
def absenceCheck : Bool := Text.equal absenceRecord "EmptyOne" && !absenceIsNumericalMagnitude
def typedAbsence : Scalar := .emptyOne
def record : Canonical.Value := .object [
 ("admitted_magnitudes",.array (magnitudes.map partValue)),
 ("all_positive",.boolean positiveCheck),("absence_record",.text absenceRecord),
 ("absence_is_numerical_magnitude",.boolean absenceIsNumericalMagnitude)]
theorem originalPositiveWitness : positiveCheck=true := rfl
theorem originalAbsenceWitness : absenceCheck=true := rfl
theorem everyAdmittedPartPositive (p : Part) : 0<p.numerator := p.positive
theorem everyScalarMagnitudePositive (p : PositiveFraction) : 0<p.numerator := p.positive
theorem noNumericalZeroMagnitude (p : PositiveFraction) : p.numerator≠0 := Nat.ne_of_gt p.positive
theorem sourceZeroRejected (d : Nat) (hd : d≠0) (hr : Nat.Coprime 0 d) :
 admitFraction ⟨0,d,hd,hr⟩=none := ExactPartCarrier.zeroRejected d hd hr
theorem absenceDistinctFromMagnitude (o : Orientation) (p : PositiveFraction) :
 typedAbsence ≠ Scalar.positive o p := by intro same; cases same
theorem originalTypedAbsence : typedAbsence=Scalar.emptyOne := rfl
theorem absenceNotNumeric : absenceIsNumericalMagnitude=false := rfl
theorem originalScalarExhaustion (s : Scalar) :
 s=Scalar.emptyOne ∨ ∃ o p, s=Scalar.positive o p := by
 cases s with
 | emptyOne => exact Or.inl rfl
 | positive o p => exact Or.inr ⟨o,p,rfl⟩
end SFT.CrossBranchSynthesis.PositiveObservableBoundary
