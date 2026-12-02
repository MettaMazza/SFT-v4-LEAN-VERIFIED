import SFT.EngineeringTranslation.StructuralModel
namespace SFT.EngineeringTranslation.EngineeringTest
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
def original : Obligation := ⟨"SFT-ENG-TEST-001","Engineering test","measurement_calibration_acceptance","article-condition-procedure-observation-carrier","stimulus-to-response-comparison","article-version-setup-procedure-raw-data-failures-and-deviations-held","test-protocol-bounded","A test retains article version, setup, procedure, raw observations, deviations and unfavorable outcomes.","Reject if a demonstration without a criterion or preserved raw record is called a passed test."⟩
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
end SFT.EngineeringTranslation.EngineeringTest
