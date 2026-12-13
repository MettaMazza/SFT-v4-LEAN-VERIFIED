import SFT.Physics.ReferenceRealization
import SFT.Physics.MeasurementUncertainty
namespace SFT.Physics.Calibration
open SFT.Physics.DimensionReferenceTransport
open SFT.Physics.ReferenceRealization
open SFT.Physics.MeasurementUncertainty

set_option genInjectivity false in
structure ComparisonRecord (a b : Reference) where
  step : Step a b
  alternatives : List (Decision SFT.Host.Canonical.Value)

theorem _root_.SFT.Physics.Calibration.ComparisonRecord.mk.inj : ∀ {a b : SFT.Physics.DimensionReferenceTransport.Reference} {step : SFT.Physics.ReferenceRealization.Step a b}
  {alternatives : List (SFT.Physics.MeasurementUncertainty.Decision SFT.Host.Canonical.Value)}
  {step_1 : SFT.Physics.ReferenceRealization.Step a b}
  {alternatives_1 : List (SFT.Physics.MeasurementUncertainty.Decision SFT.Host.Canonical.Value)},
  SFT.Physics.Calibration.ComparisonRecord.mk step alternatives =
      SFT.Physics.Calibration.ComparisonRecord.mk step_1 alternatives_1 →
    step = step_1 ∧ alternatives = alternatives_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.SFT.Physics.Calibration.ComparisonRecord.mk.inj_iff : ∀ {a b : SFT.Physics.DimensionReferenceTransport.Reference} (step : SFT.Physics.ReferenceRealization.Step a b)
  (alternatives : List (SFT.Physics.MeasurementUncertainty.Decision SFT.Host.Canonical.Value))
  (step_1 : SFT.Physics.ReferenceRealization.Step a b)
  (alternatives_1 : List (SFT.Physics.MeasurementUncertainty.Decision SFT.Host.Canonical.Value)),
  SFT.Physics.Calibration.ComparisonRecord.mk step alternatives =
      SFT.Physics.Calibration.ComparisonRecord.mk step_1 alternatives_1 ↔
    step = step_1 ∧ alternatives = alternatives_1 := by
  intros
  constructor
  · exact SFT.Physics.Calibration.ComparisonRecord.mk.inj
  · rintro ⟨rfl, rfl⟩
    rfl

set_option genInjectivity false in
inductive Chain : Reference → Reference → Type
  | first {a b} : ComparisonRecord a b → Chain a b
  | append {a b c} : Chain a b → ComparisonRecord b c → Chain a c

theorem _root_.SFT.Physics.Calibration.Chain.first.inj : ∀ {a b : SFT.Physics.DimensionReferenceTransport.Reference} {a_1 a_2 : SFT.Physics.Calibration.ComparisonRecord a b},
  SFT.Physics.Calibration.Chain.first a_1 = SFT.Physics.Calibration.Chain.first a_2 → a_1 = a_2 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.SFT.Physics.Calibration.Chain.first.inj_iff : ∀ {a b : SFT.Physics.DimensionReferenceTransport.Reference} (a_1 a_2 : SFT.Physics.Calibration.ComparisonRecord a b),
  SFT.Physics.Calibration.Chain.first a_1 = SFT.Physics.Calibration.Chain.first a_2 ↔ a_1 = a_2 := by
  intros
  constructor
  · exact SFT.Physics.Calibration.Chain.first.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Physics.Calibration.Chain.append.inj : ∀ {a b c : SFT.Physics.DimensionReferenceTransport.Reference} {a_1 : SFT.Physics.Calibration.Chain a b}
  {a_2 : SFT.Physics.Calibration.ComparisonRecord b c} {b_1 : SFT.Physics.DimensionReferenceTransport.Reference}
  {a_3 : SFT.Physics.Calibration.Chain a b_1} {a_4 : SFT.Physics.Calibration.ComparisonRecord b_1 c},
  SFT.Physics.Calibration.Chain.append a_1 a_2 = SFT.Physics.Calibration.Chain.append a_3 a_4 →
    b = b_1 ∧ a_1 ≍ a_3 ∧ a_2 ≍ a_4 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.SFT.Physics.Calibration.Chain.append.inj_iff : ∀ {a b c : SFT.Physics.DimensionReferenceTransport.Reference} (a_1 : SFT.Physics.Calibration.Chain a b)
  (a_2 : SFT.Physics.Calibration.ComparisonRecord b c) (b_1 : SFT.Physics.DimensionReferenceTransport.Reference)
  (a_3 : SFT.Physics.Calibration.Chain a b_1) (a_4 : SFT.Physics.Calibration.ComparisonRecord b_1 c),
  SFT.Physics.Calibration.Chain.append a_1 a_2 = SFT.Physics.Calibration.Chain.append a_3 a_4 ↔
    b = b_1 ∧ a_1 ≍ a_3 ∧ a_2 ≍ a_4 := by
  intros
  constructor
  · exact SFT.Physics.Calibration.Chain.append.inj
  · rintro ⟨rfl, rfl, rfl⟩
    rfl

