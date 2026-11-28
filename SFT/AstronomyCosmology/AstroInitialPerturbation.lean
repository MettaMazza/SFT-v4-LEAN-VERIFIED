import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroInitialPerturbation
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
def original : Obligation := ⟨"SFT-ASTRO-INITIAL-PERTURBATION-001","Early perturbation record","early_background_abundance","background-anisotropy-seed-carrier","initial-distinction-to-later-structure-relation","scale-spectrum-phase-covariance-and-transfer-held","seed-inference-bounded","An early perturbation record retains scale, spectrum, covariance and transfer to later tracers.","Reject if later structure uniquely reconstructs an unrecorded initial state."⟩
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
end SFT.AstronomyCosmology.AstroInitialPerturbation
