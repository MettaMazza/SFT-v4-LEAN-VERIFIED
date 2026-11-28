import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroPrimordialAbundance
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
def original : Obligation := ⟨"SFT-ASTRO-PRIMORDIAL-ABUNDANCE-001","Primordial abundance record","early_background_abundance","species-environment-abundance-carrier","reaction-history-to-abundance-relation","species-sites-methods-depletion-and-errors-held","abundance-inference-bounded","Primordial abundance inference retains species, sites, methods, depletion and stellar processing.","Reject if current abundance is silently relabelled primordial."⟩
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
end SFT.AstronomyCosmology.AstroPrimordialAbundance
