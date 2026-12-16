import SFT.Physics.QuantumPhysicalState
import SFT.QuantumComputation.ClassicalCorrespondence
namespace SFT.Physics.QuantumPhysicalEvolution
open SFT.QuantumComputation.ReversibleModel SFT.QuantumComputation.ReversibleExecution

set_option genInjectivity false in
structure Evolution (initial : QuantumPhysicalState.Prepared) where
  terminal : State
  gates : List Gate
  predecessors : List State
  trace : Forward initial.state gates predecessors terminal

theorem Evolution.mk.inj {initial : SFT.Physics.QuantumPhysicalState.Prepared} {terminal : SFT.QuantumComputation.ReversibleModel.State} {gates : List SFT.QuantumComputation.ReversibleModel.Gate} {predecessors : List SFT.QuantumComputation.ReversibleModel.State} {trace : SFT.QuantumComputation.ReversibleExecution.Forward (SFT.Physics.QuantumPhysicalState.Prepared.state initial) gates predecessors terminal} {terminal_1 : SFT.QuantumComputation.ReversibleModel.State} {gates_1 : List SFT.QuantumComputation.ReversibleModel.Gate} {predecessors_1 : List SFT.QuantumComputation.ReversibleModel.State} {trace_1 : SFT.QuantumComputation.ReversibleExecution.Forward (SFT.Physics.QuantumPhysicalState.Prepared.state initial) gates_1 predecessors_1 terminal_1} (h : Evolution.mk terminal gates predecessors trace = Evolution.mk terminal_1 gates_1 predecessors_1 trace_1) :
    terminal = terminal_1 ∧ gates = gates_1 ∧ predecessors = predecessors_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Evolution.mk.inj_iff {initial : SFT.Physics.QuantumPhysicalState.Prepared} {terminal : SFT.QuantumComputation.ReversibleModel.State} {gates : List SFT.QuantumComputation.ReversibleModel.Gate} {predecessors : List SFT.QuantumComputation.ReversibleModel.State} {trace : SFT.QuantumComputation.ReversibleExecution.Forward (SFT.Physics.QuantumPhysicalState.Prepared.state initial) gates predecessors terminal} {terminal_1 : SFT.QuantumComputation.ReversibleModel.State} {gates_1 : List SFT.QuantumComputation.ReversibleModel.Gate} {predecessors_1 : List SFT.QuantumComputation.ReversibleModel.State} {trace_1 : SFT.QuantumComputation.ReversibleExecution.Forward (SFT.Physics.QuantumPhysicalState.Prepared.state initial) gates_1 predecessors_1 terminal_1} :
    Evolution.mk terminal gates predecessors trace = Evolution.mk terminal_1 gates_1 predecessors_1 trace_1 ↔ terminal = terminal_1 ∧ gates = gates_1 ∧ predecessors = predecessors_1 := by
  constructor
  · exact Evolution.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def record {initial : QuantumPhysicalState.Prepared} (e : Evolution initial) :=
  (initial,e.gates,e.predecessors,e.terminal)

theorem exactlyReversible {initial : QuantumPhysicalState.Prepared} (e : Evolution initial) :
    Backward e.terminal (reverseOrder e.gates) initial.state := exactInverseTrace _ _ _ _ e.trace

theorem allSupportRetained {initial : QuantumPhysicalState.Prepared} (e : Evolution initial) :
    e.terminal.branches.length = initial.state.branches.length := fullSupportRetained _ _ _ _ e.trace

theorem everyPredecessorRecorded {initial : QuantumPhysicalState.Prepared} (e : Evolution initial) :
    e.predecessors.length = e.gates.length := retainedPredecessorCount _ _ _ _ e.trace

theorem originalPreparationRetained {initial : QuantumPhysicalState.Prepared} (e : Evolution initial) :
    (record e).1.preparation = initial.preparation ∧ (record e).1.sourceIdentity = initial.sourceIdentity := ⟨rfl,rfl⟩

theorem everyBranchHasSource {initial : QuantumPhysicalState.Prepared} (e : Evolution initial) (branch : Word × String) :
    branch ∈ e.terminal.branches ↔ ∃ source, source ∈ initial.state.branches ∧
      SFT.QuantumComputation.Algorithms.BranchTrace initial.state.phaseCycle e.gates source branch :=
  SFT.QuantumComputation.Algorithms.everyBranchHasExactTrace _ _ _ _ e.trace branch
end SFT.Physics.QuantumPhysicalEvolution
