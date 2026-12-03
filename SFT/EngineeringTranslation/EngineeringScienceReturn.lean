import SFT.EngineeringTranslation.StructuralModel
namespace SFT.EngineeringTranslation.EngineeringScienceReturn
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
def original : Obligation := ⟨"SFT-ENG-SCIENCE-RETURN-001","Return of anomaly to science","ownership_anomaly_handoffs","engineering-anomaly-owner-question-carrier","validated-deviation-to-categorical-handoff-relation","upstream-receipts-implementation-audit-controls-data-and-open-question-held","disciplinary-ownership-bounded","A validated anomaly returns as a question to its categorical science owner; it does not enter the model through Engineering.","Reject if the implementation directly edits a scientific law or bypasses branch admission."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.retained_record)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "component_identity_retained") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.EngineeringTranslation.EngineeringScienceReturn
