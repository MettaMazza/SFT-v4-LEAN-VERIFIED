import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroDarkEnergyEvidence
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
def original : Obligation := ⟨"SFT-ASTRO-DARK-ENERGY-EVIDENCE-001","Dark-energy evidence class","dark_horizon_unobserved","distance-growth-expansion-residual-carrier","multi-probe-acceleration-comparison","calibration-covariance-model-boundary-and-alternatives-held","dark-energy-inference-bounded","Dark-energy evidence retains distance, growth, calibration, covariance and alternatives.","Reject if acceleration data alone fixes ontology or an equation of state."⟩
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
end SFT.AstronomyCosmology.AstroDarkEnergyEvidence
