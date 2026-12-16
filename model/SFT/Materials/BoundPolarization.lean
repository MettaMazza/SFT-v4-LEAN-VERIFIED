import SFT.Materials.DiffusionHistory
import SFT.Physics.FieldElectricPotential
namespace SFT.Materials.BoundPolarization
open SFT.Physics SFT.Foundation.Count.TraceDerivation SFT.Foundation.CommonRefinement

set_option genInjectivity false in
structure Label where
 identity : String
 charge : FieldElectricDistinction.Charge
 boundSites : List String
 provenance : SFT.Host.Canonical.Value

theorem Label.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Label.mk x0 x1 x2 x3 = Label.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Label.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Label.mk x0 x1 x2 x3 = Label.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Label.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def bound (s : DiffusionHistory.State Label) : Prop := ∀ row, row ∈ s → row.1 ∈ row.2.boundSites

theorem moveRemainsBound {l : Lattice.Record} (m : DiffusionHistory.Move l Label)
 (prior : bound (DiffusionHistory.before m)) (destination : m.destination ∈ m.label.boundSites) :
 bound (DiffusionHistory.after m) := by
 intro row held
 cases memAppendCases row m.beforeRows ((m.destination,m.label)::m.afterRows) held with
 | inl h => exact prior row (memAppendLeft _ _ _ h)
 | inr h => cases h with
   | head => exact destination
   | tail _ h => exact prior row (memAppendRight _ _ _ (.tail _ h))

inductive BoundRun (l : Lattice.Record) : DiffusionHistory.State Label → DiffusionHistory.State Label → List (DiffusionHistory.Move l Label) → Prop where
 | initial (state : DiffusionHistory.State Label) (held : bound state) : BoundRun l state state []
 | append {start finish : DiffusionHistory.State Label} {history : List (DiffusionHistory.Move l Label)}
   (prior : BoundRun l start finish history) (move : DiffusionHistory.Move l Label)
   (joined : finish = DiffusionHistory.before move) (destination : move.destination ∈ move.label.boundSites) :
   BoundRun l start (DiffusionHistory.after move) (history++[move])

theorem originalRun {l : Lattice.Record} {a b : DiffusionHistory.State Label} {h : List (DiffusionHistory.Move l Label)}
 (run : BoundRun l a b h) : DiffusionHistory.Run l a b h := by
 induction run with
 | initial held => exact .initial _
 | append prior move joined destination ih => exact .append ih move joined

theorem everyFiniteRunBound {l : Lattice.Record} {a b : DiffusionHistory.State Label} {h : List (DiffusionHistory.Move l Label)}
 (run : BoundRun l a b h) : bound b := by
 induction run with
 | initial held => exact held
 | append prior move joined destination ih => exact moveRemainsBound move (joined ▸ ih) destination

theorem everyChargeRetained {l : Lattice.Record} {a b : DiffusionHistory.State Label} {h : List (DiffusionHistory.Move l Label)}
 (run : BoundRun l a b h) : DiffusionHistory.content a = DiffusionHistory.content b :=
 DiffusionHistory.completeContentConserved (originalRun run)

set_option genInjectivity false in
structure OrientationRow where
 label : Label
 displacement : MechanicalLocation.Displacement String
 firstBound : displacement.first.support ∈ label.boundSites
 secondBound : displacement.second.support ∈ label.boundSites
 source : SFT.Host.Canonical.Value

theorem OrientationRow.mk.inj {label : Label} {displacement : SFT.Physics.MechanicalLocation.Displacement String} {firstBound : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first displacement) ∈ Label.boundSites label} {secondBound : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second displacement) ∈ Label.boundSites label} {source : SFT.Host.Canonical.Value} {label_1 : Label} {displacement_1 : SFT.Physics.MechanicalLocation.Displacement String} {firstBound_1 : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first displacement_1) ∈ Label.boundSites label_1} {secondBound_1 : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second displacement_1) ∈ Label.boundSites label_1} {source_1 : SFT.Host.Canonical.Value} (h : OrientationRow.mk label displacement firstBound secondBound source = OrientationRow.mk label_1 displacement_1 firstBound_1 secondBound_1 source_1) :
    label = label_1 ∧ displacement = displacement_1 ∧ source = source_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem OrientationRow.mk.inj_iff {label : Label} {displacement : SFT.Physics.MechanicalLocation.Displacement String} {firstBound : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first displacement) ∈ Label.boundSites label} {secondBound : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second displacement) ∈ Label.boundSites label} {source : SFT.Host.Canonical.Value} {label_1 : Label} {displacement_1 : SFT.Physics.MechanicalLocation.Displacement String} {firstBound_1 : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first displacement_1) ∈ Label.boundSites label_1} {secondBound_1 : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second displacement_1) ∈ Label.boundSites label_1} {source_1 : SFT.Host.Canonical.Value} :
    OrientationRow.mk label displacement firstBound secondBound source = OrientationRow.mk label_1 displacement_1 firstBound_1 secondBound_1 source_1 ↔ label = label_1 ∧ displacement = displacement_1 ∧ source = source_1 := by
  constructor
  · exact OrientationRow.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def reorient (o : OrientationRow) : OrientationRow :=
 ⟨o.label,MechanicalLocation.reverse o.displacement,o.firstBound,o.secondBound,o.source⟩

