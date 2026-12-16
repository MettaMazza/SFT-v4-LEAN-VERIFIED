import SFT.Materials.Lattice
import SFT.Physics.ThermoKineticTransport
namespace SFT.Materials.DiffusionHistory
open SFT.Foundation.Count.TraceDerivation SFT.Foundation.CommonRefinement
variable {Label : Type}
abbrev State (Label : Type) := List (String × Label)

def content (state : State Label) := state.map Prod.snd

def supported (lattice : Lattice.Record) (state : State Label) : Prop :=
 ∀ row, row ∈ state → row.1 ∈ lattice.cells.graph.nodes

-- One retained occurrence moves along an actual generated adjacency.
set_option genInjectivity false in
structure Move (lattice : Lattice.Record) (Label : Type) where
 beforeRows : State Label
 afterRows : State Label
 source : String
 destination : String
 label : Label
 adjacent : (source,destination) ∈ lattice.cells.graph.edges
 destinationHeld : destination ∈ lattice.cells.graph.nodes
 provenance : SFT.Host.Canonical.Value

theorem Move.mk.inj {lattice : SFT.Materials.Lattice.Record} {Label : Type} {beforeRows afterRows : State Label} {source destination : String} {label : Label} {adjacent : (source, destination) ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.edges (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells lattice))} {destinationHeld : destination ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells lattice))} {provenance : SFT.Host.Canonical.Value} {beforeRows_1 afterRows_1 : State Label} {source_1 destination_1 : String} {label_1 : Label} {adjacent_1 : (source_1, destination_1) ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.edges (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells lattice))} {destinationHeld_1 : destination_1 ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells lattice))} {provenance_1 : SFT.Host.Canonical.Value} (h : Move.mk beforeRows afterRows source destination label adjacent destinationHeld provenance = Move.mk beforeRows_1 afterRows_1 source_1 destination_1 label_1 adjacent_1 destinationHeld_1 provenance_1) :
    beforeRows = beforeRows_1 ∧ afterRows = afterRows_1 ∧ source = source_1 ∧ destination = destination_1 ∧ label = label_1 ∧ provenance = provenance_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Move.mk.inj_iff {lattice : SFT.Materials.Lattice.Record} {Label : Type} {beforeRows afterRows : State Label} {source destination : String} {label : Label} {adjacent : (source, destination) ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.edges (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells lattice))} {destinationHeld : destination ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells lattice))} {provenance : SFT.Host.Canonical.Value} {beforeRows_1 afterRows_1 : State Label} {source_1 destination_1 : String} {label_1 : Label} {adjacent_1 : (source_1, destination_1) ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.edges (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells lattice))} {destinationHeld_1 : destination_1 ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells lattice))} {provenance_1 : SFT.Host.Canonical.Value} :
    Move.mk beforeRows afterRows source destination label adjacent destinationHeld provenance = Move.mk beforeRows_1 afterRows_1 source_1 destination_1 label_1 adjacent_1 destinationHeld_1 provenance_1 ↔ beforeRows = beforeRows_1 ∧ afterRows = afterRows_1 ∧ source = source_1 ∧ destination = destination_1 ∧ label = label_1 ∧ provenance = provenance_1 := by
  constructor
  · exact Move.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def before {lattice : Lattice.Record} (move : Move lattice Label) : State Label :=
 move.beforeRows ++ (move.source,move.label)::move.afterRows

def after {lattice : Lattice.Record} (move : Move lattice Label) : State Label :=
 move.beforeRows ++ (move.destination,move.label)::move.afterRows

theorem oneMoveConserves {lattice : Lattice.Record} (move : Move lattice Label) : content (before move)=content (after move) := by
 unfold before after content
 induction move.beforeRows with
 | nil => rfl
 | cons row rest ih => exact congrArg (List.cons row.2) ih

theorem oneMoveSupported {lattice : Lattice.Record} (move : Move lattice Label)
 (prior : supported lattice (before move)) : supported lattice (after move) := by
 intro row held
 cases memAppendCases row move.beforeRows ((move.destination,move.label)::move.afterRows) held with
 | inl h => exact prior row (memAppendLeft _ _ _ h)
 | inr h =>
   cases h with
   | head => exact move.destinationHeld
   | tail _ h => exact prior row (memAppendRight _ _ _ (.tail _ h))

inductive Run (lattice : Lattice.Record) : State Label → State Label → List (Move lattice Label) → Prop where
 | initial (state : State Label) : Run lattice state state []
 | append {start finish : State Label} {history : List (Move lattice Label)}
     (prior : Run lattice start finish history) (move : Move lattice Label)
     (joined : finish=before move) : Run lattice start (after move) (history++[move])

theorem completeContentConserved {lattice : Lattice.Record} {start finish : State Label}
 {history : List (Move lattice Label)} (run : Run lattice start finish history) : content start=content finish := by
 induction run with
 | initial => rfl
 | append prior move joined ih => exact ih.trans ((congrArg content joined).trans (oneMoveConserves move))

theorem completeSupportRetained {lattice : Lattice.Record} {start finish : State Label}
 {history : List (Move lattice Label)} (run : Run lattice start finish history)
 (initial : supported lattice start) : supported lattice finish := by
 induction run with
 | initial => exact initial
 | append prior move joined ih => exact oneMoveSupported move (joined ▸ ih)

