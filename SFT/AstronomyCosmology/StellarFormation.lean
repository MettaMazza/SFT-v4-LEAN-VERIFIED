import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.StellarFormation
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
def original : Obligation := ⟨"SFT-ASTRO-STAR-FORMATION-001","Stellar formation","stellar_systems","bound-collapsing-gas-dust-carrier","assembly-heating-cooling-ignition-relation","environment-mass-flow-time-and-evidence-held","formation-history-bounded","Stellar formation is a source-dated assembly history from bound material to sustained stellar state.","Reject if a final star is used as its own formation record."⟩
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
end SFT.AstronomyCosmology.StellarFormation
