import SFT.EngineeringTranslation.StructuralModel
namespace SFT.EngineeringTranslation.EngineeringPortableData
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
def original : Obligation := ⟨"SFT-ENG-PORTABLE-DATA-001","Portable data and record format","cross_platform_accessibility","record-format-reader-platform-carrier","serialized-record-to-equivalent-reading-relation","schema-encoding-version-units-errors-and-migrations-held","format-version-bounded","A portable record has an open schema, explicit encoding, version, units, errors and migration path.","Reject if one proprietary application or unstated locale is required to interpret it."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.retained_record)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "cross_platform_count_positive_finite") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.EngineeringTranslation.EngineeringPortableData
