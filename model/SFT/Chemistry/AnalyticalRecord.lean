import SFT.Chemistry.AnalyticalCalibration
import SFT.Chemistry.AnalyticalSelectivity
namespace SFT.Chemistry.AnalyticalRecord
open SFT.Foundation.Count.TraceDerivation SFT.Mathematics.DiscreteObjects
abbrev Value := SFT.Host.Canonical.Value
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel

set_option genInjectivity false in
structure Observation (Alternative Response : Type) where
 response : Response
 uncertainty : UncertaintyRecord.Record Alternative
 source : Value
 resolution : Value

theorem Observation.mk.inj {Alternative Response : Type} {response : Response} {uncertainty : SFT.Chemistry.UncertaintyRecord.Record Alternative} {source resolution : Value} {response_1 : Response} {uncertainty_1 : SFT.Chemistry.UncertaintyRecord.Record Alternative} {source_1 resolution_1 : Value} (h : Observation.mk response uncertainty source resolution = Observation.mk response_1 uncertainty_1 source_1 resolution_1) :
    response = response_1 ∧ uncertainty = uncertainty_1 ∧ source = source_1 ∧ resolution = resolution_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Observation.mk.inj_iff {Alternative Response : Type} {response : Response} {uncertainty : SFT.Chemistry.UncertaintyRecord.Record Alternative} {source resolution : Value} {response_1 : Response} {uncertainty_1 : SFT.Chemistry.UncertaintyRecord.Record Alternative} {source_1 resolution_1 : Value} :
    Observation.mk response uncertainty source resolution = Observation.mk response_1 uncertainty_1 source_1 resolution_1 ↔ response = response_1 ∧ uncertainty = uncertainty_1 ∧ source = source_1 ∧ resolution = resolution_1 := by
  constructor
  · exact Observation.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Derived (Alternative Response : Type) where
 inputs : List (Observation Alternative Response)
 operation : List Response → Response
 result : Observation Alternative Response
 exactResult : result.response=operation (inputs.map Observation.response)
 operationRecord : Value

theorem Derived.mk.inj {Alternative Response : Type} {inputs : List (Observation Alternative Response)} {operation : List Response → Response} {result : Observation Alternative Response} {exactResult : Observation.response result = operation (List.map Observation.response inputs)} {operationRecord : Value} {inputs_1 : List (Observation Alternative Response)} {operation_1 : List Response → Response} {result_1 : Observation Alternative Response} {exactResult_1 : Observation.response result_1 = operation_1 (List.map Observation.response inputs_1)} {operationRecord_1 : Value} (h : Derived.mk inputs operation result exactResult operationRecord = Derived.mk inputs_1 operation_1 result_1 exactResult_1 operationRecord_1) :
    inputs = inputs_1 ∧ operation = operation_1 ∧ result = result_1 ∧ operationRecord = operationRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Derived.mk.inj_iff {Alternative Response : Type} {inputs : List (Observation Alternative Response)} {operation : List Response → Response} {result : Observation Alternative Response} {exactResult : Observation.response result = operation (List.map Observation.response inputs)} {operationRecord : Value} {inputs_1 : List (Observation Alternative Response)} {operation_1 : List Response → Response} {result_1 : Observation Alternative Response} {exactResult_1 : Observation.response result_1 = operation_1 (List.map Observation.response inputs_1)} {operationRecord_1 : Value} :
    Derived.mk inputs operation result exactResult operationRecord = Derived.mk inputs_1 operation_1 result_1 exactResult_1 operationRecord_1 ↔ inputs = inputs_1 ∧ operation = operation_1 ∧ result = result_1 ∧ operationRecord = operationRecord_1 := by
  constructor
  · exact Derived.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Control where
 identity : HeldLabel
 passed : Bool
 tampered : Bool
 observation : Value
 source : Value

theorem Control.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Control.mk x0 x1 x2 x3 x4 = Control.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Control.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Control.mk x0 x1 x2 x3 x4 = Control.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Control.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def adverse (control : Control) := !control.passed || control.tampered

