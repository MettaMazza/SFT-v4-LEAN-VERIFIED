import SFT.Materials.BoundPolarization
import SFT.Physics.CollectivePhaseOrder
import SFT.Mathematics.DynamicsStability
namespace SFT.Materials.Ferroelectric
open SFT.Physics SFT.Mathematics SFT.Foundation.Count.TraceDerivation

-- Original FUNC-FERROELECTRIC: complete polar recurrence classes and the
-- registered finite perturbation witnesses; no fitted hysteresis magnitude.
set_option genInjectivity false in
structure PolarClass where
 region : CollectivePhaseOrder.OrderedRegion
 held : MechanicalLocation.Held
 polarization : String → BoundPolarization.OrientationRow
 oriented : ∀ cell, cell ∈ region.macrostate.members → (polarization cell).displacement.held = held
 recurrence : MechanicalDuration.Recurrence (List (String × BoundPolarization.OrientationRow))
 recurrenceStarts : recurrence.first.carrier = region.macrostate.members.map (fun cell => (cell,polarization cell))
 transitions : DynamicsTraces.Transitions
 perturbations : List String
 returnPaths : ∀ start, start ∈ perturbations → DynamicsStability.Reaches transitions start region.macrostate.label

theorem PolarClass.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : PolarClass.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = PolarClass.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ x7 = y7 ∧ HEq x8 y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, rfl, HEq.rfl, rfl, rfl, HEq.rfl⟩

theorem PolarClass.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : PolarClass.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = PolarClass.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ x7 = y7 ∧ HEq x8 y8 := by
  constructor
  · exact PolarClass.mk.inj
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


def polarizationRows (c : PolarClass) := c.region.macrostate.members.map (fun cell => (cell,c.polarization cell))

def stable (c : PolarClass) := DynamicsStability.stableUnderRegisteredPerturbations c.transitions c.region.macrostate.label c.perturbations

theorem stabilityComputed (c : PolarClass) : stable c = true :=
 (DynamicsStability.stabilityMeaning _ _ _).mpr c.returnPaths

theorem completeRecurrenceReturns (c : PolarClass) : c.recurrence.last.carrier = polarizationRows c :=
 c.recurrence.returnsToCarrier.trans c.recurrenceStarts

theorem everyOrientationHeld (c : PolarClass) (cell : String) (member : cell ∈ c.region.macrostate.members) :
 (c.polarization cell).displacement.held = c.held := c.oriented cell member

theorem completePolarizationSupport (c : PolarClass) :
 (polarizationRows c).map Prod.fst = c.region.macrostate.members := by
 unfold polarizationRows
 generalize c.region.macrostate.members = cells
 induction cells with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons h) ih

theorem connectedPolarRegion (c : PolarClass) (a b : String)
 (ha : a ∈ c.region.macrostate.members) (hb : b ∈ c.region.macrostate.members) :
 GraphOperations.PathWitness (CollectivePhaseOrder.inducedGraph c.region.cells c.region.macrostate.members) a b :=
 CollectivePhaseOrder.exactConnectedSupport _ _ _ ha hb

set_option genInjectivity false in
structure Switching (P S T CS C : Type) where
 first : MechanicalEvents.Event PolarClass
 last : MechanicalEvents.Event PolarClass
 path : MechanicalEvents.Path first last
 opposed : last.carrier.held = MechanicalLocation.opposite first.carrier.held
 fields : List (FieldElectricPotential.ElectricInteraction P S T CS C)
 fieldDriven : ∀ step, step ∈ MechanicalEvents.changes path →
  ∃ field ∈ fields, ∃ action ∈ MechanicalEvents.changes field.work.force.interval,
   action.sourceIdentity = step.sourceIdentity ∧ action.actionRecord = step.actionRecord
 hysteresisConditions : SFT.Host.Canonical.Value
 provenance : SFT.Host.Canonical.Value

