import SFT.Materials.StressStrainRecord
import SFT.Materials.ElasticRecovery
namespace SFT.Materials.ElasticModulus
open SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations

def ratio (stress strain : Scalar) : Option Scalar :=
 match strain with
 | .emptyOne => none
 | .positive direction magnitude =>
  match stress with
  | .emptyOne => some .emptyOne
  | .positive orientation load =>
   some (.positive (productOrientation orientation direction) (quotientMagnitude load magnitude))

theorem exactPositiveResponse (a b : Orientation) (stress strain : PositiveFraction) :
 ratio (.positive a stress) (.positive b strain) =
 some (.positive (productOrientation a b) (quotientMagnitude stress strain)) := rfl

theorem exactMagnitude (stress strain : PositiveFraction) :
 (stress.numerator * strain.denominator) * (quotientMagnitude stress strain).denominator =
 (quotientMagnitude stress strain).numerator * (stress.denominator * strain.numerator) :=
 quotientExact stress strain

theorem emptyStrainHasNoQuotient (stress : Scalar) : ratio stress .emptyOne = none := rfl

theorem sameDirections (direction : Orientation) (stress strain : PositiveFraction) :
 ratio (.positive direction stress) (.positive direction strain) =
 some (.positive .forward (quotientMagnitude stress strain)) := by
 cases direction <;> rfl

set_option genInjectivity false in
structure Row (State Composition : Type) where
 measurement : StressStrainRecord.Record State
 recovery : ElasticRecovery.Row Composition

theorem Row.mk.inj {State Composition : Type} {measurement : SFT.Materials.StressStrainRecord.Record State} {recovery : SFT.Materials.ElasticRecovery.Row Composition} {measurement_1 : SFT.Materials.StressStrainRecord.Record State} {recovery_1 : SFT.Materials.ElasticRecovery.Row Composition} (h : Row.mk measurement recovery = Row.mk measurement_1 recovery_1) :
    measurement = measurement_1 ∧ recovery = recovery_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Row.mk.inj_iff {State Composition : Type} {measurement : SFT.Materials.StressStrainRecord.Record State} {recovery : SFT.Materials.ElasticRecovery.Row Composition} {measurement_1 : SFT.Materials.StressStrainRecord.Record State} {recovery_1 : SFT.Materials.ElasticRecovery.Row Composition} :
    Row.mk measurement recovery = Row.mk measurement_1 recovery_1 ↔ measurement = measurement_1 ∧ recovery = recovery_1 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def response {S C : Type} (row : Row S C) :=
 ratio (StressStrainRecord.stress row.measurement) (StressStrainRecord.strain row.measurement)

set_option genInjectivity false in
structure Window (State Composition : Type) where
 rows : List (Row State Composition)
 materialReference : MaterialCarrier.Record Composition
 firstReference : String
 secondReference : String
 direction : SFT.Physics.MechanicalLocation.Held
 conditions : SFT.Host.Canonical.Value
 declaredRange : SFT.Host.Canonical.Value
 materialBound : ∀ row, row ∈ rows →
  row.recovery.path.sourceState row.recovery.original = materialReference
 firstBound : ∀ row, row ∈ rows →
  row.measurement.reference.first.referenceIdentity = firstReference
 secondBound : ∀ row, row ∈ rows →
  row.measurement.reference.second.referenceIdentity = secondReference
 directionBound : ∀ row, row ∈ rows → row.measurement.reference.held = direction
 conditionsBound : ∀ row, row ∈ rows → row.measurement.conditions = conditions

