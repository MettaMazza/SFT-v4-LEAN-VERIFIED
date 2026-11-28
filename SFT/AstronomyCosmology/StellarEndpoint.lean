import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.StellarEndpoint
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
def original : Obligation := ⟨"SFT-ASTRO-STELLAR-ENDPOINT-001","Stellar terminal state","stellar_systems","progenitor-transition-remnant-carrier","mass-composition-loss-collapse-relation","progenitor-event-remnant-ejecta-and-uncertainty-held","endpoint-class-bounded","Terminal state links progenitor, transition, remnant and ejecta without erasing alternatives.","Reject if remnant class is inferred without progenitor and event boundaries."⟩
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
end SFT.AstronomyCosmology.StellarEndpoint
