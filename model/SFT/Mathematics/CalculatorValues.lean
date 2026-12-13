import SFT.Mathematics.FoldScalar
import SFT.Physics.LeptonIntervals
import SFT.Host.Canonical
namespace SFT.Mathematics.CalculatorValues
open SFT.Foundation.ExactOperations SFT.Physics SFT.Host
open FoldScalar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
-- Original values.py: positive magnitudes reuse the established normalized carrier.
def forward (part : Rat) : Except String Scalar :=
 if part.num = 0 then .ok .emptyOne
 else if part.num < 0 then .error "negative host magnitudes are not admitted"
 else if h : 0 < part.num.natAbs then .ok (.positive .forward (normalizePositive part.num.natAbs part.den h (Nat.pos_of_ne_zero part.den_nz)))
 else .error "a Fold magnitude must be an exact positive rational part"
def counter (part : Rat) : Except String Scalar := do
 pure (FoldScalar.reverse (← forward part))
def compareScalar : Scalar → Scalar → Int
 | .emptyOne,.emptyOne => 0
 | .emptyOne,.positive .forward _ => -1
 | .emptyOne,.positive .counter _ => 1
 | .positive .forward _,.emptyOne => 1
 | .positive .counter _,.emptyOne => -1
 | .positive .forward _,.positive .counter _ => 1
 | .positive .counter _,.positive .forward _ => -1
 | .positive .forward x,.positive .forward y =>
   if leftCross x y == rightCross x y then 0 else if rightCross x y < leftCross x y then 1 else -1
 | .positive .counter x,.positive .counter y =>
   if leftCross x y == rightCross x y then 0 else if rightCross x y < leftCross x y then -1 else 1
def reciprocalScalar : Scalar → Except String Scalar
 | .emptyOne => .error "division by structural empty-One is undefined"
 | .positive o x => .ok (.positive o (ExactRatioRelations.reciprocal x))
def divideScalar (left right : Scalar) : Except String Scalar := do
 pure (FoldScalar.multiply left (← reciprocalScalar right))
def scalarToFractionForProjection : Scalar → Rat
 | .emptyOne => LeptonIntervals.zero
 | .positive .forward x => BoundaryGrowth.asFraction x
 | .positive .counter x => LeptonIntervals.normalize (-(Int.ofNat x.numerator)) x.denominator (Nat.pos_of_ne_zero x.denominatorNonzero)
def scalarFromProjection (part : Rat) : Except String Scalar :=
 if part.num = 0 then .ok .emptyOne
 else if part.num > 0 then forward part
 else counter (LeptonIntervals.normalize (-part.num) part.den (Nat.pos_of_ne_zero part.den_nz))
set_option genInjectivity false in
structure CertifiedInterval where
 lower : Scalar
 upper : Scalar
 certificate : List String

theorem CertifiedInterval.mk.inj {x0 x1 x2 y0 y1 y2} (h : CertifiedInterval.mk x0 x1 x2 = CertifiedInterval.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem CertifiedInterval.mk.inj_iff {x0 x1 x2 y0 y1 y2} : CertifiedInterval.mk x0 x1 x2 = CertifiedInterval.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact CertifiedInterval.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure ComplexFibre where
 real : Scalar
 orthogonal : Scalar

theorem ComplexFibre.mk.inj {x0 x1 y0 y1} (h : ComplexFibre.mk x0 x1 = ComplexFibre.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem ComplexFibre.mk.inj_iff {x0 x1 y0 y1} : ComplexFibre.mk x0 x1 = ComplexFibre.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact ComplexFibre.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
inductive Value where
 | scalar (value : Scalar)
 | interval (value : CertifiedInterval)
 | complex (value : ComplexFibre)

theorem _root_.SFT.Mathematics.CalculatorValues.Value.scalar.inj : ∀ {value value_1 : SFT.Mathematics.FoldScalar.Scalar},
  SFT.Mathematics.CalculatorValues.Value.scalar value = SFT.Mathematics.CalculatorValues.Value.scalar value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Mathematics.CalculatorValues.Value.scalar.inj_iff : ∀ (value value_1 : SFT.Mathematics.FoldScalar.Scalar),
  SFT.Mathematics.CalculatorValues.Value.scalar value = SFT.Mathematics.CalculatorValues.Value.scalar value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Mathematics.CalculatorValues.Value.scalar.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Mathematics.CalculatorValues.Value.interval.inj : ∀ {value value_1 : SFT.Mathematics.CalculatorValues.CertifiedInterval},
  SFT.Mathematics.CalculatorValues.Value.interval value = SFT.Mathematics.CalculatorValues.Value.interval value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Mathematics.CalculatorValues.Value.interval.inj_iff : ∀ (value value_1 : SFT.Mathematics.CalculatorValues.CertifiedInterval),
  SFT.Mathematics.CalculatorValues.Value.interval value = SFT.Mathematics.CalculatorValues.Value.interval value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Mathematics.CalculatorValues.Value.interval.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Mathematics.CalculatorValues.Value.complex.inj : ∀ {value value_1 : SFT.Mathematics.CalculatorValues.ComplexFibre},
  SFT.Mathematics.CalculatorValues.Value.complex value = SFT.Mathematics.CalculatorValues.Value.complex value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Mathematics.CalculatorValues.Value.complex.inj_iff : ∀ (value value_1 : SFT.Mathematics.CalculatorValues.ComplexFibre),
  SFT.Mathematics.CalculatorValues.Value.complex value = SFT.Mathematics.CalculatorValues.Value.complex value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Mathematics.CalculatorValues.Value.complex.inj
  · rintro rfl
    rfl
def certifiedInterval (lower upper : Scalar) (certificate : List String) : Except String CertifiedInterval :=
 if compareScalar lower upper > 0 then .error "an enclosure's lower boundary must precede its upper boundary"
 else if certificate.isEmpty then .error "an enclosure requires a replayable exact certificate"
 else .ok ⟨lower,upper,certificate⟩
def exactText : Scalar → String
 | .emptyOne => "empty-One"
 | .positive o x =>
  let heldPrefix := match o with | .forward => "" | .counter => "counter:"
  let numerator := String.ofList (Nat.toDigits 10 x.numerator)
  if x.denominator == 1 then Text.append heldPrefix numerator
  else Text.append heldPrefix (Text.append numerator (Text.append "/" (String.ofList (Nat.toDigits 10 x.denominator))))
end SFT.Mathematics.CalculatorValues
