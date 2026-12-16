import SFT.Materials.MaterialCarrier
import SFT.Physics.MechanicalDuration
import SFT.Mathematics.FoldScalar
namespace SFT.Materials.MaterialLoadHistory
open SFT.Physics.MechanicalEvents SFT.Physics.MechanicalDuration
open SFT.Mathematics.FoldScalar

-- MECH-FATIGUE-CREEP: retain the generated material, loading history,
-- damage/defect organization and declared temperature/time observations.
set_option genInjectivity false in
structure State (C : Type) where
 material : MaterialCarrier.Record C
 load : Scalar
 deformation : Scalar
 damageDefects : SFT.Host.Canonical.Value
 temperature : SFT.Host.Canonical.Value

theorem State.mk.inj {C : Type} {material : SFT.Materials.MaterialCarrier.Record C} {load deformation : SFT.Mathematics.FoldScalar.Scalar} {damageDefects temperature : SFT.Host.Canonical.Value} {material_1 : SFT.Materials.MaterialCarrier.Record C} {load_1 deformation_1 : SFT.Mathematics.FoldScalar.Scalar} {damageDefects_1 temperature_1 : SFT.Host.Canonical.Value} (h : State.mk material load deformation damageDefects temperature = State.mk material_1 load_1 deformation_1 damageDefects_1 temperature_1) :
    material = material_1 ∧ load = load_1 ∧ deformation = deformation_1 ∧ damageDefects = damageDefects_1 ∧ temperature = temperature_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem State.mk.inj_iff {C : Type} {material : SFT.Materials.MaterialCarrier.Record C} {load deformation : SFT.Mathematics.FoldScalar.Scalar} {damageDefects temperature : SFT.Host.Canonical.Value} {material_1 : SFT.Materials.MaterialCarrier.Record C} {load_1 deformation_1 : SFT.Mathematics.FoldScalar.Scalar} {damageDefects_1 temperature_1 : SFT.Host.Canonical.Value} :
    State.mk material load deformation damageDefects temperature = State.mk material_1 load_1 deformation_1 damageDefects_1 temperature_1 ↔ material = material_1 ∧ load = load_1 ∧ deformation = deformation_1 ∧ damageDefects = damageDefects_1 ∧ temperature = temperature_1 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


set_option genInjectivity false in
structure Segment (C Clock : Type) where
 first : Event (State C)
 last : Event (State C)
 path : Path first last
 clock : Recurrence Clock
 boundary : SFT.Host.Canonical.Value

theorem Segment.mk.inj {C Clock : Type} {first last : SFT.Physics.MechanicalEvents.Event (State C)} {path : SFT.Physics.MechanicalEvents.Path first last} {clock : SFT.Physics.MechanicalDuration.Recurrence Clock} {boundary : SFT.Host.Canonical.Value} {first_1 last_1 : SFT.Physics.MechanicalEvents.Event (State C)} {path_1 : SFT.Physics.MechanicalEvents.Path first_1 last_1} {clock_1 : SFT.Physics.MechanicalDuration.Recurrence Clock} {boundary_1 : SFT.Host.Canonical.Value} (h : Segment.mk first last path clock boundary = Segment.mk first_1 last_1 path_1 clock_1 boundary_1) :
    first = first_1 ∧ last = last_1 ∧ path ≍ path_1 ∧ clock = clock_1 ∧ boundary = boundary_1 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, rfl, rfl⟩

theorem Segment.mk.inj_iff {C Clock : Type} {first last : SFT.Physics.MechanicalEvents.Event (State C)} {path : SFT.Physics.MechanicalEvents.Path first last} {clock : SFT.Physics.MechanicalDuration.Recurrence Clock} {boundary : SFT.Host.Canonical.Value} {first_1 last_1 : SFT.Physics.MechanicalEvents.Event (State C)} {path_1 : SFT.Physics.MechanicalEvents.Path first_1 last_1} {clock_1 : SFT.Physics.MechanicalDuration.Recurrence Clock} {boundary_1 : SFT.Host.Canonical.Value} :
    Segment.mk first last path clock boundary = Segment.mk first_1 last_1 path_1 clock_1 boundary_1 ↔ first = first_1 ∧ last = last_1 ∧ path ≍ path_1 ∧ clock = clock_1 ∧ boundary = boundary_1 := by
  constructor
  · exact Segment.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


