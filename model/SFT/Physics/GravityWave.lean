import SFT.Physics.GravityFieldSource
import SFT.Physics.BoundarySupport
import SFT.Physics.WavePropagation
namespace SFT.Physics.GravityWave
open MechanicalEvents

set_option genInjectivity false in
structure Carrier (Part Support State Clock : Type)
 (adjacent : Event (GravityFieldSource.Energy Support State Clock) → Event (GravityFieldSource.Energy Support State Clock) → Prop) where
 sourceChange : GravityFieldSource.Change Support State Clock adjacent
 recurrence : MechanicalDuration.Recurrence (GravityFieldSource.Change Support State Clock adjacent)
 sourceAtStart : recurrence.first.carrier=sourceChange
 boundary : SpacetimeLimitSpeed.Elementary (GravityFieldSource.Energy Support State Clock) Clock Support adjacent
 boundarySource : boundary.relation.source=sourceChange.first
 normal : BoundarySupport.HeldNormal
 threeDirections : (BoundarySupport.spatialCarrier normal).length=3
 polarization : String
 transverse : polarization ∈ BoundarySupport.boundaryDirections normal
 momentum : MechanicalMomentum.Momentum Part Support State Clock
 sourceContent : momentum.content=sourceChange.first.carrier.content

theorem Carrier.mk.inj {Part Support State Clock : Type} {adjacent : SFT.Physics.MechanicalEvents.Event (SFT.Physics.GravityFieldSource.Energy Support State Clock) → SFT.Physics.MechanicalEvents.Event (SFT.Physics.GravityFieldSource.Energy Support State Clock) → Prop} {sourceChange : SFT.Physics.GravityFieldSource.Change Support State Clock adjacent} {recurrence : SFT.Physics.MechanicalDuration.Recurrence (SFT.Physics.GravityFieldSource.Change Support State Clock adjacent)} {sourceAtStart : SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.MechanicalDuration.Recurrence.first recurrence) = sourceChange} {boundary : SFT.Physics.SpacetimeLimitSpeed.Elementary (SFT.Physics.GravityFieldSource.Energy Support State Clock) Clock Support adjacent} {boundarySource : SFT.Physics.SpacetimeEvent.Relation.source (SFT.Physics.SpacetimeLimitSpeed.Elementary.relation boundary) = SFT.Physics.GravityFieldSource.Change.first sourceChange} {normal : SFT.Physics.BoundarySupport.HeldNormal} {threeDirections : List.length (SFT.Physics.BoundarySupport.spatialCarrier normal) = 3} {polarization : String} {transverse : polarization ∈ SFT.Physics.BoundarySupport.boundaryDirections normal} {momentum : SFT.Physics.MechanicalMomentum.Momentum Part Support State Clock} {sourceContent : SFT.Physics.MechanicalMomentum.Momentum.content momentum = SFT.Physics.MatterMassEnergy.Conversion.content (SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.GravityFieldSource.Change.first sourceChange))} {sourceChange_1 : SFT.Physics.GravityFieldSource.Change Support State Clock adjacent} {recurrence_1 : SFT.Physics.MechanicalDuration.Recurrence (SFT.Physics.GravityFieldSource.Change Support State Clock adjacent)} {sourceAtStart_1 : SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.MechanicalDuration.Recurrence.first recurrence_1) = sourceChange_1} {boundary_1 : SFT.Physics.SpacetimeLimitSpeed.Elementary (SFT.Physics.GravityFieldSource.Energy Support State Clock) Clock Support adjacent} {boundarySource_1 : SFT.Physics.SpacetimeEvent.Relation.source (SFT.Physics.SpacetimeLimitSpeed.Elementary.relation boundary_1) = SFT.Physics.GravityFieldSource.Change.first sourceChange_1} {normal_1 : SFT.Physics.BoundarySupport.HeldNormal} {threeDirections_1 : List.length (SFT.Physics.BoundarySupport.spatialCarrier normal_1) = 3} {polarization_1 : String} {transverse_1 : polarization_1 ∈ SFT.Physics.BoundarySupport.boundaryDirections normal_1} {momentum_1 : SFT.Physics.MechanicalMomentum.Momentum Part Support State Clock} {sourceContent_1 : SFT.Physics.MechanicalMomentum.Momentum.content momentum_1 = SFT.Physics.MatterMassEnergy.Conversion.content (SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.GravityFieldSource.Change.first sourceChange_1))} (h : Carrier.mk sourceChange recurrence sourceAtStart boundary boundarySource normal threeDirections polarization transverse momentum sourceContent = Carrier.mk sourceChange_1 recurrence_1 sourceAtStart_1 boundary_1 boundarySource_1 normal_1 threeDirections_1 polarization_1 transverse_1 momentum_1 sourceContent_1) :
    sourceChange = sourceChange_1 ∧ recurrence = recurrence_1 ∧ boundary = boundary_1 ∧ normal = normal_1 ∧ polarization = polarization_1 ∧ momentum = momentum_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Carrier.mk.inj_iff {Part Support State Clock : Type} {adjacent : SFT.Physics.MechanicalEvents.Event (SFT.Physics.GravityFieldSource.Energy Support State Clock) → SFT.Physics.MechanicalEvents.Event (SFT.Physics.GravityFieldSource.Energy Support State Clock) → Prop} {sourceChange : SFT.Physics.GravityFieldSource.Change Support State Clock adjacent} {recurrence : SFT.Physics.MechanicalDuration.Recurrence (SFT.Physics.GravityFieldSource.Change Support State Clock adjacent)} {sourceAtStart : SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.MechanicalDuration.Recurrence.first recurrence) = sourceChange} {boundary : SFT.Physics.SpacetimeLimitSpeed.Elementary (SFT.Physics.GravityFieldSource.Energy Support State Clock) Clock Support adjacent} {boundarySource : SFT.Physics.SpacetimeEvent.Relation.source (SFT.Physics.SpacetimeLimitSpeed.Elementary.relation boundary) = SFT.Physics.GravityFieldSource.Change.first sourceChange} {normal : SFT.Physics.BoundarySupport.HeldNormal} {threeDirections : List.length (SFT.Physics.BoundarySupport.spatialCarrier normal) = 3} {polarization : String} {transverse : polarization ∈ SFT.Physics.BoundarySupport.boundaryDirections normal} {momentum : SFT.Physics.MechanicalMomentum.Momentum Part Support State Clock} {sourceContent : SFT.Physics.MechanicalMomentum.Momentum.content momentum = SFT.Physics.MatterMassEnergy.Conversion.content (SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.GravityFieldSource.Change.first sourceChange))} {sourceChange_1 : SFT.Physics.GravityFieldSource.Change Support State Clock adjacent} {recurrence_1 : SFT.Physics.MechanicalDuration.Recurrence (SFT.Physics.GravityFieldSource.Change Support State Clock adjacent)} {sourceAtStart_1 : SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.MechanicalDuration.Recurrence.first recurrence_1) = sourceChange_1} {boundary_1 : SFT.Physics.SpacetimeLimitSpeed.Elementary (SFT.Physics.GravityFieldSource.Energy Support State Clock) Clock Support adjacent} {boundarySource_1 : SFT.Physics.SpacetimeEvent.Relation.source (SFT.Physics.SpacetimeLimitSpeed.Elementary.relation boundary_1) = SFT.Physics.GravityFieldSource.Change.first sourceChange_1} {normal_1 : SFT.Physics.BoundarySupport.HeldNormal} {threeDirections_1 : List.length (SFT.Physics.BoundarySupport.spatialCarrier normal_1) = 3} {polarization_1 : String} {transverse_1 : polarization_1 ∈ SFT.Physics.BoundarySupport.boundaryDirections normal_1} {momentum_1 : SFT.Physics.MechanicalMomentum.Momentum Part Support State Clock} {sourceContent_1 : SFT.Physics.MechanicalMomentum.Momentum.content momentum_1 = SFT.Physics.MatterMassEnergy.Conversion.content (SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.GravityFieldSource.Change.first sourceChange_1))} :
    Carrier.mk sourceChange recurrence sourceAtStart boundary boundarySource normal threeDirections polarization transverse momentum sourceContent = Carrier.mk sourceChange_1 recurrence_1 sourceAtStart_1 boundary_1 boundarySource_1 normal_1 threeDirections_1 polarization_1 transverse_1 momentum_1 sourceContent_1 ↔ sourceChange = sourceChange_1 ∧ recurrence = recurrence_1 ∧ boundary = boundary_1 ∧ normal = normal_1 ∧ polarization = polarization_1 ∧ momentum = momentum_1 := by
  constructor
  · exact Carrier.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


