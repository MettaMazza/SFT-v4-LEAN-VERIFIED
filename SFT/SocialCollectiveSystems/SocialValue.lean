import SFT.SocialCollectiveSystems.StructuralModel
namespace SFT.SocialCollectiveSystems.SocialValue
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
def original : Obligation := ⟨"SFT-SOCIAL-VALUE-001","Social valuation","exchange_allocation_distribution","agent-object-purpose-context-carrier","preference-and-tradeoff-relation","agent-purpose-options-information-time-and-conflict-held","valuation-context-bounded","Valuation is agent-, purpose-, option- and context-bound and cannot become an intrinsic universal scalar by declaration.","Reject if market price, vote or survey mean is equated with universal human value."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "allocation_closes") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.SocialCollectiveSystems.SocialValue
