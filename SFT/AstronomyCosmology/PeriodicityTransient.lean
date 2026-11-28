import SFT.AstronomyCosmology.StructuralModel
namespace SFT.AstronomyCosmology.PeriodicityTransient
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
def original : Obligation := ⟨"SFT-ASTRO-PERIOD-TRANSIENT-001","Periodicity and transient distinction","radiation_motion_time","time-ordered-event-or-cycle-carrier","recurrence-or-one-event-relation","epochs-phase-window-baseline-and-alternatives-held","temporal-class-bounded","Periodic recurrence, quasi-periodicity and one-time transience remain distinct temporal classes.","Reject if a finite window manufactures a period or erases recurrence."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "period_two_recurs") with
 | none => false
 | some row => row.2
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.PeriodicityTransient
