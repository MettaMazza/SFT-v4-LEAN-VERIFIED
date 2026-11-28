import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroLensing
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
def original : Obligation := ⟨"SFT-ASTRO-LENSING-001","Gravitational-lensing observation","large_scale_expansion","source-lens-observer-image-carrier","multiple-path-distortion-relation","redshifts-geometry-selection-mass-model-and-errors-held","lensing-model-bounded","Lensing retains source, lens, observer, geometry, mass model and degeneracies.","Reject if an image distortion uniquely identifies mass without alternatives."⟩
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
end SFT.AstronomyCosmology.AstroLensing
