import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroExoplanet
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
def original : Obligation := ⟨"SFT-ASTRO-EXOPLANET-001","Exoplanet observation","planetary_small_body","host-signal-planet-candidate-carrier","transit-radial-imaging-or-timing-inference","method-selection-host-activity-period-and-errors-held","detection-method-bounded","An exoplanet claim retains host, method, signal, selection, stellar activity and alternatives.","Reject if an instrumental or stellar signal is silently promoted to a planet."⟩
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
end SFT.AstronomyCosmology.AstroExoplanet
