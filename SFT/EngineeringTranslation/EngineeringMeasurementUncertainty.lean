import SFT.EngineeringTranslation.StructuralModel
namespace SFT.EngineeringTranslation.EngineeringMeasurementUncertainty
structure Obligation where
 claim_id : String
 title : String
 family : String
 carrier : String
 relation : String
 retained_record : String
 evidence_boundary : String
 statement : String
 falsification_condition : String
def original : Obligation := ⟨"SFT-ENG-MEASUREMENT-UNCERTAINTY-001","Measurement uncertainty","measurement_calibration_acceptance","result-source-variation-bound-carrier","sources-to-declared-result-region-relation","components-method-correlation-coverage-boundary-and-version-held","uncertainty-model-bounded","Measurement uncertainty retains declared sources, correlations, method, coverage and revision.","Reject if uncertainty is omitted, tuned to force agreement or treated as proof error."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.retained_record)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "evidence_classes_distinct") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.EngineeringTranslation.EngineeringMeasurementUncertainty