variable {Part Support State Clock : Type}
variable {adjacent : Event (GravityFieldSource.Energy Support State Clock) → Event (GravityFieldSource.Energy Support State Clock) → Prop}

def energy (wave : Carrier Part Support State Clock adjacent) := GravityFieldSource.sourceEnergy wave.sourceChange
def speed (wave : Carrier Part Support State Clock adjacent) := SpacetimeLimitSpeed.boundaryRatio wave.boundary

theorem completeSourceRecurs (wave : Carrier Part Support State Clock adjacent) :
 wave.recurrence.last.carrier=wave.sourceChange := wave.recurrence.returnsToCarrier.trans wave.sourceAtStart

theorem everyNonnormalDirectionRetained (wave : Carrier Part Support State Clock adjacent) (direction : String) :
 direction ∈ BoundarySupport.boundaryDirections wave.normal ↔
 direction ∈ BoundarySupport.spatialCarrier wave.normal ∧ direction ≠ wave.normal.normal :=
 BoundarySupport.allNonnormalRetained wave.normal direction

theorem transverseRankTwo (wave : Carrier Part Support State Clock adjacent) :
 (BoundarySupport.boundaryDirections wave.normal).length=2 :=
 BoundarySupport.retainedRankTwo wave.normal wave.threeDirections