def operational {a b : Reference} : Chain a b → Process a b
  | .first record => .first record.step
  | .append prior record => .append (operational prior) record.step

def ledgers {a b : Reference} : Chain a b → List (List (Decision SFT.Host.Canonical.Value))
  | .first record => [record.alternatives]
  | .append prior record => ledgers prior ++ [record.alternatives]

def uncertainty {a b : Reference} (p : Chain a b) :=
  (ledgers p).map retained

theorem mapLength {A B : Type} (f : A → B) (xs : List A) :
    (xs.map f).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a rest ih => exact congrArg Nat.succ ih

theorem oneLedgerPerComparison {a b : Reference} (p : Chain a b) :
    (ledgers p).length = ReferenceRealization.length (operational p) := by
  induction p with
  | first record => rfl
  | append prior record ih =>
    change (ledgers prior ++ [_]).length = ReferenceRealization.length (operational prior) + 1
    rw [lengthAppendOne,ih]

theorem completeHistoryAlignment {a b : Reference} (p : Chain a b) :
    (uncertainty p).length = (trace (operational p)).length :=
  (mapLength _ _).trans ((oneLedgerPerComparison p).trans (completeTraceLength _).symm)

theorem successorRetainsLedgers {a b c : Reference} (p : Chain a b)
    (record : ComparisonRecord b c) :
    ledgers (.append p record) = ledgers p ++ [record.alternatives] := rfl

theorem successorRetainsSupport {a b c : Reference} (p : Chain a b)
    (record : ComparisonRecord b c) :
    uncertainty (.append p record) = uncertainty p ++ [retained record.alternatives] :=
  mapAppendOne _ _ _

theorem everyRecordHeld {a b : Reference} (p : Chain a b) :
    (trace (operational p)).map (fun r => (r.sourceIdentity,r.record)) =
      ReferenceRealization.records (operational p) :=
  allRecordsRetained _

theorem exactComposedRatio {a b c : Reference} (p : Chain a b)
    (record : ComparisonRecord b c) :
    (result (operational (.append p record))).ratio =
      SFT.Mathematics.ExactRatioRelations.compose (result (operational p)).ratio
        record.step.comparison.ratio := rfl

theorem calibrationPreservesDimension {a b : Reference} (p : Chain a b) :
    SFT.Physics.DimensionComposition.SameDimension a.dimension b.dimension :=
  realizedDimension (operational p)

theorem calibrationPositive {a b : Reference} (p : Chain a b) :
    0 < (result (operational p)).ratio.numerator :=
  realizedRatioPositive (operational p)

theorem noComparisonOmitted {a b : Reference} (p : Chain a b) :
    (trace (operational p)).length = (ledgers p).length :=
  (completeHistoryAlignment p).symm.trans (mapLength _ _)
end SFT.Physics.Calibration
