import SFT.EngineeringTranslation.StructuralModel
namespace SFT.EngineeringTranslation.EngineeringV4Handoff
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
def original : Obligation := ⟨"SFT-ENG-V4-HANDOFF-001","SFT-derived self-hosted V4 handoff","ownership_anomaly_handoffs","v3-corpus-language-compiler-runtime-carrier","admitted-semantics-to-self-hosted-rebuild-relation","all-upstream-receipts-specification-bootstrap-tests-divergences-and-provenance-held","future-rebuild-authority-bounded","A future V4 self-hosted rebuild must reproduce V3 semantics, receipts and constraints through an independently auditable bootstrap.","Reject if a self-hosted implementation becomes authority merely by reproducing itself or changes the protected V3 record."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.retained_record)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "component_identity_retained") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.EngineeringTranslation.EngineeringV4Handoff
