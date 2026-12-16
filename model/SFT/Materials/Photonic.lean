import SFT.Physics.CollectiveBand
import SFT.Physics.FieldElectromagnetic
import SFT.Physics.WavePropagation
namespace SFT.Materials.Photonic
open SFT.Physics SFT.Mathematics.GraphOperations

-- Original FUNC-PHOTONIC: retain the complete electromagnetic cell carrier,
-- generated geometry/recurrence boundary and actual propagation records.
set_option genInjectivity false in
structure Record (P S T CS C WS WC : Type) where
 boundary : CollectiveBand.Boundary
 cells : String → FieldElectromagnetic.Carrier P S T CS C
 transport : WavePropagation.Transport WS WC String (FieldElectromagnetic.Carrier P S T CS C)
 sourceCell : String
 sourceHeld : sourceCell ∈ boundary.lattice.cells.graph.nodes
 sourceCarrier : transport.source.carrier = cells sourceCell
 adjacency : ∀ a b, transport.adjacent a b ↔ (a.carrier,b.carrier) ∈ boundary.lattice.cells.graph.edges
 arrivalWithinBoundary : ∀ a, a ∈ transport.arrivals →
   (MechanicalEvents.events (FieldLocality.trace a.propagation)).map (fun e => e.carrier) ∈ CollectiveBand.support boundary
 spectralConditions : SFT.Host.Canonical.Value
 provenance : SFT.Host.Canonical.Value

