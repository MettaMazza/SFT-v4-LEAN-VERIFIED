import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.StellarStructure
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
def original : Obligation := ⟨"SFT-ASTRO-STELLAR-STRUCTURE-001","Stellar structure","stellar_systems","layered-stellar-state-carrier","gravity-pressure-energy-transport-balance","mass-radius-composition-temperature-luminosity-and-age-held","stellar-model-observation-bounded","A stellar state retains layers, mass, radius, composition, energy transport and observation boundary.","Reject if model state is relabelled direct interior observation."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "positive_ordered_history") with
 | none => false
 | some row => row.2
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.StellarStructure
