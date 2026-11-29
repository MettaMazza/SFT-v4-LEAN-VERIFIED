import SFT.SocialCollectiveSystems.StructuralModel
namespace SFT.SocialCollectiveSystems.SocialBioConscHandoff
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
def original : Obligation := ⟨"SFT-SOCIAL-BIO-CONSC-HANDOFF-001","Biology, consciousness and individual cognition handoff","ownership_handoffs","individual-organism-mind-social-context-carrier","cross-level-evidence-handoff","mechanism-experience-behaviour-context-and-limit-held","level-of-analysis-bounded","Individual mechanisms and experience remain upstream evidence linked to, but not replaced by, collective relations.","Reject biological reduction of an institution or social attribution of a private quale without evidence."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "evidence_classes_distinct") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.SocialCollectiveSystems.SocialBioConscHandoff
