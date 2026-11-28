import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.StellarPopulation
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
def original : Obligation := ⟨"SFT-ASTRO-STELLAR-POPULATION-001","Stellar population","stellar_systems","selection-bounded-star-set-carrier","age-metallicity-mass-distribution-relation","selection-distance-extinction-binaries-and-completeness-held","population-synthesis-bounded","A stellar population retains selection, distance, extinction, binaries and completeness.","Reject if unresolved binaries or selection effects are ignored."⟩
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
end SFT.AstronomyCosmology.StellarPopulation