theorem Record.mk.inj {P S T CS C WS WC : Type} {boundary : SFT.Physics.CollectiveBand.Boundary} {cells : String → SFT.Physics.FieldElectromagnetic.Carrier P S T CS C} {transport : SFT.Physics.WavePropagation.Transport WS WC String (SFT.Physics.FieldElectromagnetic.Carrier P S T CS C)} {sourceCell : String} {sourceHeld : sourceCell ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Physics.CollectiveBand.Boundary.lattice boundary)))} {sourceCarrier : SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.WavePropagation.Transport.source transport) = cells sourceCell} {adjacency : ∀ (a b : SFT.Physics.MechanicalEvents.Event String), SFT.Physics.WavePropagation.Transport.adjacent transport a b ↔ (SFT.Physics.QuantityCarrier.Observation.carrier a, SFT.Physics.QuantityCarrier.Observation.carrier b) ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.edges (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Physics.CollectiveBand.Boundary.lattice boundary)))} {arrivalWithinBoundary : ∀ (a : SFT.Physics.FieldLocality.Arrival (SFT.Physics.WavePropagation.Transport.adjacent transport) (SFT.Physics.WavePropagation.Transport.start transport)), a ∈ SFT.Physics.WavePropagation.Transport.arrivals transport → List.map (fun e => SFT.Physics.QuantityCarrier.Observation.carrier e) (SFT.Physics.MechanicalEvents.events (SFT.Physics.FieldLocality.trace (SFT.Physics.FieldLocality.Arrival.propagation a))) ∈ SFT.Physics.CollectiveBand.support boundary} {spectralConditions provenance : SFT.Host.Canonical.Value} {boundary_1 : SFT.Physics.CollectiveBand.Boundary} {cells_1 : String → SFT.Physics.FieldElectromagnetic.Carrier P S T CS C} {transport_1 : SFT.Physics.WavePropagation.Transport WS WC String (SFT.Physics.FieldElectromagnetic.Carrier P S T CS C)} {sourceCell_1 : String} {sourceHeld_1 : sourceCell_1 ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Physics.CollectiveBand.Boundary.lattice boundary_1)))} {sourceCarrier_1 : SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.WavePropagation.Transport.source transport_1) = cells_1 sourceCell_1} {adjacency_1 : ∀ (a b : SFT.Physics.MechanicalEvents.Event String), SFT.Physics.WavePropagation.Transport.adjacent transport_1 a b ↔ (SFT.Physics.QuantityCarrier.Observation.carrier a, SFT.Physics.QuantityCarrier.Observation.carrier b) ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.edges (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Physics.CollectiveBand.Boundary.lattice boundary_1)))} {arrivalWithinBoundary_1 : ∀ (a : SFT.Physics.FieldLocality.Arrival (SFT.Physics.WavePropagation.Transport.adjacent transport_1) (SFT.Physics.WavePropagation.Transport.start transport_1)), a ∈ SFT.Physics.WavePropagation.Transport.arrivals transport_1 → List.map (fun e => SFT.Physics.QuantityCarrier.Observation.carrier e) (SFT.Physics.MechanicalEvents.events (SFT.Physics.FieldLocality.trace (SFT.Physics.FieldLocality.Arrival.propagation a))) ∈ SFT.Physics.CollectiveBand.support boundary_1} {spectralConditions_1 provenance_1 : SFT.Host.Canonical.Value} (h : Record.mk boundary cells transport sourceCell sourceHeld sourceCarrier adjacency arrivalWithinBoundary spectralConditions provenance = Record.mk boundary_1 cells_1 transport_1 sourceCell_1 sourceHeld_1 sourceCarrier_1 adjacency_1 arrivalWithinBoundary_1 spectralConditions_1 provenance_1) :
    boundary = boundary_1 ∧ cells = cells_1 ∧ transport = transport_1 ∧ sourceCell = sourceCell_1 ∧ spectralConditions = spectralConditions_1 ∧ provenance = provenance_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {P S T CS C WS WC : Type} {boundary : SFT.Physics.CollectiveBand.Boundary} {cells : String → SFT.Physics.FieldElectromagnetic.Carrier P S T CS C} {transport : SFT.Physics.WavePropagation.Transport WS WC String (SFT.Physics.FieldElectromagnetic.Carrier P S T CS C)} {sourceCell : String} {sourceHeld : sourceCell ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Physics.CollectiveBand.Boundary.lattice boundary)))} {sourceCarrier : SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.WavePropagation.Transport.source transport) = cells sourceCell} {adjacency : ∀ (a b : SFT.Physics.MechanicalEvents.Event String), SFT.Physics.WavePropagation.Transport.adjacent transport a b ↔ (SFT.Physics.QuantityCarrier.Observation.carrier a, SFT.Physics.QuantityCarrier.Observation.carrier b) ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.edges (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Physics.CollectiveBand.Boundary.lattice boundary)))} {arrivalWithinBoundary : ∀ (a : SFT.Physics.FieldLocality.Arrival (SFT.Physics.WavePropagation.Transport.adjacent transport) (SFT.Physics.WavePropagation.Transport.start transport)), a ∈ SFT.Physics.WavePropagation.Transport.arrivals transport → List.map (fun e => SFT.Physics.QuantityCarrier.Observation.carrier e) (SFT.Physics.MechanicalEvents.events (SFT.Physics.FieldLocality.trace (SFT.Physics.FieldLocality.Arrival.propagation a))) ∈ SFT.Physics.CollectiveBand.support boundary} {spectralConditions provenance : SFT.Host.Canonical.Value} {boundary_1 : SFT.Physics.CollectiveBand.Boundary} {cells_1 : String → SFT.Physics.FieldElectromagnetic.Carrier P S T CS C} {transport_1 : SFT.Physics.WavePropagation.Transport WS WC String (SFT.Physics.FieldElectromagnetic.Carrier P S T CS C)} {sourceCell_1 : String} {sourceHeld_1 : sourceCell_1 ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Physics.CollectiveBand.Boundary.lattice boundary_1)))} {sourceCarrier_1 : SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.WavePropagation.Transport.source transport_1) = cells_1 sourceCell_1} {adjacency_1 : ∀ (a b : SFT.Physics.MechanicalEvents.Event String), SFT.Physics.WavePropagation.Transport.adjacent transport_1 a b ↔ (SFT.Physics.QuantityCarrier.Observation.carrier a, SFT.Physics.QuantityCarrier.Observation.carrier b) ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.edges (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Physics.CollectiveBand.Boundary.lattice boundary_1)))} {arrivalWithinBoundary_1 : ∀ (a : SFT.Physics.FieldLocality.Arrival (SFT.Physics.WavePropagation.Transport.adjacent transport_1) (SFT.Physics.WavePropagation.Transport.start transport_1)), a ∈ SFT.Physics.WavePropagation.Transport.arrivals transport_1 → List.map (fun e => SFT.Physics.QuantityCarrier.Observation.carrier e) (SFT.Physics.MechanicalEvents.events (SFT.Physics.FieldLocality.trace (SFT.Physics.FieldLocality.Arrival.propagation a))) ∈ SFT.Physics.CollectiveBand.support boundary_1} {spectralConditions_1 provenance_1 : SFT.Host.Canonical.Value} :
    Record.mk boundary cells transport sourceCell sourceHeld sourceCarrier adjacency arrivalWithinBoundary spectralConditions provenance = Record.mk boundary_1 cells_1 transport_1 sourceCell_1 sourceHeld_1 sourceCarrier_1 adjacency_1 arrivalWithinBoundary_1 spectralConditions_1 provenance_1 ↔ boundary = boundary_1 ∧ cells = cells_1 ∧ transport = transport_1 ∧ sourceCell = sourceCell_1 ∧ spectralConditions = spectralConditions_1 ∧ provenance = provenance_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


variable {P S T CS C WS WC : Type}

def cellRecords (r : Record P S T CS C WS WC) :=
 r.boundary.lattice.cells.graph.nodes.map (fun cell => (cell,r.boundary.lattice.word cell,r.cells cell))

