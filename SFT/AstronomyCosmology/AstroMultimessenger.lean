import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroMultimessenger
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
def original : Obligation := ⟨"SFT-ASTRO-MULTIMESSENGER-001","Multi-messenger association","compact_high_energy_multimessenger","photon-wave-neutrino-particle-event-carrier","space-time-source-association-relation","localizations-clocks-selection-background-and-errors-held","association-window-bounded","Multi-messenger association retains localization, clocks, selection and background coincidence.","Reject if temporal proximity alone proves common origin."⟩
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
end SFT.AstronomyCosmology.AstroMultimessenger
