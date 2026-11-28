import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroChemicalEnrichment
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
def original : Obligation := ⟨"SFT-ASTRO-CHEMICAL-ENRICHMENT-001","Cosmic chemical enrichment","interstellar_enrichment_formation","source-ejecta-medium-generation-carrier","nucleosynthesis-transfer-mixing-relation","species-yields-sources-time-mixing-and-losses-held","enrichment-history-bounded","Enrichment is a source-to-ejecta-to-medium history retaining species, mixing and losses.","Reject if abundance similarity proves unique provenance."⟩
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
end SFT.AstronomyCosmology.AstroChemicalEnrichment