theorem Switching.mk.inj {P S T CS C : Type} {first last : SFT.Physics.MechanicalEvents.Event PolarClass} {path : SFT.Physics.MechanicalEvents.Path first last} {opposed : PolarClass.held (SFT.Physics.QuantityCarrier.Observation.carrier last) = SFT.Physics.MechanicalLocation.opposite (PolarClass.held (SFT.Physics.QuantityCarrier.Observation.carrier first))} {fields : List (SFT.Physics.FieldElectricPotential.ElectricInteraction P S T CS C)} {fieldDriven : ∀ (step : SFT.Physics.MechanicalEvents.Row PolarClass), step ∈ SFT.Physics.MechanicalEvents.changes path → ∃ field, field ∈ fields ∧ ∃ action, action ∈ SFT.Physics.MechanicalEvents.changes (SFT.Physics.MechanicalForce.Force.interval (SFT.Physics.MechanicalWorkEnergy.Work.force (SFT.Physics.FieldElectricPotential.ElectricInteraction.work field))) ∧ SFT.Physics.MechanicalEvents.Row.sourceIdentity action = SFT.Physics.MechanicalEvents.Row.sourceIdentity step ∧ SFT.Physics.MechanicalEvents.Row.actionRecord action = SFT.Physics.MechanicalEvents.Row.actionRecord step} {hysteresisConditions provenance : SFT.Host.Canonical.Value} {first_1 last_1 : SFT.Physics.MechanicalEvents.Event PolarClass} {path_1 : SFT.Physics.MechanicalEvents.Path first_1 last_1} {opposed_1 : PolarClass.held (SFT.Physics.QuantityCarrier.Observation.carrier last_1) = SFT.Physics.MechanicalLocation.opposite (PolarClass.held (SFT.Physics.QuantityCarrier.Observation.carrier first_1))} {fields_1 : List (SFT.Physics.FieldElectricPotential.ElectricInteraction P S T CS C)} {fieldDriven_1 : ∀ (step : SFT.Physics.MechanicalEvents.Row PolarClass), step ∈ SFT.Physics.MechanicalEvents.changes path_1 → ∃ field, field ∈ fields_1 ∧ ∃ action, action ∈ SFT.Physics.MechanicalEvents.changes (SFT.Physics.MechanicalForce.Force.interval (SFT.Physics.MechanicalWorkEnergy.Work.force (SFT.Physics.FieldElectricPotential.ElectricInteraction.work field))) ∧ SFT.Physics.MechanicalEvents.Row.sourceIdentity action = SFT.Physics.MechanicalEvents.Row.sourceIdentity step ∧ SFT.Physics.MechanicalEvents.Row.actionRecord action = SFT.Physics.MechanicalEvents.Row.actionRecord step} {hysteresisConditions_1 provenance_1 : SFT.Host.Canonical.Value} (h : Switching.mk first last path opposed fields fieldDriven hysteresisConditions provenance = Switching.mk first_1 last_1 path_1 opposed_1 fields_1 fieldDriven_1 hysteresisConditions_1 provenance_1) :
    first = first_1 ∧ last = last_1 ∧ path ≍ path_1 ∧ fields = fields_1 ∧ hysteresisConditions = hysteresisConditions_1 ∧ provenance = provenance_1 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, rfl, rfl, rfl⟩

theorem Switching.mk.inj_iff {P S T CS C : Type} {first last : SFT.Physics.MechanicalEvents.Event PolarClass} {path : SFT.Physics.MechanicalEvents.Path first last} {opposed : PolarClass.held (SFT.Physics.QuantityCarrier.Observation.carrier last) = SFT.Physics.MechanicalLocation.opposite (PolarClass.held (SFT.Physics.QuantityCarrier.Observation.carrier first))} {fields : List (SFT.Physics.FieldElectricPotential.ElectricInteraction P S T CS C)} {fieldDriven : ∀ (step : SFT.Physics.MechanicalEvents.Row PolarClass), step ∈ SFT.Physics.MechanicalEvents.changes path → ∃ field, field ∈ fields ∧ ∃ action, action ∈ SFT.Physics.MechanicalEvents.changes (SFT.Physics.MechanicalForce.Force.interval (SFT.Physics.MechanicalWorkEnergy.Work.force (SFT.Physics.FieldElectricPotential.ElectricInteraction.work field))) ∧ SFT.Physics.MechanicalEvents.Row.sourceIdentity action = SFT.Physics.MechanicalEvents.Row.sourceIdentity step ∧ SFT.Physics.MechanicalEvents.Row.actionRecord action = SFT.Physics.MechanicalEvents.Row.actionRecord step} {hysteresisConditions provenance : SFT.Host.Canonical.Value} {first_1 last_1 : SFT.Physics.MechanicalEvents.Event PolarClass} {path_1 : SFT.Physics.MechanicalEvents.Path first_1 last_1} {opposed_1 : PolarClass.held (SFT.Physics.QuantityCarrier.Observation.carrier last_1) = SFT.Physics.MechanicalLocation.opposite (PolarClass.held (SFT.Physics.QuantityCarrier.Observation.carrier first_1))} {fields_1 : List (SFT.Physics.FieldElectricPotential.ElectricInteraction P S T CS C)} {fieldDriven_1 : ∀ (step : SFT.Physics.MechanicalEvents.Row PolarClass), step ∈ SFT.Physics.MechanicalEvents.changes path_1 → ∃ field, field ∈ fields_1 ∧ ∃ action, action ∈ SFT.Physics.MechanicalEvents.changes (SFT.Physics.MechanicalForce.Force.interval (SFT.Physics.MechanicalWorkEnergy.Work.force (SFT.Physics.FieldElectricPotential.ElectricInteraction.work field))) ∧ SFT.Physics.MechanicalEvents.Row.sourceIdentity action = SFT.Physics.MechanicalEvents.Row.sourceIdentity step ∧ SFT.Physics.MechanicalEvents.Row.actionRecord action = SFT.Physics.MechanicalEvents.Row.actionRecord step} {hysteresisConditions_1 provenance_1 : SFT.Host.Canonical.Value} :
    Switching.mk first last path opposed fields fieldDriven hysteresisConditions provenance = Switching.mk first_1 last_1 path_1 opposed_1 fields_1 fieldDriven_1 hysteresisConditions_1 provenance_1 ↔ first = first_1 ∧ last = last_1 ∧ path ≍ path_1 ∧ fields = fields_1 ∧ hysteresisConditions = hysteresisConditions_1 ∧ provenance = provenance_1 := by
  constructor
  · exact Switching.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