set_option genInjectivity false in
structure Cycle (C Clock : Type) extends Segment C Clock where
 nonempty : 0 < count path
 returnsLoad : last.carrier.load = first.carrier.load

theorem Cycle.mk.inj {C Clock : Type} {toSegment : Segment C Clock} {nonempty : 0 < SFT.Physics.MechanicalEvents.count (Segment.path toSegment)} {returnsLoad : State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.last toSegment)) = State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.first toSegment))} {toSegment_1 : Segment C Clock} {nonempty_1 : 0 < SFT.Physics.MechanicalEvents.count (Segment.path toSegment_1)} {returnsLoad_1 : State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.last toSegment_1)) = State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.first toSegment_1))} (h : Cycle.mk toSegment nonempty returnsLoad = Cycle.mk toSegment_1 nonempty_1 returnsLoad_1) :
    toSegment = toSegment_1 := by
  cases h
  exact rfl

theorem Cycle.mk.inj_iff {C Clock : Type} {toSegment : Segment C Clock} {nonempty : 0 < SFT.Physics.MechanicalEvents.count (Segment.path toSegment)} {returnsLoad : State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.last toSegment)) = State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.first toSegment))} {toSegment_1 : Segment C Clock} {nonempty_1 : 0 < SFT.Physics.MechanicalEvents.count (Segment.path toSegment_1)} {returnsLoad_1 : State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.last toSegment_1)) = State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.first toSegment_1))} :
    Cycle.mk toSegment nonempty returnsLoad = Cycle.mk toSegment_1 nonempty_1 returnsLoad_1 ↔ toSegment = toSegment_1 := by
  constructor
  · exact Cycle.mk.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
structure Sustained (C Clock : Type) extends Segment C Clock where
 heldLoad : ∀ e, e ∈ events path → e.carrier.load = first.carrier.load

theorem Sustained.mk.inj {C Clock : Type} {toSegment : Segment C Clock} {heldLoad : ∀ (e : SFT.Physics.MechanicalEvents.Event (State C)), e ∈ SFT.Physics.MechanicalEvents.events (Segment.path toSegment) → State.load (SFT.Physics.QuantityCarrier.Observation.carrier e) = State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.first toSegment))} {toSegment_1 : Segment C Clock} {heldLoad_1 : ∀ (e : SFT.Physics.MechanicalEvents.Event (State C)), e ∈ SFT.Physics.MechanicalEvents.events (Segment.path toSegment_1) → State.load (SFT.Physics.QuantityCarrier.Observation.carrier e) = State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.first toSegment_1))} (h : Sustained.mk toSegment heldLoad = Sustained.mk toSegment_1 heldLoad_1) :
    toSegment = toSegment_1 := by
  cases h
  exact rfl

theorem Sustained.mk.inj_iff {C Clock : Type} {toSegment : Segment C Clock} {heldLoad : ∀ (e : SFT.Physics.MechanicalEvents.Event (State C)), e ∈ SFT.Physics.MechanicalEvents.events (Segment.path toSegment) → State.load (SFT.Physics.QuantityCarrier.Observation.carrier e) = State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.first toSegment))} {toSegment_1 : Segment C Clock} {heldLoad_1 : ∀ (e : SFT.Physics.MechanicalEvents.Event (State C)), e ∈ SFT.Physics.MechanicalEvents.events (Segment.path toSegment_1) → State.load (SFT.Physics.QuantityCarrier.Observation.carrier e) = State.load (SFT.Physics.QuantityCarrier.Observation.carrier (Segment.first toSegment_1))} :
    Sustained.mk toSegment heldLoad = Sustained.mk toSegment_1 heldLoad_1 ↔ toSegment = toSegment_1 := by
  constructor
  · exact Sustained.mk.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
inductive Process (C Clock : Type) where
 | cyclic : Cycle C Clock → Process C Clock
 | sustained : Sustained C Clock → Process C Clock

