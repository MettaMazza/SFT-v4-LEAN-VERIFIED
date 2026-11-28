import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroDarkMatterEvidence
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
def original : Obligation := ⟨"SFT-ASTRO-DARK-MATTER-EVIDENCE-001","Dark-matter evidence class","dark_horizon_unobserved","visible-tracer-gravitational-residual-carrier","observed-motion-lensing-growth-comparison","baryons-geometry-selection-alternatives-and-errors-held","dark-inference-bounded","Dark-matter evidence is a cross-probe residual with baryons and alternatives retained.","Reject if one anomaly or prior preference uniquely selects a carrier."⟩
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
end SFT.AstronomyCosmology.AstroDarkMatterEvidence