theorem reorientationRetainsCharge (o : OrientationRow) : (reorient o).label.charge = o.label.charge := rfl

theorem reorientationChangesHeld (o : OrientationRow) :
 (reorient o).displacement.held ≠ o.displacement.held := MechanicalLocation.reverseChangesHeld o.displacement

theorem reorientationRetainsPair (o : OrientationRow) :
 (reorient o).displacement.first = o.displacement.first ∧
 (reorient o).displacement.second = o.displacement.second := ⟨rfl,rfl⟩

set_option genInjectivity false in
structure Record (Part Support State ClockState Clock : Type) where
 lattice : Lattice.Record
 initial : DiffusionHistory.State Label
 loaded : DiffusionHistory.State Label
 relaxed : DiffusionHistory.State Label
 loadingRows : List (DiffusionHistory.Move lattice Label)
 relaxationRows : List (DiffusionHistory.Move lattice Label)
 loading : BoundRun lattice initial loaded loadingRows
 relaxation : BoundRun lattice loaded relaxed relaxationRows
 interaction : FieldElectricPotential.ElectricInteraction Part Support State ClockState Clock
 probeLabel : Label
 labelHeld : probeLabel ∈ DiffusionHistory.content initial
 fieldCharge : interaction.charge = probeLabel.charge
 frequencyConditions : SFT.Host.Canonical.Value
 orientationRecords : List OrientationRow
 orientationsHeld : ∀ o, o ∈ orientationRecords → o.label ∈ DiffusionHistory.content initial

theorem Record.mk.inj {Part Support State ClockState Clock : Type} {lattice : SFT.Materials.Lattice.Record} {initial loaded relaxed : SFT.Materials.DiffusionHistory.State Label} {loadingRows relaxationRows : List (SFT.Materials.DiffusionHistory.Move lattice Label)} {loading : BoundRun lattice initial loaded loadingRows} {relaxation : BoundRun lattice loaded relaxed relaxationRows} {interaction : SFT.Physics.FieldElectricPotential.ElectricInteraction Part Support State ClockState Clock} {probeLabel : Label} {labelHeld : probeLabel ∈ SFT.Materials.DiffusionHistory.content initial} {fieldCharge : SFT.Physics.FieldElectricPotential.ElectricInteraction.charge interaction = Label.charge probeLabel} {frequencyConditions : SFT.Host.Canonical.Value} {orientationRecords : List OrientationRow} {orientationsHeld : ∀ (o : OrientationRow), o ∈ orientationRecords → OrientationRow.label o ∈ SFT.Materials.DiffusionHistory.content initial} {lattice_1 : SFT.Materials.Lattice.Record} {initial_1 loaded_1 relaxed_1 : SFT.Materials.DiffusionHistory.State Label} {loadingRows_1 relaxationRows_1 : List (SFT.Materials.DiffusionHistory.Move lattice_1 Label)} {loading_1 : BoundRun lattice_1 initial_1 loaded_1 loadingRows_1} {relaxation_1 : BoundRun lattice_1 loaded_1 relaxed_1 relaxationRows_1} {interaction_1 : SFT.Physics.FieldElectricPotential.ElectricInteraction Part Support State ClockState Clock} {probeLabel_1 : Label} {labelHeld_1 : probeLabel_1 ∈ SFT.Materials.DiffusionHistory.content initial_1} {fieldCharge_1 : SFT.Physics.FieldElectricPotential.ElectricInteraction.charge interaction_1 = Label.charge probeLabel_1} {frequencyConditions_1 : SFT.Host.Canonical.Value} {orientationRecords_1 : List OrientationRow} {orientationsHeld_1 : ∀ (o : OrientationRow), o ∈ orientationRecords_1 → OrientationRow.label o ∈ SFT.Materials.DiffusionHistory.content initial_1} (h : Record.mk lattice initial loaded relaxed loadingRows relaxationRows loading relaxation interaction probeLabel labelHeld fieldCharge frequencyConditions orientationRecords orientationsHeld = Record.mk lattice_1 initial_1 loaded_1 relaxed_1 loadingRows_1 relaxationRows_1 loading_1 relaxation_1 interaction_1 probeLabel_1 labelHeld_1 fieldCharge_1 frequencyConditions_1 orientationRecords_1 orientationsHeld_1) :
    lattice = lattice_1 ∧ initial = initial_1 ∧ loaded = loaded_1 ∧ relaxed = relaxed_1 ∧ loadingRows ≍ loadingRows_1 ∧ relaxationRows ≍ relaxationRows_1 ∧ interaction = interaction_1 ∧ probeLabel = probeLabel_1 ∧ frequencyConditions = frequencyConditions_1 ∧ orientationRecords = orientationRecords_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, HEq.rfl, HEq.rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {Part Support State ClockState Clock : Type} {lattice : SFT.Materials.Lattice.Record} {initial loaded relaxed : SFT.Materials.DiffusionHistory.State Label} {loadingRows relaxationRows : List (SFT.Materials.DiffusionHistory.Move lattice Label)} {loading : BoundRun lattice initial loaded loadingRows} {relaxation : BoundRun lattice loaded relaxed relaxationRows} {interaction : SFT.Physics.FieldElectricPotential.ElectricInteraction Part Support State ClockState Clock} {probeLabel : Label} {labelHeld : probeLabel ∈ SFT.Materials.DiffusionHistory.content initial} {fieldCharge : SFT.Physics.FieldElectricPotential.ElectricInteraction.charge interaction = Label.charge probeLabel} {frequencyConditions : SFT.Host.Canonical.Value} {orientationRecords : List OrientationRow} {orientationsHeld : ∀ (o : OrientationRow), o ∈ orientationRecords → OrientationRow.label o ∈ SFT.Materials.DiffusionHistory.content initial} {lattice_1 : SFT.Materials.Lattice.Record} {initial_1 loaded_1 relaxed_1 : SFT.Materials.DiffusionHistory.State Label} {loadingRows_1 relaxationRows_1 : List (SFT.Materials.DiffusionHistory.Move lattice_1 Label)} {loading_1 : BoundRun lattice_1 initial_1 loaded_1 loadingRows_1} {relaxation_1 : BoundRun lattice_1 loaded_1 relaxed_1 relaxationRows_1} {interaction_1 : SFT.Physics.FieldElectricPotential.ElectricInteraction Part Support State ClockState Clock} {probeLabel_1 : Label} {labelHeld_1 : probeLabel_1 ∈ SFT.Materials.DiffusionHistory.content initial_1} {fieldCharge_1 : SFT.Physics.FieldElectricPotential.ElectricInteraction.charge interaction_1 = Label.charge probeLabel_1} {frequencyConditions_1 : SFT.Host.Canonical.Value} {orientationRecords_1 : List OrientationRow} {orientationsHeld_1 : ∀ (o : OrientationRow), o ∈ orientationRecords_1 → OrientationRow.label o ∈ SFT.Materials.DiffusionHistory.content initial_1} :
    Record.mk lattice initial loaded relaxed loadingRows relaxationRows loading relaxation interaction probeLabel labelHeld fieldCharge frequencyConditions orientationRecords orientationsHeld = Record.mk lattice_1 initial_1 loaded_1 relaxed_1 loadingRows_1 relaxationRows_1 loading_1 relaxation_1 interaction_1 probeLabel_1 labelHeld_1 fieldCharge_1 frequencyConditions_1 orientationRecords_1 orientationsHeld_1 ↔ lattice = lattice_1 ∧ initial = initial_1 ∧ loaded = loaded_1 ∧ relaxed = relaxed_1 ∧ loadingRows ≍ loadingRows_1 ∧ relaxationRows ≍ relaxationRows_1 ∧ interaction = interaction_1 ∧ probeLabel = probeLabel_1 ∧ frequencyConditions = frequencyConditions_1 ∧ orientationRecords = orientationRecords_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    rfl


