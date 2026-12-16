import SFT.Physics.FieldMagnetic
namespace SFT.Physics.FieldInduction
open MechanicalEvents SFT.Mathematics.FoldScalar

-- The linked support change and the observed cyclic work are retained together;
-- no differential field equation or fitted proportionality is introduced.
set_option genInjectivity false in
structure LinkedChange (Support State ClockState : Type) where
  before : FieldMagnetic.Response Support State ClockState
  after : FieldMagnetic.Response Support State ClockState
  sourceIdentity : String
  changeRecord : SFT.Host.Canonical.Value

theorem LinkedChange.mk.inj {Support State ClockState : Type} {before after : SFT.Physics.FieldMagnetic.Response Support State ClockState} {sourceIdentity : String} {changeRecord : SFT.Host.Canonical.Value} {before_1 after_1 : SFT.Physics.FieldMagnetic.Response Support State ClockState} {sourceIdentity_1 : String} {changeRecord_1 : SFT.Host.Canonical.Value} (h : LinkedChange.mk before after sourceIdentity changeRecord = LinkedChange.mk before_1 after_1 sourceIdentity_1 changeRecord_1) :
    before = before_1 ∧ after = after_1 ∧ sourceIdentity = sourceIdentity_1 ∧ changeRecord = changeRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem LinkedChange.mk.inj_iff {Support State ClockState : Type} {before after : SFT.Physics.FieldMagnetic.Response Support State ClockState} {sourceIdentity : String} {changeRecord : SFT.Host.Canonical.Value} {before_1 after_1 : SFT.Physics.FieldMagnetic.Response Support State ClockState} {sourceIdentity_1 : String} {changeRecord_1 : SFT.Host.Canonical.Value} :
    LinkedChange.mk before after sourceIdentity changeRecord = LinkedChange.mk before_1 after_1 sourceIdentity_1 changeRecord_1 ↔ before = before_1 ∧ after = after_1 ∧ sourceIdentity = sourceIdentity_1 ∧ changeRecord = changeRecord_1 := by
  constructor
  · exact LinkedChange.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure BoundaryWork (Part Support State ClockState Clock : Type) where
  linked : LinkedChange Support State ClockState
  boundary : MechanicalAngularMotion.Cycle State
  workAt : (row : Row State) → MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock

theorem BoundaryWork.mk.inj {Part Support State ClockState Clock : Type} {linked : LinkedChange Support State ClockState} {boundary : SFT.Physics.MechanicalAngularMotion.Cycle State} {workAt : SFT.Physics.MechanicalEvents.Row State → SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} {linked_1 : LinkedChange Support State ClockState} {boundary_1 : SFT.Physics.MechanicalAngularMotion.Cycle State} {workAt_1 : SFT.Physics.MechanicalEvents.Row State → SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} (h : BoundaryWork.mk linked boundary workAt = BoundaryWork.mk linked_1 boundary_1 workAt_1) :
    linked = linked_1 ∧ boundary = boundary_1 ∧ workAt = workAt_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem BoundaryWork.mk.inj_iff {Part Support State ClockState Clock : Type} {linked : LinkedChange Support State ClockState} {boundary : SFT.Physics.MechanicalAngularMotion.Cycle State} {workAt : SFT.Physics.MechanicalEvents.Row State → SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} {linked_1 : LinkedChange Support State ClockState} {boundary_1 : SFT.Physics.MechanicalAngularMotion.Cycle State} {workAt_1 : SFT.Physics.MechanicalEvents.Row State → SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} :
    BoundaryWork.mk linked boundary workAt = BoundaryWork.mk linked_1 boundary_1 workAt_1 ↔ linked = linked_1 ∧ boundary = boundary_1 ∧ workAt = workAt_1 := by
  constructor
  · exact BoundaryWork.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


variable {Part Support State ClockState Clock : Type}

