import SFT.Physics.WavePeriodFrequency
namespace SFT.Physics.WavePropagation
open MechanicalEvents

set_option genInjectivity false in
structure Transport (State Clock Cell Carrier : Type) where
  wave : WavePeriodFrequency.Wave State Clock
  source : QuantityCarrier.Observation Carrier
  start : Event Cell
  adjacent : Event Cell → Event Cell → Prop
  arrivals : List (FieldLocality.Arrival adjacent start)
  phaseAt : (arrival : FieldLocality.Arrival adjacent start) → MechanicalAngularMotion.Position wave.cycle

theorem Transport.mk.inj {State Clock Cell Carrier : Type} {wave : SFT.Physics.WavePeriodFrequency.Wave State Clock} {source : SFT.Physics.QuantityCarrier.Observation Carrier} {start : SFT.Physics.MechanicalEvents.Event Cell} {adjacent : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrivals : List (SFT.Physics.FieldLocality.Arrival adjacent start)} {phaseAt : SFT.Physics.FieldLocality.Arrival adjacent start → SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle wave)} {wave_1 : SFT.Physics.WavePeriodFrequency.Wave State Clock} {source_1 : SFT.Physics.QuantityCarrier.Observation Carrier} {start_1 : SFT.Physics.MechanicalEvents.Event Cell} {adjacent_1 : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrivals_1 : List (SFT.Physics.FieldLocality.Arrival adjacent_1 start_1)} {phaseAt_1 : SFT.Physics.FieldLocality.Arrival adjacent_1 start_1 → SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle wave_1)} (h : Transport.mk wave source start adjacent arrivals phaseAt = Transport.mk wave_1 source_1 start_1 adjacent_1 arrivals_1 phaseAt_1) :
    wave = wave_1 ∧ source = source_1 ∧ start = start_1 ∧ adjacent = adjacent_1 ∧ arrivals ≍ arrivals_1 ∧ phaseAt ≍ phaseAt_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, HEq.rfl, HEq.rfl⟩

theorem Transport.mk.inj_iff {State Clock Cell Carrier : Type} {wave : SFT.Physics.WavePeriodFrequency.Wave State Clock} {source : SFT.Physics.QuantityCarrier.Observation Carrier} {start : SFT.Physics.MechanicalEvents.Event Cell} {adjacent : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrivals : List (SFT.Physics.FieldLocality.Arrival adjacent start)} {phaseAt : SFT.Physics.FieldLocality.Arrival adjacent start → SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle wave)} {wave_1 : SFT.Physics.WavePeriodFrequency.Wave State Clock} {source_1 : SFT.Physics.QuantityCarrier.Observation Carrier} {start_1 : SFT.Physics.MechanicalEvents.Event Cell} {adjacent_1 : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrivals_1 : List (SFT.Physics.FieldLocality.Arrival adjacent_1 start_1)} {phaseAt_1 : SFT.Physics.FieldLocality.Arrival adjacent_1 start_1 → SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle wave_1)} :
    Transport.mk wave source start adjacent arrivals phaseAt = Transport.mk wave_1 source_1 start_1 adjacent_1 arrivals_1 phaseAt_1 ↔ wave = wave_1 ∧ source = source_1 ∧ start = start_1 ∧ adjacent = adjacent_1 ∧ arrivals ≍ arrivals_1 ∧ phaseAt ≍ phaseAt_1 := by
  constructor
  · exact Transport.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


variable {State Clock Cell Carrier : Type}

def records (t : Transport State Clock Cell Carrier) :=
  t.arrivals.map (fun a => (t.source,t.wave,a.destination,t.phaseAt a))

theorem completeSupport (t : Transport State Clock Cell Carrier) :
    (records t).map (fun r => r.2.2.1) = FieldLocality.accessible t.arrivals := by
  have all (arrivals : List (FieldLocality.Arrival t.adjacent t.start)) :
      (arrivals.map (fun a => (t.source,t.wave,a.destination,t.phaseAt a))).map (fun r => r.2.2.1) =
        arrivals.map FieldLocality.Arrival.destination := by
    induction arrivals with
    | nil => rfl
    | cons a rest ih => exact congrArg (List.cons a.destination) ih
  exact all _

theorem originalCarrierAtEveryCell (t : Transport State Clock Cell Carrier) :
    (records t).map Prod.fst = t.arrivals.map (fun _ => t.source) := by
  have all (arrivals : List (FieldLocality.Arrival t.adjacent t.start)) :
      (arrivals.map (fun a => (t.source,t.wave,a.destination,t.phaseAt a))).map Prod.fst =
        arrivals.map (fun _ => t.source) := by
    induction arrivals with
    | nil => rfl
    | cons a rest ih => exact congrArg (List.cons t.source) ih
  exact all _

theorem frequencyAtEveryCell (t : Transport State Clock Cell Carrier) :
    (records t).map (fun r => WavePeriodFrequency.frequency r.2.1) =
      t.arrivals.map (fun _ => WavePeriodFrequency.frequency t.wave) := by
  have all (arrivals : List (FieldLocality.Arrival t.adjacent t.start)) :
      (arrivals.map (fun a => (t.source,t.wave,a.destination,t.phaseAt a))).map
        (fun r => WavePeriodFrequency.frequency r.2.1) =
        arrivals.map (fun _ => WavePeriodFrequency.frequency t.wave) := by
    induction arrivals with
    | nil => rfl
    | cons a rest ih => exact congrArg (List.cons (WavePeriodFrequency.frequency t.wave)) ih
  exact all _

theorem actualAdjacentPath (t : Transport State Clock Cell Carrier)
    (a : FieldLocality.Arrival t.adjacent t.start) :
    ∀ row ∈ changes (FieldLocality.trace a.propagation), t.adjacent row.before row.after :=
  FieldLocality.everyTransitionAdjacent _

theorem completePhaseAtCell (t : Transport State Clock Cell Carrier)
    (a : FieldLocality.Arrival t.adjacent t.start) :
    changes (t.phaseAt a).initialPath ++ changes (t.phaseAt a).remainingPath =
      changes t.wave.cycle.recurrence.path := MechanicalAngularMotion.wholeTrace _

def appendArrival (t : Transport State Clock Cell Carrier)
    (a : FieldLocality.Arrival t.adjacent t.start) := {t with arrivals := t.arrivals ++ [a]}

theorem successorRetainsAllRecords (t : Transport State Clock Cell Carrier)
    (a : FieldLocality.Arrival t.adjacent t.start) :
    records (appendArrival t a) = records t ++ [(t.source,t.wave,a.destination,t.phaseAt a)] :=
  ReferenceRealization.mapAppendOne _ _ _
end SFT.Physics.WavePropagation