theorem Process.cyclic.inj {C Clock : Type} {a a_1 : Cycle C Clock} (h : Process.cyclic a = Process.cyclic a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Process.cyclic.inj_iff {C Clock : Type} {a a_1 : Cycle C Clock} :
    Process.cyclic a = Process.cyclic a_1 ↔ a = a_1 := by
  constructor
  · exact Process.cyclic.inj
  · rintro h0
    cases h0
    rfl

theorem Process.sustained.inj {C Clock : Type} {a a_1 : Sustained C Clock} (h : Process.sustained a = Process.sustained a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Process.sustained.inj_iff {C Clock : Type} {a a_1 : Sustained C Clock} :
    Process.sustained a = Process.sustained a_1 ↔ a = a_1 := by
  constructor
  · exact Process.sustained.inj
  · rintro h0
    cases h0
    rfl


def segment {C Clock : Type} : Process C Clock → Segment C Clock
 | .cyclic c => c.toSegment
 | .sustained s => s.toSegment

def rowChange {C : Type} (r : Row (State C)) : Scalar :=
 subtract r.after.carrier.deformation r.before.carrier.deformation

def transitionTable {C Clock : Type} (s : Segment C Clock) :=
 (changes s.path).map fun r => (r,rowChange r)

theorem completeTransitions {C Clock : Type} (s : Segment C Clock) :
 (transitionTable s).map Prod.fst = changes s.path := by
 unfold transitionTable
 generalize changes s.path = rows
 induction rows with
 | nil => rfl
 | cons head rest ih => exact congrArg (List.cons head) ih

theorem actualDeformationChange {C : Type} (r : Row (State C)) :
 rowChange r = subtract r.after.carrier.deformation r.before.carrier.deformation := rfl

def duration {C Clock : Type} (s : Segment C Clock) := elapsed s.path s.clock

theorem exactTimeProvenance {C Clock : Type} (s : Segment C Clock)
 (h : 0 < count s.path) :
 count s.path * (positiveRatio s.path s.clock h).denominator =
 (positiveRatio s.path s.clock h).numerator * count s.clock.path :=
 exactRecurrenceRatio s.path s.clock h

theorem cycleReturnsLoad {C Clock : Type} (c : Cycle C Clock) :
 c.last.carrier.load = c.first.carrier.load := c.returnsLoad

theorem sustainedAtEveryEvent {C Clock : Type} (s : Sustained C Clock)
 (e : Event (State C)) (present : e ∈ events s.path) :
 e.carrier.load = s.first.carrier.load := s.heldLoad e present

theorem distinctProcesses {C Clock : Type} (c : Cycle C Clock) (s : Sustained C Clock) :
 Process.cyclic c ≠ Process.sustained s := by intro h; cases h

def record {C Clock : Type} (p : Process C Clock) :=
 (p,events (segment p).path,transitionTable (segment p),duration (segment p))

theorem fullSourceRecord {C Clock : Type} (p : Process C Clock) :
 (record p).1 = p := rfl

theorem allDamageTemperatureRecords {C Clock : Type} (p : Process C Clock) :
 (record p).2.1.map (fun e => (e.carrier.damageDefects,e.carrier.temperature,e.record)) =
 (events (segment p).path).map (fun e => (e.carrier.damageDefects,e.carrier.temperature,e.record)) := rfl

theorem fullEventCount {C Clock : Type} (p : Process C Clock) :
 (record p).2.1.length = count (segment p).path + 1 :=
 completeEventCount (segment p).path

theorem allActionsRetained {C Clock : Type} (p : Process C Clock) :
 (changes (segment p).path).map (fun r => (r.sourceIdentity,r.actionRecord)) =
 sourceRecords (segment p).path := allSourceRecordsRetained (segment p).path

def cycleRecords {C Clock : Type} (cs : List (Cycle C Clock)) :=
 cs.map (fun c => record (Process.cyclic c))

def recurrenceCount {C Clock : Type} (cs : List (Cycle C Clock)) := cs.length

theorem countedDamageHistory {C Clock : Type} (cs : List (Cycle C Clock)) :
 (cycleRecords cs).length = recurrenceCount cs := by
 induction cs with
 | nil => rfl
 | cons c cs ih => exact congrArg Nat.succ ih

theorem recurrenceSuccessor {C Clock : Type} (cs : List (Cycle C Clock)) (c : Cycle C Clock) :
 recurrenceCount (cs ++ [c]) = recurrenceCount cs + 1 :=
 SFT.Physics.ReferenceRealization.lengthAppendOne cs c

def records {C Clock : Type} (ps : List (Process C Clock)) := ps.map record

theorem base {C Clock : Type} (p : Process C Clock) : records [p] = [record p] := rfl

theorem successor {C Clock : Type} (ps : List (Process C Clock)) (p : Process C Clock) :
 records (ps ++ [p]) = records ps ++ [record p] := by
 induction ps with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih

end SFT.Materials.MaterialLoadHistory