set_option genInjectivity false in
structure Record (Alternative Response : Type) where
 measurand : HeldLabel
 purpose : HeldLabel
 calibration : AnalyticalCalibration.Map Alternative Response
 selectivity : AnalyticalSelectivity.Observation calibration.sample.portion Response
 conditions : Value
 selectivityConditions : selectivity.conditions=conditions
 raw : List (Observation Alternative Response)
 derived : List (Derived Alternative Response)
 provenance : ∀ row∈derived, ∀ input∈row.inputs, input∈raw++derived.map Derived.result
 controls : List Control
 falsification : HeldLabel

theorem Record.mk.inj {Alternative Response : Type} {measurand purpose : HeldLabel} {calibration : SFT.Chemistry.AnalyticalCalibration.Map Alternative Response} {selectivity : SFT.Chemistry.AnalyticalSelectivity.Observation (SFT.Chemistry.AnalyticalCalibration.SampleResponse.portion (SFT.Chemistry.AnalyticalCalibration.Map.sample calibration)) Response} {conditions : Value} {selectivityConditions : SFT.Chemistry.AnalyticalSelectivity.Observation.conditions selectivity = conditions} {raw : List (Observation Alternative Response)} {derived : List (Derived Alternative Response)} {provenance : ∀ (row : Derived Alternative Response), row ∈ derived → ∀ (input : Observation Alternative Response), input ∈ Derived.inputs row → input ∈ raw ++ List.map Derived.result derived} {controls : List Control} {falsification measurand_1 purpose_1 : HeldLabel} {calibration_1 : SFT.Chemistry.AnalyticalCalibration.Map Alternative Response} {selectivity_1 : SFT.Chemistry.AnalyticalSelectivity.Observation (SFT.Chemistry.AnalyticalCalibration.SampleResponse.portion (SFT.Chemistry.AnalyticalCalibration.Map.sample calibration_1)) Response} {conditions_1 : Value} {selectivityConditions_1 : SFT.Chemistry.AnalyticalSelectivity.Observation.conditions selectivity_1 = conditions_1} {raw_1 : List (Observation Alternative Response)} {derived_1 : List (Derived Alternative Response)} {provenance_1 : ∀ (row : Derived Alternative Response), row ∈ derived_1 → ∀ (input : Observation Alternative Response), input ∈ Derived.inputs row → input ∈ raw_1 ++ List.map Derived.result derived_1} {controls_1 : List Control} {falsification_1 : HeldLabel} (h : Record.mk measurand purpose calibration selectivity conditions selectivityConditions raw derived provenance controls falsification = Record.mk measurand_1 purpose_1 calibration_1 selectivity_1 conditions_1 selectivityConditions_1 raw_1 derived_1 provenance_1 controls_1 falsification_1) :
    measurand = measurand_1 ∧ purpose = purpose_1 ∧ calibration = calibration_1 ∧ selectivity ≍ selectivity_1 ∧ conditions = conditions_1 ∧ raw = raw_1 ∧ derived = derived_1 ∧ controls = controls_1 ∧ falsification = falsification_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {Alternative Response : Type} {measurand purpose : HeldLabel} {calibration : SFT.Chemistry.AnalyticalCalibration.Map Alternative Response} {selectivity : SFT.Chemistry.AnalyticalSelectivity.Observation (SFT.Chemistry.AnalyticalCalibration.SampleResponse.portion (SFT.Chemistry.AnalyticalCalibration.Map.sample calibration)) Response} {conditions : Value} {selectivityConditions : SFT.Chemistry.AnalyticalSelectivity.Observation.conditions selectivity = conditions} {raw : List (Observation Alternative Response)} {derived : List (Derived Alternative Response)} {provenance : ∀ (row : Derived Alternative Response), row ∈ derived → ∀ (input : Observation Alternative Response), input ∈ Derived.inputs row → input ∈ raw ++ List.map Derived.result derived} {controls : List Control} {falsification measurand_1 purpose_1 : HeldLabel} {calibration_1 : SFT.Chemistry.AnalyticalCalibration.Map Alternative Response} {selectivity_1 : SFT.Chemistry.AnalyticalSelectivity.Observation (SFT.Chemistry.AnalyticalCalibration.SampleResponse.portion (SFT.Chemistry.AnalyticalCalibration.Map.sample calibration_1)) Response} {conditions_1 : Value} {selectivityConditions_1 : SFT.Chemistry.AnalyticalSelectivity.Observation.conditions selectivity_1 = conditions_1} {raw_1 : List (Observation Alternative Response)} {derived_1 : List (Derived Alternative Response)} {provenance_1 : ∀ (row : Derived Alternative Response), row ∈ derived_1 → ∀ (input : Observation Alternative Response), input ∈ Derived.inputs row → input ∈ raw_1 ++ List.map Derived.result derived_1} {controls_1 : List Control} {falsification_1 : HeldLabel} :
    Record.mk measurand purpose calibration selectivity conditions selectivityConditions raw derived provenance controls falsification = Record.mk measurand_1 purpose_1 calibration_1 selectivity_1 conditions_1 selectivityConditions_1 raw_1 derived_1 provenance_1 controls_1 falsification_1 ↔ measurand = measurand_1 ∧ purpose = purpose_1 ∧ calibration = calibration_1 ∧ selectivity ≍ selectivity_1 ∧ conditions = conditions_1 ∧ raw = raw_1 ∧ derived = derived_1 ∧ controls = controls_1 ∧ falsification = falsification_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


