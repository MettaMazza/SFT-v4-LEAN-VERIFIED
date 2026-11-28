import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroIsm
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
def original : Obligation := ⟨"SFT-ASTRO-ISM-001","Interstellar-medium identity","interstellar_enrichment_formation","multiphase-gas-dust-field-carrier","phase-and-transfer-network","location-phase-species-field-scale-and-time-held","ism-observation-bounded","The interstellar medium is a multiphase carrier with species, dust, fields and transfers retained.","Reject if phases or unseen components are collapsed into one medium."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "period_three_partitions_one") with
 | none => false
 | some row => row.2
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.AstroIsm
