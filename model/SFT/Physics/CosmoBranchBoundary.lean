import SFT.Physics.CosmoStructureGrowth
namespace SFT.Physics.CosmoBranchBoundary

-- cosmological_boundary_laws.py:BRANCH_BOUNDARY. These are the three
-- source-declared external input roles, not additional physical laws.
inductive ExternalKind where
 | objectCensus | historicalInitialState | inferredChronology

set_option genInjectivity false in
structure MeasuredInputs where
 objectCensus : List String
 historicalInitialState : List String
 inferredChronology : List String

theorem MeasuredInputs.mk.inj {x0 x1 x2 y0 y1 y2} (h : MeasuredInputs.mk x0 x1 x2 = MeasuredInputs.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem MeasuredInputs.mk.inj_iff {x0 x1 x2 y0 y1 y2} : MeasuredInputs.mk x0 x1 x2 = MeasuredInputs.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact MeasuredInputs.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def externalRows (inputs : MeasuredInputs) : ExternalKind → List String
 | .objectCensus => inputs.objectCensus
 | .historicalInitialState => inputs.historicalInitialState
 | .inferredChronology => inputs.inferredChronology

set_option genInjectivity false in
structure PhysicsRelations (Emission Observation SourceClock ObserverClock Cell Carrier : Type) where
 evolution : CosmoStructureGrowth.Evolution
 observations : List (CosmoRedshift.Record Emission Observation SourceClock ObserverClock Cell Carrier)

theorem PhysicsRelations.mk.inj {Emission Observation SourceClock ObserverClock Cell Carrier : Type} {evolution : SFT.Physics.CosmoStructureGrowth.Evolution} {observations : List (SFT.Physics.CosmoRedshift.Record Emission Observation SourceClock ObserverClock Cell Carrier)} {evolution_1 : SFT.Physics.CosmoStructureGrowth.Evolution} {observations_1 : List (SFT.Physics.CosmoRedshift.Record Emission Observation SourceClock ObserverClock Cell Carrier)} (h : PhysicsRelations.mk evolution observations = PhysicsRelations.mk evolution_1 observations_1) :
    evolution = evolution_1 ∧ observations = observations_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem PhysicsRelations.mk.inj_iff {Emission Observation SourceClock ObserverClock Cell Carrier : Type} {evolution : SFT.Physics.CosmoStructureGrowth.Evolution} {observations : List (SFT.Physics.CosmoRedshift.Record Emission Observation SourceClock ObserverClock Cell Carrier)} {evolution_1 : SFT.Physics.CosmoStructureGrowth.Evolution} {observations_1 : List (SFT.Physics.CosmoRedshift.Record Emission Observation SourceClock ObserverClock Cell Carrier)} :
    PhysicsRelations.mk evolution observations = PhysicsRelations.mk evolution_1 observations_1 ↔ evolution = evolution_1 ∧ observations = observations_1 := by
  constructor
  · exact PhysicsRelations.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


set_option genInjectivity false in
structure Handoff (Emission Observation SourceClock ObserverClock Cell Carrier : Type) where
 physics : PhysicsRelations Emission Observation SourceClock ObserverClock Cell Carrier
 measured : MeasuredInputs

theorem Handoff.mk.inj {Emission Observation SourceClock ObserverClock Cell Carrier : Type} {physics : PhysicsRelations Emission Observation SourceClock ObserverClock Cell Carrier} {measured : MeasuredInputs} {physics_1 : PhysicsRelations Emission Observation SourceClock ObserverClock Cell Carrier} {measured_1 : MeasuredInputs} (h : Handoff.mk physics measured = Handoff.mk physics_1 measured_1) :
    physics = physics_1 ∧ measured = measured_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Handoff.mk.inj_iff {Emission Observation SourceClock ObserverClock Cell Carrier : Type} {physics : PhysicsRelations Emission Observation SourceClock ObserverClock Cell Carrier} {measured : MeasuredInputs} {physics_1 : PhysicsRelations Emission Observation SourceClock ObserverClock Cell Carrier} {measured_1 : MeasuredInputs} :
    Handoff.mk physics measured = Handoff.mk physics_1 measured_1 ↔ physics = physics_1 ∧ measured = measured_1 := by
  constructor
  · exact Handoff.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


variable {Emission Observation SourceClock ObserverClock Cell Carrier : Type}
local notation "Transfer" => Handoff Emission Observation SourceClock ObserverClock Cell Carrier

def replaceMeasured (held : Transfer) (inputs : MeasuredInputs) : Transfer :=
 ⟨held.physics,inputs⟩

theorem externalInputsDoNotSelectPhysics (held : Transfer) (inputs : MeasuredInputs) :
 (replaceMeasured held inputs).physics=held.physics := rfl

theorem everyMeasuredRoleRemainsExplicit (held : Transfer) (inputs : MeasuredInputs) (kind : ExternalKind) :
 externalRows (replaceMeasured held inputs).measured kind=externalRows inputs kind := rfl

theorem allObservationRecordsRetained (held : Transfer) (inputs : MeasuredInputs) :
 (replaceMeasured held inputs).physics.observations=held.physics.observations := rfl

theorem registeredEvolutionRetained (held : Transfer) (inputs : MeasuredInputs) :
 (replaceMeasured held inputs).physics.evolution=held.physics.evolution := rfl

theorem finiteEvolutionStillDeterministic (held : Transfer) {initial first second : String} {n : Nat}
 (a : CosmoStructureGrowth.History held.physics.evolution initial n first)
 (b : CosmoStructureGrowth.History held.physics.evolution initial n second) :
 first=second ∧ CosmoStructureGrowth.states a=CosmoStructureGrowth.states b :=
 CosmoStructureGrowth.finiteHistoryDeterministic a b

theorem sourcePathAndClockSupportRetained
 (held : Transfer) (inputs : MeasuredInputs) :
 ((replaceMeasured held inputs).physics.observations.map CosmoDistance.supportAndClocks)=
 (held.physics.observations.map CosmoDistance.supportAndClocks) := rfl

end SFT.Physics.CosmoBranchBoundary
