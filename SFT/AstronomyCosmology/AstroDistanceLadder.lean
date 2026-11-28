import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroDistanceLadder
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
def original : Obligation := ⟨"SFT-ASTRO-DISTANCE-LADDER-001","Distance-ladder composition","large_scale_expansion","anchor-rung-source-carrier","calibration-composition-relation","anchors-rungs-populations-zero-points-and-covariance-held","ladder-version-bounded","A distance ladder is an explicit composition of anchors and rungs with covariance.","Reject if a terminal value is detached from its ladder."⟩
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
end SFT.AstronomyCosmology.AstroDistanceLadder
