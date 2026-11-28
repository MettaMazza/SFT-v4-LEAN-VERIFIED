import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroWhiteDwarfNeutronStar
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
def original : Obligation := ⟨"SFT-ASTRO-WHITE-DWARF-NEUTRON-STAR-001","Degenerate remnant classes","compact_high_energy_multimessenger","progenitor-degenerate-remnant-carrier","mass-composition-pressure-endpoint-relation","mass-radius-composition-field-rotation-and-errors-held","remnant-class-bounded","White-dwarf and neutron-star claims retain mass, radius, composition, rotation and field evidence.","Reject if a theoretical limit replaces measurement."⟩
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
end SFT.AstronomyCosmology.AstroWhiteDwarfNeutronStar
