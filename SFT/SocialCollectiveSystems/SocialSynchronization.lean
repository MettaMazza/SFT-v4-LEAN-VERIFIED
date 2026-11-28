import SFT.SocialCollectiveSystems.StructuralModel
namespace SFT.SocialCollectiveSystems.SocialSynchronization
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
def original : Obligation := ⟨"SFT-SOCIAL-SYNCHRONIZATION-001","Collective synchronization","network_diffusion_transition","agents-rhythms-coupling-carrier","phase-recurrence-and-coupling-relation","states-times-links-lags-breaks-and-controls-held","synchrony-window-bounded","Synchronization is recurrent phase relation with coupling, lag, breaks and common-cause controls retained.","Reject coincident peaks or shared schedules as endogenous synchronization."⟩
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
end SFT.SocialCollectiveSystems.SocialSynchronization
