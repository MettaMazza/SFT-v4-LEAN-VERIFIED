import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroExpansionRecord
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
def original : Obligation := ⟨"SFT-ASTRO-EXPANSION-RECORD-001","Cosmic expansion record","large_scale_expansion","source-redshift-distance-time-carrier","distance-redshift-comparison-relation","standardization-calibration-selection-covariance-and-era-held","expansion-probe-bounded","Expansion is a multi-probe distance-redshift record with calibration and covariance retained.","Reject if one rung or probe silently sets the law."⟩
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
end SFT.AstronomyCosmology.AstroExpansionRecord