theorem Window.mk.inj {State Composition : Type} {rows : List (Row State Composition)} {materialReference : SFT.Materials.MaterialCarrier.Record Composition} {firstReference secondReference : String} {direction : SFT.Physics.MechanicalLocation.Held} {conditions declaredRange : SFT.Host.Canonical.Value} {materialBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Materials.ElasticRecovery.Path.sourceState (SFT.Materials.ElasticRecovery.Row.path (Row.recovery row)) (SFT.Materials.ElasticRecovery.Row.original (Row.recovery row)) = materialReference} {firstBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row))) = firstReference} {secondBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row))) = secondReference} {directionBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Physics.MechanicalLocation.Displacement.held (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row)) = direction} {conditionsBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Materials.StressStrainRecord.Record.conditions (Row.measurement row) = conditions} {rows_1 : List (Row State Composition)} {materialReference_1 : SFT.Materials.MaterialCarrier.Record Composition} {firstReference_1 secondReference_1 : String} {direction_1 : SFT.Physics.MechanicalLocation.Held} {conditions_1 declaredRange_1 : SFT.Host.Canonical.Value} {materialBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Materials.ElasticRecovery.Path.sourceState (SFT.Materials.ElasticRecovery.Row.path (Row.recovery row)) (SFT.Materials.ElasticRecovery.Row.original (Row.recovery row)) = materialReference_1} {firstBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row))) = firstReference_1} {secondBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row))) = secondReference_1} {directionBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Physics.MechanicalLocation.Displacement.held (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row)) = direction_1} {conditionsBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Materials.StressStrainRecord.Record.conditions (Row.measurement row) = conditions_1} (h : Window.mk rows materialReference firstReference secondReference direction conditions declaredRange materialBound firstBound secondBound directionBound conditionsBound = Window.mk rows_1 materialReference_1 firstReference_1 secondReference_1 direction_1 conditions_1 declaredRange_1 materialBound_1 firstBound_1 secondBound_1 directionBound_1 conditionsBound_1) :
    rows = rows_1 ∧ materialReference = materialReference_1 ∧ firstReference = firstReference_1 ∧ secondReference = secondReference_1 ∧ direction = direction_1 ∧ conditions = conditions_1 ∧ declaredRange = declaredRange_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Window.mk.inj_iff {State Composition : Type} {rows : List (Row State Composition)} {materialReference : SFT.Materials.MaterialCarrier.Record Composition} {firstReference secondReference : String} {direction : SFT.Physics.MechanicalLocation.Held} {conditions declaredRange : SFT.Host.Canonical.Value} {materialBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Materials.ElasticRecovery.Path.sourceState (SFT.Materials.ElasticRecovery.Row.path (Row.recovery row)) (SFT.Materials.ElasticRecovery.Row.original (Row.recovery row)) = materialReference} {firstBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row))) = firstReference} {secondBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row))) = secondReference} {directionBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Physics.MechanicalLocation.Displacement.held (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row)) = direction} {conditionsBound : ∀ (row : Row State Composition), row ∈ rows → SFT.Materials.StressStrainRecord.Record.conditions (Row.measurement row) = conditions} {rows_1 : List (Row State Composition)} {materialReference_1 : SFT.Materials.MaterialCarrier.Record Composition} {firstReference_1 secondReference_1 : String} {direction_1 : SFT.Physics.MechanicalLocation.Held} {conditions_1 declaredRange_1 : SFT.Host.Canonical.Value} {materialBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Materials.ElasticRecovery.Path.sourceState (SFT.Materials.ElasticRecovery.Row.path (Row.recovery row)) (SFT.Materials.ElasticRecovery.Row.original (Row.recovery row)) = materialReference_1} {firstBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row))) = firstReference_1} {secondBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row))) = secondReference_1} {directionBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Physics.MechanicalLocation.Displacement.held (SFT.Materials.StressStrainRecord.Record.reference (Row.measurement row)) = direction_1} {conditionsBound_1 : ∀ (row : Row State Composition), row ∈ rows_1 → SFT.Materials.StressStrainRecord.Record.conditions (Row.measurement row) = conditions_1} :
    Window.mk rows materialReference firstReference secondReference direction conditions declaredRange materialBound firstBound secondBound directionBound conditionsBound = Window.mk rows_1 materialReference_1 firstReference_1 secondReference_1 direction_1 conditions_1 declaredRange_1 materialBound_1 firstBound_1 secondBound_1 directionBound_1 conditionsBound_1 ↔ rows = rows_1 ∧ materialReference = materialReference_1 ∧ firstReference = firstReference_1 ∧ secondReference = secondReference_1 ∧ direction = direction_1 ∧ conditions = conditions_1 ∧ declaredRange = declaredRange_1 := by
  constructor
  · exact Window.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def responses {S C : Type} (window : Window S C) :=
 window.rows.map (fun row => (row,response row))

theorem originalMaterialRecovered {S C : Type} (window : Window S C) (row : Row S C)
 (held : row ∈ window.rows) :
 ElasticRecovery.release row.recovery.path row.recovery.loaded = some window.materialReference := by
 rw [ElasticRecovery.canonicalStateReturns row.recovery.path row.recovery.original row.recovery.loaded
  row.recovery.held row.recovery.displaced,window.materialBound row held]

theorem sameReferenceDirectionConditions {S C : Type} (window : Window S C) (row : Row S C)
 (held : row ∈ window.rows) :
 row.measurement.reference.first.referenceIdentity = window.firstReference ∧
 row.measurement.reference.second.referenceIdentity = window.secondReference ∧
 row.measurement.reference.held = window.direction ∧
 row.measurement.conditions = window.conditions :=
 ⟨window.firstBound row held,window.secondBound row held,window.directionBound row held,window.conditionsBound row held⟩

theorem everyResponseRowRetained {S C : Type} (window : Window S C) :
 (responses window).map Prod.fst = window.rows := by
 unfold responses
 induction window.rows with
 | nil => rfl
 | cons head rest ih => exact congrArg (List.cons head) ih

def record {S C : Type} (window : Window S C) := (window,responses window)

theorem linearRangeRetained {S C : Type} (window : Window S C) :
 (record window).1.declaredRange = window.declaredRange := rfl

def records {S C : Type} (windows : List (Window S C)) := windows.map record

theorem base {S C : Type} (window : Window S C) : records [window] = [record window] := rfl

theorem successor {S C : Type} (windows : List (Window S C)) (next : Window S C) :
 records (windows ++ [next]) = records windows ++ [record next] := by
 induction windows with
 | nil => rfl
 | cons head rest ih => exact congrArg (List.cons (record head)) ih

end SFT.Materials.ElasticModulus
