import SFT.EngineeringTranslation.StructuralModel
namespace SFT.EngineeringTranslation.EngineeringPhysicalHandoff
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
def original : Obligation := ⟨"SFT-ENG-PHYSICAL-HANDOFF-001","Physical sciences handoff","ownership_anomaly_handoffs","physical-law-component-environment-carrier","law-to-physical-implementation-relation","law-receipts-materials-geometry-boundary-measurements-and-failures-held","physical-design-bounded","Physics, Chemistry, Materials, Earth and Astronomy own their laws; Engineering owns bounded artifacts using them.","Reject if material or environmental behavior is inferred from product success without scientific admission."⟩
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
end SFT.EngineeringTranslation.EngineeringPhysicalHandoff