theorem polarizationNotLongitudinal (wave : Carrier Part Support State Clock adjacent) :
 wave.polarization ≠ wave.normal.normal := (everyNonnormalDirectionRetained wave wave.polarization).mp wave.transverse |>.2

theorem elementaryPropagation (wave : Carrier Part Support State Clock adjacent) :
 MechanicalEvents.count (FieldLocality.trace (SpacetimeEvent.completePath wave.boundary.relation))=1 :=
 SpacetimeLimitSpeed.oneElementaryRecurrence wave.boundary

theorem exactLimitingRatio (wave : Carrier Part Support State Clock adjacent) :
 (wave.boundary.relation.spatial.separation.numerator * (SpacetimeLimitSpeed.duration wave.boundary).denominator) * (speed wave).denominator =
 (speed wave).numerator * (wave.boundary.relation.spatial.separation.denominator * (SpacetimeLimitSpeed.duration wave.boundary).numerator) :=
 SpacetimeLimitSpeed.boundaryRatioExact wave.boundary

theorem positiveEnergy (wave : Carrier Part Support State Clock adjacent) :
 0 < (energy wave).numerator := GravityFieldSource.everyChangeHasPositiveSource wave.sourceChange

def detached (wave : Carrier Part Support State Clock adjacent) (records : List SFT.Host.Canonical.Value) :=
 records.map (fun record => (⟨wave,none,record⟩ : FieldRadiation.Observation _))

theorem completeDetachedRecords (wave : Carrier Part Support State Clock adjacent) (records : List SFT.Host.Canonical.Value) :
 (detached wave records).map FieldRadiation.Observation.record=records := by
 induction records with
 | nil => rfl
 | cons record rest ih => exact congrArg (List.cons record) ih

theorem completeEnergyMomentumPolarization (wave : Carrier Part Support State Clock adjacent) (records : List SFT.Host.Canonical.Value) :
 (detached wave records).map (fun obs => (energy obs.carrier,obs.carrier.momentum,obs.carrier.polarization)) =
 records.map (fun _ => (energy wave,wave.momentum,wave.polarization)) := by
 induction records with
 | nil => rfl
 | cons record rest ih => exact congrArg (List.cons (energy wave,wave.momentum,wave.polarization)) ih

theorem noContinuingContact (wave : Carrier Part Support State Clock adjacent) (records : List SFT.Host.Canonical.Value) :
 (detached wave records).map FieldRadiation.Observation.localSourceContact=records.map (fun _ => none) := by
 induction records with
 | nil => rfl
 | cons record rest ih => exact congrArg (List.cons none) ih

theorem causalSourcePath (wave : Carrier Part Support State Clock adjacent) :
 ∀ row ∈ MechanicalEvents.changes (FieldLocality.trace wave.sourceChange.propagation), adjacent row.before row.after :=
 GravityFieldSource.everyPropagationStepAdjacent wave.sourceChange

theorem completePathProvenance (wave : Carrier Part Support State Clock adjacent) :
 (MechanicalEvents.changes (FieldLocality.trace wave.sourceChange.propagation)).map (fun row => (row.sourceIdentity,row.actionRecord)) =
 MechanicalEvents.sourceRecords (FieldLocality.trace wave.sourceChange.propagation) :=
 GravityFieldSource.everySourceRecordRetained wave.sourceChange
end SFT.Physics.GravityWave
