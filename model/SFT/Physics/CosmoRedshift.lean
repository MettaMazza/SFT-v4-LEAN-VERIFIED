import SFT.Physics.GravityHorizon
import SFT.Physics.WaveSpeedRelation
namespace SFT.Physics.CosmoRedshift
open SFT.Foundation.ExactOperations

set_option genInjectivity false in
structure Record (Emission Observation SourceClock ObserverClock Cell Carrier : Type) where
 source : QuantityCarrier.Observation Carrier
 emitted : WavePeriodFrequency.Wave Emission SourceClock
 observed : WavePeriodFrequency.Wave Observation ObserverClock
 emissionEvent : MechanicalEvents.Event Cell
 observationEvent : MechanicalEvents.Event Cell
 adjacent : MechanicalEvents.Event Cell → MechanicalEvents.Event Cell → Prop
 path : FieldLocality.Propagation adjacent emissionEvent observationEvent
 sourceLabel : String
 detectorLabel : String

theorem Record.mk.inj {Emission Observation SourceClock ObserverClock Cell Carrier : Type} {source : SFT.Physics.QuantityCarrier.Observation Carrier} {emitted : SFT.Physics.WavePeriodFrequency.Wave Emission SourceClock} {observed : SFT.Physics.WavePeriodFrequency.Wave Observation ObserverClock} {emissionEvent observationEvent : SFT.Physics.MechanicalEvents.Event Cell} {adjacent : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {path : SFT.Physics.FieldLocality.Propagation adjacent emissionEvent observationEvent} {sourceLabel detectorLabel : String} {source_1 : SFT.Physics.QuantityCarrier.Observation Carrier} {emitted_1 : SFT.Physics.WavePeriodFrequency.Wave Emission SourceClock} {observed_1 : SFT.Physics.WavePeriodFrequency.Wave Observation ObserverClock} {emissionEvent_1 observationEvent_1 : SFT.Physics.MechanicalEvents.Event Cell} {adjacent_1 : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {path_1 : SFT.Physics.FieldLocality.Propagation adjacent_1 emissionEvent_1 observationEvent_1} {sourceLabel_1 detectorLabel_1 : String} (h : Record.mk source emitted observed emissionEvent observationEvent adjacent path sourceLabel detectorLabel = Record.mk source_1 emitted_1 observed_1 emissionEvent_1 observationEvent_1 adjacent_1 path_1 sourceLabel_1 detectorLabel_1) :
    source = source_1 ∧ emitted = emitted_1 ∧ observed = observed_1 ∧ emissionEvent = emissionEvent_1 ∧ observationEvent = observationEvent_1 ∧ adjacent = adjacent_1 ∧ path ≍ path_1 ∧ sourceLabel = sourceLabel_1 ∧ detectorLabel = detectorLabel_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, HEq.rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {Emission Observation SourceClock ObserverClock Cell Carrier : Type} {source : SFT.Physics.QuantityCarrier.Observation Carrier} {emitted : SFT.Physics.WavePeriodFrequency.Wave Emission SourceClock} {observed : SFT.Physics.WavePeriodFrequency.Wave Observation ObserverClock} {emissionEvent observationEvent : SFT.Physics.MechanicalEvents.Event Cell} {adjacent : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {path : SFT.Physics.FieldLocality.Propagation adjacent emissionEvent observationEvent} {sourceLabel detectorLabel : String} {source_1 : SFT.Physics.QuantityCarrier.Observation Carrier} {emitted_1 : SFT.Physics.WavePeriodFrequency.Wave Emission SourceClock} {observed_1 : SFT.Physics.WavePeriodFrequency.Wave Observation ObserverClock} {emissionEvent_1 observationEvent_1 : SFT.Physics.MechanicalEvents.Event Cell} {adjacent_1 : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {path_1 : SFT.Physics.FieldLocality.Propagation adjacent_1 emissionEvent_1 observationEvent_1} {sourceLabel_1 detectorLabel_1 : String} :
    Record.mk source emitted observed emissionEvent observationEvent adjacent path sourceLabel detectorLabel = Record.mk source_1 emitted_1 observed_1 emissionEvent_1 observationEvent_1 adjacent_1 path_1 sourceLabel_1 detectorLabel_1 ↔ source = source_1 ∧ emitted = emitted_1 ∧ observed = observed_1 ∧ emissionEvent = emissionEvent_1 ∧ observationEvent = observationEvent_1 ∧ adjacent = adjacent_1 ∧ path ≍ path_1 ∧ sourceLabel = sourceLabel_1 ∧ detectorLabel = detectorLabel_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


variable {Emission Observation SourceClock ObserverClock Cell Carrier : Type}

def ratio (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) :=
 MechanicalVelocity.quotient (WavePeriodFrequency.frequency record.emitted) (WavePeriodFrequency.frequency record.observed)

theorem exactFrequencyRatio (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) :
 ((WavePeriodFrequency.frequency record.emitted).numerator * (WavePeriodFrequency.frequency record.observed).denominator) * (ratio record).denominator =
 (ratio record).numerator * ((WavePeriodFrequency.frequency record.emitted).denominator * (WavePeriodFrequency.frequency record.observed).numerator) :=
 MechanicalVelocity.quotientExact _ _

theorem positiveRatio (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) :
 0 < (ratio record).numerator := (ratio record).positive

theorem forcedRatioUnique (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) (candidate : PositiveFraction)
 (sameCounts : ((WavePeriodFrequency.frequency record.emitted).numerator * (WavePeriodFrequency.frequency record.observed).denominator) * candidate.denominator =
 candidate.numerator * ((WavePeriodFrequency.frequency record.emitted).denominator * (WavePeriodFrequency.frequency record.observed).numerator)) :
 candidate=ratio record := by
 let n := (WavePeriodFrequency.frequency record.emitted).numerator * (WavePeriodFrequency.frequency record.observed).denominator
 let d := (WavePeriodFrequency.frequency record.emitted).denominator * (WavePeriodFrequency.frequency record.observed).numerator
 have hn : 0<n := Nat.mul_pos (WavePeriodFrequency.frequency record.emitted).positive
  (Nat.pos_of_ne_zero (WavePeriodFrequency.frequency record.observed).denominatorNonzero)
 have hd : 0<d := Nat.mul_pos (Nat.pos_of_ne_zero (WavePeriodFrequency.frequency record.emitted).denominatorNonzero)
  (WavePeriodFrequency.frequency record.observed).positive
 exact (FieldGeometricDilution.positiveNormalizationRepresents n d hn hd candidate sameCounts).symm.trans
  (FieldGeometricDilution.positiveNormalizationRepresents n d hn hd (ratio record) (exactFrequencyRatio record))

def relabel (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) (source detector : String) :=
 {record with sourceLabel:=source,detectorLabel:=detector}

theorem detectorAndSourceNamesDoNotSelectRatio (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) (source detector : String) :
 ratio (relabel record source detector)=ratio record := rfl

theorem completeSourceRetained (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) (source detector : String) :
 (relabel record source detector).source=record.source := rfl

theorem bothClockRecordsRetained (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) (source detector : String) :
 (relabel record source detector).emitted.reference=record.emitted.reference ∧
 (relabel record source detector).observed.reference=record.observed.reference := ⟨rfl,rfl⟩

theorem completePathProvenance (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) :
 (MechanicalEvents.changes (FieldLocality.trace record.path)).map (fun row => (row.sourceIdentity,row.actionRecord)) =
 MechanicalEvents.sourceRecords (FieldLocality.trace record.path) := MechanicalEvents.allSourceRecordsRetained _

theorem everyPathStepCausal (record : Record Emission Observation SourceClock ObserverClock Cell Carrier) :
 ∀ row ∈ MechanicalEvents.changes (FieldLocality.trace record.path), record.adjacent row.before row.after :=
 FieldLocality.everyTransitionAdjacent _
end SFT.Physics.CosmoRedshift