-- The projection retains both categories completely; it does not filter by outcome.
def observations {A R : Type} (record : Record A R) :=
 record.raw++record.derived.map Derived.result

def adverseControls {A R : Type} (record : Record A R) := record.controls.filter adverse

theorem everyRawRetained {A R : Type} (record : Record A R) (row : Observation A R)
 (held : row∈record.raw) : row∈observations record := memAppendLeft _ _ _ held

theorem everyDerivedRetained {A R : Type} (record : Record A R) (row : Derived A R)
 (held : row∈record.derived) : row.result∈observations record :=
 memAppendRight _ _ _ (memMap _ _ _ held)

theorem everyObservationAccounted {A R : Type} (record : Record A R) (row : Observation A R)
 (held : row∈observations record) : row∈record.raw ∨ ∃ derived∈record.derived,derived.result=row := by
 cases memAppendCases row record.raw (record.derived.map Derived.result) held with
 | inl raw => exact .inl raw
 | inr derived => exact .inr (memMapPreimage _ _ _ derived)

theorem derivedInputsRetained {A R : Type} (record : Record A R) (row : Derived A R)
 (held : row∈record.derived) (input : Observation A R) (used : input∈row.inputs) :
 input∈observations record := record.provenance row held input used

theorem derivedResultExact {A R : Type} (row : Derived A R) :
 row.result.response=row.operation (row.inputs.map Observation.response) := row.exactResult

theorem adverseExactly {A R : Type} (record : Record A R) (control : Control) :
 control∈adverseControls record ↔ control∈record.controls ∧ adverse control=true := filterMemberIff _ _ _

theorem failedControlRetained {A R : Type} (record : Record A R) (control : Control)
 (held : control∈record.controls) (failed : control.passed=false) : control∈adverseControls record := by
 apply (adverseExactly _ _).mpr
 refine ⟨held,?_⟩
 unfold adverse
 rw [failed]
 rfl

theorem tamperedControlRetained {A R : Type} (record : Record A R) (control : Control)
 (held : control∈record.controls) (tampered : control.tampered=true) : control∈adverseControls record := by
 apply (adverseExactly _ _).mpr
 refine ⟨held,?_⟩
 unfold adverse
 rw [tampered]
 cases control.passed <;> rfl

def appendRaw {A R : Type} (record : Record A R) (row : Observation A R) : Record A R :=
 {record with
  raw := record.raw++[row]
  provenance := by
   intro d hd input hi
   cases memAppendCases input record.raw (record.derived.map Derived.result) (record.provenance d hd input hi) with
   | inl raw => exact memAppendLeft _ _ _ (memAppendLeft _ _ _ raw)
   | inr derived => exact memAppendRight _ _ _ derived}

def appendDerived {A R : Type} (record : Record A R) (row : Derived A R)
 (inputsHeld : ∀ input∈row.inputs,input∈observations record) : Record A R :=
 {record with
  derived := record.derived++[row]
  provenance := by
   intro d hd input hi
   rw [SFT.Mathematics.ExactTraceArithmetic.mapAppend]
   rw [←SFT.Mathematics.ExactTraceArithmetic.appendAssociative]
   apply memAppendLeft
   cases memAppendCases d record.derived [row] hd with
   | inl old => exact record.provenance d old input hi
   | inr fresh => cases fresh with
     | head => exact inputsHeld input hi
     | tail _ impossible => cases impossible}