theorem allContentObservationsConserved {lattice : Lattice.Record} {start finish : State Label}
 {history : List (Move lattice Label)} (run : Run lattice start finish history)
 {Result : Type} (observe : List Label → Result) : observe (content start)=observe (content finish) :=
 congrArg observe (completeContentConserved run)

def transitionRecord {lattice : Lattice.Record} (move : Move lattice Label) :=
 (move.source,move.destination,move.label,move.provenance,before move,after move)

def records {lattice : Lattice.Record} (history : List (Move lattice Label)) := history.map transitionRecord

theorem everyTransitionRecorded {lattice : Lattice.Record} (history : List (Move lattice Label))
 (move : Move lattice Label) (held : move ∈ history) : transitionRecord move ∈ records history := memMap _ _ _ held

theorem exactTransitionCount {lattice : Lattice.Record} (history : List (Move lattice Label)) :
 (records history).length=history.length := mapLength _ _

theorem successorRetainsRecords {lattice : Lattice.Record} (history : List (Move lattice Label)) (move : Move lattice Label) :
 records (history++[move])=records history++[transitionRecord move] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

theorem successorCount {lattice : Lattice.Record} (history : List (Move lattice Label)) (move : Move lattice Label) :
 (records (history++[move])).length=history.length+1 := by
 rw [exactTransitionCount,appendLength]
 rfl

set_option genInjectivity false in
structure Observation (Label : Type) where
 lattice : Lattice.Record
 start : State Label
 finish : State Label
 first : Move lattice Label
 rest : List (Move lattice Label)
 run : Run lattice start finish (first::rest)
 initialSupport : supported lattice start
 clock : List String
 clockPresent : 0 < clock.length
 boundary : String
 provenance : SFT.Host.Canonical.Value

theorem Observation.mk.inj {Label : Type} {lattice : SFT.Materials.Lattice.Record} {start finish : State Label} {first : Move lattice Label} {rest : List (Move lattice Label)} {run : Run lattice start finish (first :: rest)} {initialSupport : supported lattice start} {clock : List String} {clockPresent : 0 < List.length clock} {boundary : String} {provenance : SFT.Host.Canonical.Value} {lattice_1 : SFT.Materials.Lattice.Record} {start_1 finish_1 : State Label} {first_1 : Move lattice_1 Label} {rest_1 : List (Move lattice_1 Label)} {run_1 : Run lattice_1 start_1 finish_1 (first_1 :: rest_1)} {initialSupport_1 : supported lattice_1 start_1} {clock_1 : List String} {clockPresent_1 : 0 < List.length clock_1} {boundary_1 : String} {provenance_1 : SFT.Host.Canonical.Value} (h : Observation.mk lattice start finish first rest run initialSupport clock clockPresent boundary provenance = Observation.mk lattice_1 start_1 finish_1 first_1 rest_1 run_1 initialSupport_1 clock_1 clockPresent_1 boundary_1 provenance_1) :
    lattice = lattice_1 ∧ start = start_1 ∧ finish = finish_1 ∧ first ≍ first_1 ∧ rest ≍ rest_1 ∧ clock = clock_1 ∧ boundary = boundary_1 ∧ provenance = provenance_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, HEq.rfl, rfl, rfl, rfl⟩

theorem Observation.mk.inj_iff {Label : Type} {lattice : SFT.Materials.Lattice.Record} {start finish : State Label} {first : Move lattice Label} {rest : List (Move lattice Label)} {run : Run lattice start finish (first :: rest)} {initialSupport : supported lattice start} {clock : List String} {clockPresent : 0 < List.length clock} {boundary : String} {provenance : SFT.Host.Canonical.Value} {lattice_1 : SFT.Materials.Lattice.Record} {start_1 finish_1 : State Label} {first_1 : Move lattice_1 Label} {rest_1 : List (Move lattice_1 Label)} {run_1 : Run lattice_1 start_1 finish_1 (first_1 :: rest_1)} {initialSupport_1 : supported lattice_1 start_1} {clock_1 : List String} {clockPresent_1 : 0 < List.length clock_1} {boundary_1 : String} {provenance_1 : SFT.Host.Canonical.Value} :
    Observation.mk lattice start finish first rest run initialSupport clock clockPresent boundary provenance = Observation.mk lattice_1 start_1 finish_1 first_1 rest_1 run_1 initialSupport_1 clock_1 clockPresent_1 boundary_1 provenance_1 ↔ lattice = lattice_1 ∧ start = start_1 ∧ finish = finish_1 ∧ first ≍ first_1 ∧ rest ≍ rest_1 ∧ clock = clock_1 ∧ boundary = boundary_1 ∧ provenance = provenance_1 := by
  constructor
  · exact Observation.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def recurrence (o : Observation Label) :=
 SFT.Mathematics.ExactRatioRelations.ratio (o.first::o.rest).length o.clock.length
 (Nat.zero_lt_succ _) o.clockPresent

theorem exactDeclaredRecurrence (o : Observation Label) :
 (o.first::o.rest).length*(recurrence o).denominator=(recurrence o).numerator*o.clock.length :=
 SFT.Mathematics.ExactRatioRelations.ratioValue _ _ _ _

def observationRecord (o : Observation Label) :=
 (o.start,o.finish,records (o.first::o.rest),o.clock,o.boundary,o.provenance)

theorem observationConserves (o : Observation Label) : content o.start=content o.finish := completeContentConserved o.run

theorem observationSupported (o : Observation Label) : supported o.lattice o.finish := completeSupportRetained o.run o.initialSupport
end SFT.Materials.DiffusionHistory
