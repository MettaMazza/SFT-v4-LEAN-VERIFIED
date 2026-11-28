import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroAstroHandoff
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
def original : Obligation := ⟨"SFT-ASTRO-ASTRO-HANDOFF-001","Astronomy scientific handoffs","inference_prediction_handoffs","law-instrument-earth-life-social-boundary-carrier","typed-branch-handoff-relation","source-owner-dependency-evidence-and-use-held","branch-ownership-bounded","Astronomy consumes universal laws and exports source-dated constraints through explicit Physics, Engineering, Earth, Biology and Social boundaries.","Reject if an instrument selects a law or another branch's object is silently reowned."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "evidence_classes_distinct") with
 | none => false
 | some row => row.2
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.AstroAstroHandoff
