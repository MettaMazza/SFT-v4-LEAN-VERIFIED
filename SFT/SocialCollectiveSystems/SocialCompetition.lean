import SFT.SocialCollectiveSystems.StructuralModel
namespace SFT.SocialCollectiveSystems.SocialCompetition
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
def original : Obligation := ⟨"SFT-SOCIAL-COMPETITION-001","Competition","coordination_conflict","agents-scarce-target-rules-carrier","rival-claim-and-allocation-relation","participants-resource-rules-opportunities-outcomes-and-exclusion-held","contest-boundary-declared","Competition is a rule- and resource-bounded rival claim with opportunities and exclusion retained.","Reject if unequal access is hidden or all parallel striving is called competition."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "period_two_reciprocity") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.SocialCollectiveSystems.SocialCompetition
