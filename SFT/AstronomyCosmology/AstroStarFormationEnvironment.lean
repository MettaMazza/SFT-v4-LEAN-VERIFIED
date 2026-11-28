import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroStarFormationEnvironment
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
def original : Obligation := ⟨"SFT-ASTRO-STAR-FORMATION-ENVIRONMENT-001","Environment-to-star-formation relation","interstellar_enrichment_formation","cloud-environment-young-star-carrier","condition-to-formation-rate-comparison","mass-area-time-tracer-selection-and-controls-held","region-and-tracer-bounded","Star-formation relations retain region, tracer, time, selection and controls.","Reject a universal rate from one tracer or region."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "period_three_partitions_one") with
 | none => false
 | some row => row.2
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.AstroStarFormationEnvironment