def propagationSupport (r : Record P S T CS C WS WC) := CollectiveBand.support r.boundary

def classRows (r : Record P S T CS C WS WC) (label : String) := CollectiveBand.classRows r.boundary label

theorem completeCellSupport (r : Record P S T CS C WS WC) :
 (cellRecords r).map Prod.fst = r.boundary.lattice.cells.graph.nodes := by
 unfold cellRecords
 generalize r.boundary.lattice.cells.graph.nodes = nodes
 induction nodes with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons h) ih

theorem generatedGeometryExactly (r : Record P S T CS C WS WC) (trace : List String) :
 trace ∈ CollectiveBand.generated r.boundary ↔
 0 < trace.length ∧ trace.length ≤ r.boundary.depth ∧
 ∀ cell, cell ∈ trace → cell ∈ r.boundary.lattice.cells.graph.nodes :=
 CollectiveBand.generatedExactly _ _

theorem allowedPropagationExactly (r : Record P S T CS C WS WC) (trace : List String) :
 trace ∈ propagationSupport r ↔ trace ∈ CollectiveBand.generated r.boundary ∧
 pathIsValid r.boundary.lattice.cells.graph trace = true ∧
 SFT.QuantumComputation.ReversibleModel.phaseAction r.boundary.preparation.state trace = .ok r.boundary.preparation.state :=
 CollectiveBand.bandExactly _ _

theorem completeClassExactly (r : Record P S T CS C WS WC) (label : String) (trace : List String) :
 trace ∈ classRows r label ↔ trace ∈ propagationSupport r ∧ r.boundary.observedClass trace = label :=
 CollectiveBand.classExactly _ _ _

theorem gapExactly (r : Record P S T CS C WS WC) (label : String) :
 classRows r label = [] ↔ ∀ trace, trace ∈ CollectiveBand.generated r.boundary →
 pathIsValid r.boundary.lattice.cells.graph trace = true →
 SFT.QuantumComputation.ReversibleModel.phaseAction r.boundary.preparation.state trace = .ok r.boundary.preparation.state →
 r.boundary.observedClass trace ≠ label := CollectiveBand.gapExactly _ _

theorem noCompatibleGeometryOmitted (r : Record P S T CS C WS WC) (trace : List String)
 (length : 0 < trace.length ∧ trace.length ≤ r.boundary.depth)
 (cells : ∀ cell, cell ∈ trace → cell ∈ r.boundary.lattice.cells.graph.nodes)
 (path : pathIsValid r.boundary.lattice.cells.graph trace = true)
 (phase : SFT.QuantumComputation.ReversibleModel.phaseAction r.boundary.preparation.state trace = .ok r.boundary.preparation.state) :
 trace ∈ propagationSupport r := CollectiveBand.everyCompatiblePathIncluded _ _ length cells path phase

theorem completeRecurrenceIncluded (r : Record P S T CS C WS WC) (trace : List String)
 (generated : trace ∈ CollectiveBand.generated r.boundary)
 (path : pathIsValid r.boundary.lattice.cells.graph trace = true)
 (period : trace.length = r.boundary.preparation.state.phaseCycle.length) :
 trace ∈ propagationSupport r := CollectiveBand.fullPhaseCycleIncluded _ _ generated path period

theorem electricMagneticCommonSource (r : Record P S T CS C WS WC) (cell : String) :
 (FieldElectromagnetic.magneticProjection (r.cells cell)).1.transport.charge =
 (FieldElectromagnetic.electricProjection (r.cells cell)).1.charge :=
 FieldElectromagnetic.commonSourceRetained _

theorem actualTransportSource (r : Record P S T CS C WS WC) :
 r.transport.source.carrier = r.cells r.sourceCell := r.sourceCarrier

theorem observedArrivalAllowed (r : Record P S T CS C WS WC)
 (a : FieldLocality.Arrival r.transport.adjacent r.transport.start) (held : a ∈ r.transport.arrivals) :
 (MechanicalEvents.events (FieldLocality.trace a.propagation)).map (fun e => e.carrier) ∈ propagationSupport r :=
 r.arrivalWithinBoundary a held

theorem everyObservedStepIsGeometric (r : Record P S T CS C WS WC)
 (a : FieldLocality.Arrival r.transport.adjacent r.transport.start)
 (row : MechanicalEvents.Row String) (held : row ∈ MechanicalEvents.changes (FieldLocality.trace a.propagation)) :
 (row.before.carrier,row.after.carrier) ∈ r.boundary.lattice.cells.graph.edges :=
 (r.adjacency _ _).mp (WavePropagation.actualAdjacentPath r.transport a row held)

