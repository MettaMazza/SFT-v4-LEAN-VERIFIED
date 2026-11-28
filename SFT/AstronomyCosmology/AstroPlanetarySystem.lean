import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroPlanetarySystem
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
def original : Obligation := ⟨"SFT-ASTRO-PLANETARY-SYSTEM-001","Planetary-system identity","planetary_small_body","host-orbiting-body-joint-carrier","bound-orbit-and-interaction-relation","host-bodies-orbits-masses-epochs-and-errors-held","system-detection-bounded","A planetary system is a host-and-body organization with orbits, interactions and detection limits retained.","Reject if candidates or unseen completeness are treated as confirmed bodies."⟩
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
end SFT.AstronomyCosmology.AstroPlanetarySystem
