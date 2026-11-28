import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroSmallBody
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
def original : Obligation := ⟨"SFT-ASTRO-SMALL-BODY-001","Small-body population","planetary_small_body","selection-bounded-comet-asteroid-carrier","orbit-size-composition-population-relation","survey-selection-orbits-activity-and-completeness-held","small-body-survey-bounded","Small-body inference retains survey selection, orbit, activity, composition and completeness.","Reject if detected objects are treated as the complete population."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "period_three_recurs") with
 | none => false
 | some row => row.2
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.AstroSmallBody