variable {Part Support State ClockState Clock : Type}

def field (r : Record Part Support State ClockState Clock) := FieldElectricPotential.field r.interaction

theorem exactAppliedField (r : Record Part Support State ClockState Clock) :
 field r = FieldElectricPotential.normalizeCharge (MechanicalForce.value r.interaction.work.force) r.probeLabel.charge := by
 unfold field FieldElectricPotential.field
 rw [r.fieldCharge]

theorem loadingConserves (r : Record Part Support State ClockState Clock) :
 DiffusionHistory.content r.initial = DiffusionHistory.content r.loaded := everyChargeRetained r.loading

theorem relaxationConserves (r : Record Part Support State ClockState Clock) :
 DiffusionHistory.content r.initial = DiffusionHistory.content r.relaxed :=
 (loadingConserves r).trans (everyChargeRetained r.relaxation)

theorem bothStatesBound (r : Record Part Support State ClockState Clock) : bound r.loaded ∧ bound r.relaxed :=
 ⟨everyFiniteRunBound r.loading,everyFiniteRunBound r.relaxation⟩

def record (r : Record Part Support State ClockState Clock) :=
 (r,field r,DiffusionHistory.records r.loadingRows,DiffusionHistory.records r.relaxationRows)

theorem completeInputRetained (r : Record Part Support State ClockState Clock) : (record r).1 = r := rfl

theorem completeLoadingCount (r : Record Part Support State ClockState Clock) :
 (record r).2.2.1.length = r.loadingRows.length := DiffusionHistory.exactTransitionCount _

theorem completeRelaxationCount (r : Record Part Support State ClockState Clock) :
 (record r).2.2.2.length = r.relaxationRows.length := DiffusionHistory.exactTransitionCount _

def records (rs : List (Record Part Support State ClockState Clock)) := rs.map record

theorem base (r : Record Part Support State ClockState Clock) : records [r] = [record r] := rfl

theorem successor (rs : List (Record Part Support State ClockState Clock)) (r : Record Part Support State ClockState Clock) :
 records (rs++[r]) = records rs++[record r] := by
 induction rs with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih
end SFT.Materials.BoundPolarization