def appendControl {A R : Type} (record : Record A R) (control : Control) : Record A R :=
 {record with controls := record.controls++[control]}

theorem rawSuccessorRetainsOld {A R : Type} (record : Record A R) (row prior : Observation A R)
 (held : prior∈observations record) : prior∈observations (appendRaw record row) := by
 cases everyObservationAccounted record prior held with
 | inl old => exact everyRawRetained _ _ (memAppendLeft _ _ _ old)
 | inr derived => obtain ⟨d,hd,equal⟩ := derived; exact equal ▸ everyDerivedRetained _ d hd

theorem newRawRetained {A R : Type} (record : Record A R) (row : Observation A R) :
 row∈observations (appendRaw record row) := everyRawRetained _ _ (memAppendRight _ _ _ (.head []))

theorem derivedSuccessor {A R : Type} (record : Record A R) (row : Derived A R)
 (inputsHeld : ∀ input∈row.inputs,input∈observations record) :
 observations (appendDerived record row inputsHeld)=observations record++[row.result] := by
 unfold observations appendDerived
 rw [SFT.Mathematics.ExactTraceArithmetic.mapAppend]
 exact (SFT.Mathematics.ExactTraceArithmetic.appendAssociative _ _ _).symm

theorem controlSuccessor {A R : Type} (record : Record A R) (control : Control) :
 adverseControls (appendControl record control)=adverseControls record++([control].filter adverse) :=
 filterAppendExact _ _ _

theorem priorControlRetained {A R : Type} (record : Record A R) (control prior : Control)
 (held : prior∈record.controls) : prior∈(appendControl record control).controls := memAppendLeft _ _ _ held

theorem uncertaintyRetained {A R : Type} (record : Record A R) (row : Observation A R)
 (held : row∈record.raw) (alternative : SFT.Physics.MeasurementUncertainty.Decision A)
 (member : alternative∈row.uncertainty.decisions) (admissible : alternative.stillAdmissible=true) :
 alternative∈UncertaintyRecord.alternatives row.uncertainty :=
 UncertaintyRecord.allCompatibleRetained row.uncertainty alternative member admissible

theorem sourceBoundaryRetained {A R : Type} (record : Record A R) (control : Control) :
 (appendControl record control).measurand=record.measurand ∧
 (appendControl record control).calibration=record.calibration ∧
 (appendControl record control).falsification=record.falsification := ⟨rfl,rfl,rfl⟩

def base {A R : Type} (measurand purpose : HeldLabel) (calibration : AnalyticalCalibration.Map A R)
 (selectivity : AnalyticalSelectivity.Observation calibration.sample.portion R)
 (conditions : Value) (bound : selectivity.conditions=conditions)
 (measurement : Observation A R) (control : Control) (falsification : HeldLabel) : Record A R where
 measurand := measurand
 purpose := purpose
 calibration := calibration
 selectivity := selectivity
 conditions := conditions
 selectivityConditions := bound
 raw := [measurement]
 derived := []
 provenance := fun _ impossible => nomatch impossible
 controls := [control]
 falsification := falsification

theorem baseMeasurement {A R : Type} (measurand purpose : HeldLabel) (calibration : AnalyticalCalibration.Map A R)
 (selectivity : AnalyticalSelectivity.Observation calibration.sample.portion R)
 (conditions : Value) (bound : selectivity.conditions=conditions)
 (measurement : Observation A R) (control : Control) (falsification : HeldLabel) :
 observations (base measurand purpose calibration selectivity conditions bound measurement control falsification)=[measurement] := rfl

theorem baseUnfavorable {A R : Type} (measurand purpose : HeldLabel) (calibration : AnalyticalCalibration.Map A R)
 (selectivity : AnalyticalSelectivity.Observation calibration.sample.portion R)
 (conditions : Value) (bound : selectivity.conditions=conditions)
 (measurement : Observation A R) (control : Control) (falsification : HeldLabel) (failed : adverse control=true) :
 adverseControls (base measurand purpose calibration selectivity conditions bound measurement control falsification)=[control] := by
 unfold adverseControls base
 rw [List.filter_cons_of_pos failed]
 rfl

end SFT.Chemistry.AnalyticalRecord
