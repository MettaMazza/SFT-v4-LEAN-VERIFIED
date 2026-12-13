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

structure PhysicsRelations (Emission Observation SourceClock ObserverClock Cell Carrier : Type) where
 evolution : CosmoStructureGrowth.Evolution
 observations : List (CosmoRedshift.Record Emission Observation SourceClock ObserverClock Cell Carrier)

structure Handoff (Emission Observation SourceClock ObserverClock Cell Carrier : Type) where
 physics : PhysicsRelations Emission Observation SourceClock ObserverClock Cell Carrier
 measured : MeasuredInputs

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
