import SFT.SocialCollectiveSystems.StructuralModel
namespace SFT.SocialCollectiveSystems.SocialSocialNetwork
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
def original : Obligation := ⟨"SFT-SOCIAL-SOCIAL-NETWORK-001","Social network","network_diffusion_transition","agents-typed-links-time-carrier","graph-and-interaction-relation","nodes-link-types-direction-weights-time-and-missing-held","network-construction-bounded","A social network retains node identity, link meaning, direction, time, sampling and missing links.","Reject an abstract edge as a social tie without measurement or infer absent links outside the sample."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "period_three_collective_recurrence") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.SocialCollectiveSystems.SocialSocialNetwork
