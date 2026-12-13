import SFT.Materials.DiffusionHistory
import SFT.Mathematics.FoldScalar
namespace SFT.Materials.EnergyConduction
open SFT.Physics SFT.Mathematics.FoldScalar

set_option genInjectivity false in
structure EnergyLabel where
 identity : String
 value : Scalar
 source : SFT.Host.Canonical.Value

theorem EnergyLabel.mk.inj {x0 x1 x2 y0 y1 y2} (h : EnergyLabel.mk x0 x1 x2 = EnergyLabel.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem EnergyLabel.mk.inj_iff {x0 x1 x2 y0 y1 y2} : EnergyLabel.mk x0 x1 x2 = EnergyLabel.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact EnergyLabel.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


-- The existing adjacent-label transport is uniform in its retained carrier.
-- Here the retained labels are the original energy labels.
set_option genInjectivity false in
structure Record where
 transport : DiffusionHistory.Observation EnergyLabel
 scattering : List (ThermoKineticTransport.Collision String EnergyLabel)
 gradient : SFT.Host.Canonical.Value
 conditions : SFT.Host.Canonical.Value

theorem Record.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Record.mk x0 x1 x2 x3 = Record.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Record.mk x0 x1 x2 x3 = Record.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


variable (r : Record)

def ledger := DiffusionHistory.records (r.transport.first::r.transport.rest)

theorem energyLabelsConserved :
 DiffusionHistory.content r.transport.start = DiffusionHistory.content r.transport.finish :=
 DiffusionHistory.observationConserves r.transport

theorem energyValuesConserved :
 (DiffusionHistory.content r.transport.start).map EnergyLabel.value =
 (DiffusionHistory.content r.transport.finish).map EnergyLabel.value :=
 congrArg (List.map EnergyLabel.value) (energyLabelsConserved r)

theorem energySourcesConserved :
 (DiffusionHistory.content r.transport.start).map EnergyLabel.source =
 (DiffusionHistory.content r.transport.finish).map EnergyLabel.source :=
 congrArg (List.map EnergyLabel.source) (energyLabelsConserved r)

theorem connectedTransfer (m : DiffusionHistory.Move r.transport.lattice EnergyLabel) :
 (m.source,m.destination) ∈ r.transport.lattice.cells.graph.edges := m.adjacent

theorem retainedMaterialSupport :
 DiffusionHistory.supported r.transport.lattice r.transport.finish :=
 DiffusionHistory.observationSupported r.transport

theorem completeLedgerCount :
 (ledger r).length = (r.transport.first::r.transport.rest).length :=
 DiffusionHistory.exactTransitionCount _

theorem everyTransferHeld (m : DiffusionHistory.Move r.transport.lattice EnergyLabel)
 (held : m ∈ r.transport.first::r.transport.rest) :
 DiffusionHistory.transitionRecord m ∈ ledger r :=
 DiffusionHistory.everyTransitionRecorded _ m held

theorem exactTransferRecurrence :
 (r.transport.first::r.transport.rest).length * (DiffusionHistory.recurrence r.transport).denominator =
 (DiffusionHistory.recurrence r.transport).numerator * r.transport.clock.length :=
 DiffusionHistory.exactDeclaredRecurrence r.transport

theorem scatteringRetainsRecords (c : ThermoKineticTransport.Collision String EnergyLabel)
 (row : MechanicalConservation.Transfer String EnergyLabel) :
 row ∈ c.after ↔ row ∈ c.before := ThermoKineticTransport.collisionRetainsEveryRecord c row

theorem scatteringCount (c : ThermoKineticTransport.Collision String EnergyLabel) :
 c.after.length = c.before.length := ThermoKineticTransport.collisionCountConserved c

theorem scatteringLocal (c : ThermoKineticTransport.Collision String EnergyLabel)
 (row : MechanicalConservation.Transfer String EnergyLabel) (held : row ∈ c.after) :
 row.source = c.cell ∧ row.destination = c.cell := ThermoKineticTransport.collisionRemainsLocal c row held

def record := (r,ledger r,DiffusionHistory.recurrence r.transport)

theorem completeInputRetained : (record r).1 = r := rfl

def records (rs : List Record) := rs.map record

theorem base : records [r] = [record r] := rfl

theorem successor (rs : List Record) : records (rs ++ [r]) = records rs ++ [record r] := by
 induction rs with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih
end SFT.Materials.EnergyConduction
