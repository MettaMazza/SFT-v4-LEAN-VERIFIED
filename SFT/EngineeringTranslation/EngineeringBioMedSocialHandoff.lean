import SFT.EngineeringTranslation.StructuralModel
namespace SFT.EngineeringTranslation.EngineeringBioMedSocialHandoff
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
def original : Obligation := ⟨"SFT-ENG-BIO-MED-SOCIAL-HANDOFF-001","Biological, medical and social handoff","ownership_anomaly_handoffs","organism-user-population-device-carrier","science-and-context-to-intervention-relation","biological-clinical-social-receipts-users-ethics-harms-and-access-held","human-use-bounded","Biology, Medicine, Consciousness and Social Science retain their evidence while Engineering translates a bounded intervention.","Reject if device performance proves diagnosis, subjective experience, equal access or ethical legitimacy."⟩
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
end SFT.EngineeringTranslation.EngineeringBioMedSocialHandoff