theorem observedArrivalExcludedByGap (r : Record P S T CS C WS WC) (label : String)
 (gap : classRows r label = []) (a : FieldLocality.Arrival r.transport.adjacent r.transport.start)
 (held : a ∈ r.transport.arrivals) :
 r.boundary.observedClass ((MechanicalEvents.events (FieldLocality.trace a.propagation)).map (fun e => e.carrier)) ≠ label := by
 intro same
 have member := (completeClassExactly r label _).mpr ⟨observedArrivalAllowed r a held,same⟩
 rw [gap] at member
 cases member

theorem frequencyAtEveryCell (r : Record P S T CS C WS WC) :
 (WavePropagation.records r.transport).map (fun row => WavePeriodFrequency.frequency row.2.1) =
 r.transport.arrivals.map (fun _ => WavePeriodFrequency.frequency r.transport.wave) :=
 WavePropagation.frequencyAtEveryCell _

set_option genInjectivity false in
structure Output (P S T CS C WS WC : Type) where
 input : Record P S T CS C WS WC
 cells : List (String × List String × FieldElectromagnetic.Carrier P S T CS C)
 support : List (List String)
 propagation : List (QuantityCarrier.Observation (FieldElectromagnetic.Carrier P S T CS C) ×
   WavePeriodFrequency.Wave WS WC × MechanicalEvents.Event String × MechanicalAngularMotion.Position input.transport.wave.cycle)

theorem Output.mk.inj {P S T CS C WS WC : Type} {input : Record P S T CS C WS WC} {cells : List (String × List String × SFT.Physics.FieldElectromagnetic.Carrier P S T CS C)} {support : List (List String)} {propagation : List (SFT.Physics.QuantityCarrier.Observation (SFT.Physics.FieldElectromagnetic.Carrier P S T CS C) × SFT.Physics.WavePeriodFrequency.Wave WS WC × SFT.Physics.MechanicalEvents.Event String × SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle (SFT.Physics.WavePropagation.Transport.wave (Record.transport input))))} {input_1 : Record P S T CS C WS WC} {cells_1 : List (String × List String × SFT.Physics.FieldElectromagnetic.Carrier P S T CS C)} {support_1 : List (List String)} {propagation_1 : List (SFT.Physics.QuantityCarrier.Observation (SFT.Physics.FieldElectromagnetic.Carrier P S T CS C) × SFT.Physics.WavePeriodFrequency.Wave WS WC × SFT.Physics.MechanicalEvents.Event String × SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle (SFT.Physics.WavePropagation.Transport.wave (Record.transport input_1))))} (h : Output.mk input cells support propagation = Output.mk input_1 cells_1 support_1 propagation_1) :
    input = input_1 ∧ cells = cells_1 ∧ support = support_1 ∧ propagation ≍ propagation_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl⟩

theorem Output.mk.inj_iff {P S T CS C WS WC : Type} {input : Record P S T CS C WS WC} {cells : List (String × List String × SFT.Physics.FieldElectromagnetic.Carrier P S T CS C)} {support : List (List String)} {propagation : List (SFT.Physics.QuantityCarrier.Observation (SFT.Physics.FieldElectromagnetic.Carrier P S T CS C) × SFT.Physics.WavePeriodFrequency.Wave WS WC × SFT.Physics.MechanicalEvents.Event String × SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle (SFT.Physics.WavePropagation.Transport.wave (Record.transport input))))} {input_1 : Record P S T CS C WS WC} {cells_1 : List (String × List String × SFT.Physics.FieldElectromagnetic.Carrier P S T CS C)} {support_1 : List (List String)} {propagation_1 : List (SFT.Physics.QuantityCarrier.Observation (SFT.Physics.FieldElectromagnetic.Carrier P S T CS C) × SFT.Physics.WavePeriodFrequency.Wave WS WC × SFT.Physics.MechanicalEvents.Event String × SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle (SFT.Physics.WavePropagation.Transport.wave (Record.transport input_1))))} :
    Output.mk input cells support propagation = Output.mk input_1 cells_1 support_1 propagation_1 ↔ input = input_1 ∧ cells = cells_1 ∧ support = support_1 ∧ propagation ≍ propagation_1 := by
  constructor
  · exact Output.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def record (r : Record P S T CS C WS WC) : Output P S T CS C WS WC :=
 ⟨r,cellRecords r,propagationSupport r,WavePropagation.records r.transport⟩

theorem completeInputRetained (r : Record P S T CS C WS WC) : (record r).input = r := rfl

def records (rs : List (Record P S T CS C WS WC)) := rs.map record

theorem base (r : Record P S T CS C WS WC) : records [r] = [record r] := rfl

theorem successor (rs : List (Record P S T CS C WS WC)) (r : Record P S T CS C WS WC) :
 records (rs++[r]) = records rs++[record r] := by
 induction rs with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih
end SFT.Materials.Photonic
