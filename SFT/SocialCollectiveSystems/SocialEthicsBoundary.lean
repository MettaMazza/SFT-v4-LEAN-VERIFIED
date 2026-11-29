import SFT.SocialCollectiveSystems.StructuralModel
namespace SFT.SocialCollectiveSystems.SocialEthicsBoundary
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
def original : Obligation := ⟨"SFT-SOCIAL-ETHICS-BOUNDARY-001","Ethical and value boundary","history_intervention_ethics","affected-agents-values-actions-consequences-carrier","normative-deliberation-and-rights-relation","stakeholders-values-rights-harms-benefits-disagreement-and-power-held","ethical-decision-bounded","Ethical judgment retains affected agents, rights, harms, benefits, disagreement and power and is not relabelled an empirical law.","Reject empirical frequency as moral permission or moral commitment as measured causal fact."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "ordered_history") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.SocialCollectiveSystems.SocialEthicsBoundary