def cyclicTransfers (b : BoundaryWork Part Support State ClockState Clock) :=
  (changes b.boundary.recurrence.path).map (fun step => (b.linked,step,b.boundary.held,b.workAt step))

def boundaryTrace (b : BoundaryWork Part Support State ClockState Clock) :=
  (cyclicTransfers b).map (fun entry => entry.2.1)

theorem completeBoundary (b : BoundaryWork Part Support State ClockState Clock) :
    boundaryTrace b = changes b.boundary.recurrence.path := by
  have all (rows : List (Row State)) :
      (rows.map (fun step => (b.linked,step,b.boundary.held,b.workAt step))).map (fun e => e.2.1) = rows := by
    induction rows with
    | nil => rfl
    | cons x xs ih => exact congrArg (List.cons x) ih
  exact all _

theorem boundaryReturns (b : BoundaryWork Part Support State ClockState Clock) :
    b.boundary.recurrence.first.carrier = b.boundary.recurrence.last.carrier :=
  b.boundary.recurrence.returnsToCarrier.symm

theorem everyChangeRetained (b : BoundaryWork Part Support State ClockState Clock) (step : Row State)
    (h : step ∈ changes b.boundary.recurrence.path) : step ∈ boundaryTrace b := by
  rw [completeBoundary]; exact h

theorem noAdditionalPath (b : BoundaryWork Part Support State ClockState Clock) (step : Row State)
    (h : step ∈ boundaryTrace b) : step ∈ changes b.boundary.recurrence.path := by
  rw [completeBoundary] at h; exact h

theorem sourceChangeRetained (b : BoundaryWork Part Support State ClockState Clock) :
    (cyclicTransfers b).map (fun entry => entry.1) =
      (changes b.boundary.recurrence.path).map (fun _ => b.linked) := by
  have all (rows : List (Row State)) :
      (rows.map (fun step => (b.linked,step,b.boundary.held,b.workAt step))).map (fun e => e.1) =
      rows.map (fun _ => b.linked) := by
    induction rows with
    | nil => rfl
    | cons x xs ih => exact congrArg (List.cons b.linked) ih
  exact all _

theorem completeSourceProvenance (b : BoundaryWork Part Support State ClockState Clock) :
    (boundaryTrace b).map (fun step => (step.sourceIdentity,step.actionRecord)) =
      sourceRecords b.boundary.recurrence.path := by
  rw [completeBoundary]; exact allSourceRecordsRetained _

theorem changedLinkedSupportDistinguished (a b : BoundaryWork Part Support State ClockState Clock)
    (h : a.linked ≠ b.linked) : a ≠ b := fun eq => h (congrArg BoundaryWork.linked eq)

theorem changedBoundaryDistinguished (a b : BoundaryWork Part Support State ClockState Clock)
    (h : a.boundary ≠ b.boundary) : a ≠ b := fun eq => h (congrArg BoundaryWork.boundary eq)

def electricResponse (b : BoundaryWork Part Support State ClockState Clock) (step : Row State) :
    FieldElectricPotential.ElectricInteraction Part Support State ClockState Clock :=
  ⟨b.linked.after.transport.charge,b.workAt step⟩

theorem noAdditionalElectricSource (b : BoundaryWork Part Support State ClockState Clock) (step : Row State) :
    (electricResponse b step).charge = b.linked.after.transport.charge := rfl

theorem inducedPotentialUsesCompleteWork (b : BoundaryWork Part Support State ClockState Clock) (step : Row State) :
    FieldElectricPotential.potentialDifference (electricResponse b step) =
      FieldElectricPotential.normalizeCharge (MechanicalWorkEnergy.energyChange (b.workAt step))
        b.linked.after.transport.charge := rfl

theorem inducedWorkRetained (b : BoundaryWork Part Support State ClockState Clock) (step : Row State) :
    (electricResponse b step).work = b.workAt step := rfl

end SFT.Physics.FieldInduction
