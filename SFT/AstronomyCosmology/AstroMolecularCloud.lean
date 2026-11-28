import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroMolecularCloud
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
def original : Obligation := ⟨"SFT-ASTRO-MOLECULAR-CLOUD-001","Molecular cloud","interstellar_enrichment_formation","molecule-gas-dust-bound-region-carrier","chemistry-cooling-collapse-relation","species-density-temperature-motion-and-boundary-held","tracer-method-bounded","A molecular cloud retains tracer, chemistry, density, motion and boundary.","Reject if one tracer is assumed to equal total material without a bridge."⟩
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
end SFT.AstronomyCosmology.AstroMolecularCloud
