import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroCosmicHorizon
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
def original : Obligation := ⟨"SFT-ASTRO-COSMIC-HORIZON-001","Cosmic horizon","dark_horizon_unobserved","observer-signal-reach-carrier","finite-history-causal-access-relation","observer-epoch-propagation-law-and-boundary-held","horizon-definition-bounded","A horizon is an observer- and epoch-bound causal access limit under admitted propagation.","Reject if unobserved beyond-horizon state is relabelled observed absence."⟩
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
end SFT.AstronomyCosmology.AstroCosmicHorizon
