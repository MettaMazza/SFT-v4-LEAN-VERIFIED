import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroResonanceTide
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
def original : Obligation := ⟨"SFT-ASTRO-RESONANCE-TIDE-001","Orbital resonance and tidal state","planetary_small_body","coupled-orbit-spin-carrier","integer-recurrence-and-dissipation-relation","periods-phases-bodies-history-and-errors-held","resonance-baseline-bounded","Resonance is joint recurrence; tidal locking additionally retains dissipative history.","Reject a near ratio without phase recurrence or a lock without history."⟩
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
end SFT.AstronomyCosmology.AstroResonanceTide
