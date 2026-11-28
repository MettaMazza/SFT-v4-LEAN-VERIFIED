import SFT.SocialCollectiveSystems.StructuralModel
namespace SFT.SocialCollectiveSystems.SocialGatekeeping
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
def original : Obligation := ⟨"SFT-SOCIAL-GATEKEEPING-001","Scientific and institutional gatekeeping","power_authority_exclusion","contributor-gate-resource-decision-carrier","access-selection-and-recognition-relation","criteria-costs-credentials-decisions-appeals-and-lost-contributions-held","institution-and-period-bounded","Gatekeeping evidence retains criteria, costs, credentials, decisions, appeals and contributions made invisible by exclusion.","Reject prestige as scientific evidence or criticism of prestige as automatic admission of a claim."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "directed_relation_retained") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.SocialCollectiveSystems.SocialGatekeeping
