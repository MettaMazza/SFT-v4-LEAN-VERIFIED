import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.AstroBlackHole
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
def original : Obligation := ⟨"SFT-ASTRO-BLACK-HOLE-001","Black-hole candidate and horizon evidence","compact_high_energy_multimessenger","source-orbit-accretion-wave-carrier","compactness-and-horizon-consequence-relation","mass-spin-environment-messenger-and-alternatives-held","horizon-evidence-bounded","A black-hole claim retains dynamical mass, compactness, environment, messenger and alternatives.","Reject if darkness alone proves a horizon or interior ontology."⟩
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
end SFT.AstronomyCosmology.AstroBlackHole
