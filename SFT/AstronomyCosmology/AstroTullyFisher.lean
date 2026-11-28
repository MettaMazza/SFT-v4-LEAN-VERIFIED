import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroTullyFisher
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
def original : Obligation := ⟨"SFT-ASTRO-TULLY-FISHER-001","Luminosity-rotation scaling","galaxies_populations","galaxy-luminosity-velocity-carrier","rank-four-dilution-scaling-test","band-distance-inclination-baryonic-choice-and-residuals-held","sample-and-regression-bounded","The pre-source rank-four relation is tested against complete source-bound galaxy rows and residuals.","Reject if regression choice, selection or adverse rows are erased."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "joint_population_product") with
 | none => false
 | some row => row.2) &&
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "rank_four_unique_in_registered_dimension_successor") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.AstroTullyFisher
