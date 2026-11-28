import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroAstrobiology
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
def original : Obligation := ⟨"SFT-ASTRO-ASTROBIOLOGY-001","Astrobiology and technosignature boundary","inference_prediction_handoffs","environment-signal-life-hypothesis-carrier","biosignature-or-technosignature-comparison","abiotic-controls-selection-contamination-and-replication-held","life-evidence-bounded","Life or technology claims require replicated signals and complete abiotic, instrumental and contamination controls.","Reject an ambiguous signal or habitability proxy as life detection."⟩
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
end SFT.AstronomyCosmology.AstroAstrobiology
