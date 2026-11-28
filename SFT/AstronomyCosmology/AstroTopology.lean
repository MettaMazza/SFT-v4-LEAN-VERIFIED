import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroTopology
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
def original : Obligation := ⟨"SFT-ASTRO-TOPOLOGY-001","Cosmic topology claim","dark_horizon_unobserved","observable-pattern-identification-carrier","global-identification-consequence-relation","survey-mask-scale-pattern-controls-and-alternatives-held","observable-domain-bounded","Topology claims require observable repeated-pattern consequences and controls.","Reject if mathematical possibility is counted as observation."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "observation_never_recovers_unheld_predecessor") with
 | none => false
 | some row => row.2
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.AstroTopology