variable {P S T CS C : Type}

theorem opposedClassesDistinct (s : Switching P S T CS C) : s.first.carrier.held ≠ s.last.carrier.held := by
 rw [s.opposed]
 cases s.first.carrier.held <;> intro h <;> cases h

theorem bothClassesStable (s : Switching P S T CS C) : stable s.first.carrier = true ∧ stable s.last.carrier = true :=
 ⟨stabilityComputed _,stabilityComputed _⟩

theorem bothClassesRecur (s : Switching P S T CS C) :
 s.first.carrier.recurrence.last.carrier = polarizationRows s.first.carrier ∧
 s.last.carrier.recurrence.last.carrier = polarizationRows s.last.carrier :=
 ⟨completeRecurrenceReturns _,completeRecurrenceReturns _⟩

theorem switchingHasTransition (s : Switching P S T CS C) : 0 < MechanicalEvents.count s.path := by
 have positive : ∀ {a b : MechanicalEvents.Event PolarClass} (path : MechanicalEvents.Path a b),
   a.carrier.held ≠ b.carrier.held → 0 < MechanicalEvents.count path := by
  intro a b path
  cases path with
  | one => intro distinct; exact False.elim (distinct rfl)
  | append prior step =>
   intro _
   rw [MechanicalEvents.successorAddsOne]
   exact Nat.zero_lt_succ _
 exact positive s.path (opposedClassesDistinct s)

theorem completeSwitchingEvents (s : Switching P S T CS C) :
 (MechanicalEvents.events s.path).length = MechanicalEvents.count s.path + 1 := MechanicalEvents.completeEventCount _

theorem allSwitchingSources (s : Switching P S T CS C) :
 (MechanicalEvents.changes s.path).map (fun r => (r.sourceIdentity,r.actionRecord)) = MechanicalEvents.sourceRecords s.path :=
 MechanicalEvents.allSourceRecordsRetained _

theorem everyStepHasActualField (s : Switching P S T CS C)
 (step : MechanicalEvents.Row PolarClass) (member : step ∈ MechanicalEvents.changes s.path) :
 ∃ field ∈ s.fields, ∃ action ∈ MechanicalEvents.changes field.work.force.interval,
 action.sourceIdentity = step.sourceIdentity ∧ action.actionRecord = step.actionRecord := s.fieldDriven step member

def fieldValues (s : Switching P S T CS C) := s.fields.map FieldElectricPotential.field

theorem completeFieldCount (s : Switching P S T CS C) : (fieldValues s).length = s.fields.length :=
 SFT.Foundation.CommonRefinement.mapLength _ _

theorem eachFieldExact (field : FieldElectricPotential.ElectricInteraction P S T CS C) :
 FieldElectricPotential.field field = FieldElectricPotential.normalizeCharge (MechanicalForce.value field.work.force) field.charge := rfl

def record (s : Switching P S T CS C) :=
 (s,polarizationRows s.first.carrier,polarizationRows s.last.carrier,
 MechanicalEvents.events s.path,MechanicalEvents.changes s.path,fieldValues s)

theorem completeInputRetained (s : Switching P S T CS C) : (record s).1 = s := rfl

def records (ss : List (Switching P S T CS C)) := ss.map record

theorem base (s : Switching P S T CS C) : records [s] = [record s] := rfl

theorem successor (ss : List (Switching P S T CS C)) (s : Switching P S T CS C) :
 records (ss++[s]) = records ss++[record s] := by
 induction ss with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih
end SFT.Materials.Ferroelectric
