import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroUltimateFate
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
def original : Obligation := ⟨"SFT-ASTRO-ULTIMATE-FATE-001","Cosmic ultimate-fate inference","dark_horizon_unobserved","current-state-law-history-carrier","conditional-future-continuation-relation","state-laws-uncertainty-alternatives-and-domain-held","future-inference-bounded","Ultimate fate is conditional continuation from current records and admitted laws, not an observed terminal state.","Reject if extrapolation uncertainty or alternative lawful continuation is erased."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "observation_never_recovers_unheld_predecessor") with
 | none => false
 | some row => row.2
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.AstroUltimateFate
