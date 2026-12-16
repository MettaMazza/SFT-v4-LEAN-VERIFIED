import SFT.Physics.CollectiveViscosity
import SFT.InformationScience.EntropyRefinement
import SFT.Mathematics.DynamicsReturns
namespace SFT.Physics.CollectiveTurbulence
open SFT.Foundation.ExactPartCarrier SFT.Foundation.FoldDynamics
open SFT.InformationScience.EntropyPartition SFT.InformationScience.EntropyRefinement
open SFT.Mathematics.ProbabilityObservations
open MechanicalConservation GeneratorThreeDerivation

-- The source retains both the complete microscopic flow and each computed
-- observation refinement. No continuum evolution or fitted cascade is added.
set_option genInjectivity false in
structure Refinement (Carrier : Type) where
 flow : CollectiveFlow.Flow Carrier
 fine : Observation
 fineClasses : Partition
 computed : exactPartition flow.cells.graph.nodes fine = .ok fineClasses
 admitted : refines flow.cells.graph.nodes fine flow.cells.observation = true

theorem Refinement.mk.inj {Carrier : Type} {flow : SFT.Physics.CollectiveFlow.Flow Carrier} {fine : SFT.Mathematics.ProbabilityObservations.Observation} {fineClasses : SFT.InformationScience.EntropyPartition.Partition} {computed : SFT.InformationScience.EntropyPartition.exactPartition (SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveFlow.Flow.cells flow))) fine = Except.ok fineClasses} {admitted : SFT.InformationScience.EntropyRefinement.refines (SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveFlow.Flow.cells flow))) fine (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.observation (SFT.Physics.CollectiveFlow.Flow.cells flow)) = Bool.true} {flow_1 : SFT.Physics.CollectiveFlow.Flow Carrier} {fine_1 : SFT.Mathematics.ProbabilityObservations.Observation} {fineClasses_1 : SFT.InformationScience.EntropyPartition.Partition} {computed_1 : SFT.InformationScience.EntropyPartition.exactPartition (SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveFlow.Flow.cells flow_1))) fine_1 = Except.ok fineClasses_1} {admitted_1 : SFT.InformationScience.EntropyRefinement.refines (SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveFlow.Flow.cells flow_1))) fine_1 (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.observation (SFT.Physics.CollectiveFlow.Flow.cells flow_1)) = Bool.true} (h : Refinement.mk flow fine fineClasses computed admitted = Refinement.mk flow_1 fine_1 fineClasses_1 computed_1 admitted_1) :
    flow = flow_1 ∧ fine = fine_1 ∧ fineClasses = fineClasses_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Refinement.mk.inj_iff {Carrier : Type} {flow : SFT.Physics.CollectiveFlow.Flow Carrier} {fine : SFT.Mathematics.ProbabilityObservations.Observation} {fineClasses : SFT.InformationScience.EntropyPartition.Partition} {computed : SFT.InformationScience.EntropyPartition.exactPartition (SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveFlow.Flow.cells flow))) fine = Except.ok fineClasses} {admitted : SFT.InformationScience.EntropyRefinement.refines (SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveFlow.Flow.cells flow))) fine (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.observation (SFT.Physics.CollectiveFlow.Flow.cells flow)) = Bool.true} {flow_1 : SFT.Physics.CollectiveFlow.Flow Carrier} {fine_1 : SFT.Mathematics.ProbabilityObservations.Observation} {fineClasses_1 : SFT.InformationScience.EntropyPartition.Partition} {computed_1 : SFT.InformationScience.EntropyPartition.exactPartition (SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveFlow.Flow.cells flow_1))) fine_1 = Except.ok fineClasses_1} {admitted_1 : SFT.InformationScience.EntropyRefinement.refines (SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveFlow.Flow.cells flow_1))) fine_1 (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.observation (SFT.Physics.CollectiveFlow.Flow.cells flow_1)) = Bool.true} :
    Refinement.mk flow fine fineClasses computed admitted = Refinement.mk flow_1 fine_1 fineClasses_1 computed_1 admitted_1 ↔ flow = flow_1 ∧ fine = fine_1 ∧ fineClasses = fineClasses_1 := by
  constructor
  · exact Refinement.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


variable {Carrier : Type}

theorem everyFineClassRetained (r : Refinement Carrier) (label : String) (members : List String)
 (held : (label,members) ∈ r.fineClasses) :
 ∃ coarseLabel coarseMembers, (coarseLabel,coarseMembers) ∈ r.flow.cells.classes ∧
 ∀ state, state ∈ members → state ∈ coarseMembers :=
 classContainment _ _ _ _ _ r.computed r.flow.cells.computed r.admitted label members held

theorem refinementExactlyContainment (r : Refinement Carrier) :
 refines r.flow.cells.graph.nodes r.fine r.flow.cells.observation = true ↔
 ∀ label members, (label,members) ∈ r.fineClasses →
 ∃ coarseLabel coarseMembers, (coarseLabel,coarseMembers) ∈ r.flow.cells.classes ∧
 ∀ state, state ∈ members → state ∈ coarseMembers :=
 refinementIffContainment _ _ _ _ _ r.computed r.flow.cells.computed

theorem refinedCarrierBalance (r : Refinement Carrier) (region : List String) :
 FieldSourceContinuity.departuresInside (CollectiveFlow.inside region) r.flow.transfers +
 (FieldSourceContinuity.inward (CollectiveFlow.inside region) r.flow.transfers).length =
 FieldSourceContinuity.arrivalsInside (CollectiveFlow.inside region) r.flow.transfers +
 (FieldSourceContinuity.outward (CollectiveFlow.inside region) r.flow.transfers).length :=
 CollectiveFlow.completeRegionBalance r.flow region

theorem refinedCarrierIdentity (r : Refinement Carrier) :
 outgoingSupport r.flow.transfers = incomingSupport r.flow.transfers := completeConservation _

def cascadeRecords (scales : List (Refinement Carrier)) := scales.map (fun r => r.flow.transfers)

theorem scaleCensusCount (scales : List (Refinement Carrier)) :
 (cascadeRecords scales).length = scales.length := by
 induction scales with
 | nil => rfl
 | cons r rest ih => exact congrArg Nat.succ ih

theorem cascadeExactlyEnumerated (scales : List (Refinement Carrier)) (records : Network String Carrier) :
 records ∈ cascadeRecords scales ↔ ∃ r, r ∈ scales ∧ records = r.flow.transfers := by
 constructor
 · intro h
   obtain ⟨r,held,eq⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
   exact ⟨r,held,eq.symm⟩
 · intro ⟨r,held,eq⟩
   rw [eq]
   exact SFT.Foundation.Count.TraceDerivation.memMap _ _ _ held

theorem noUngeneratedCascade (scales : List (Refinement Carrier)) (records : Network String Carrier)
 (absent : ∀ r, r ∈ scales → records ≠ r.flow.transfers) : records ∉ cascadeRecords scales := by
 intro h
 obtain ⟨r,held,eq⟩ := (cascadeExactlyEnumerated scales records).mp h
 exact absent r held eq

theorem everyCascadeCarrierConserved (scales : List (Refinement Carrier))
 (records : Network String Carrier) (held : records ∈ cascadeRecords scales) :
 outgoingSupport records = incomingSupport records := by
 obtain ⟨r,_,same⟩ := (cascadeExactlyEnumerated scales records).mp held
 rw [same]
 exact refinedCarrierIdentity r

theorem scaleSuccessorRetainsAll (scale : Refinement Carrier) (prior : List (Refinement Carrier)) :
 cascadeRecords (prior ++ [scale]) = cascadeRecords prior ++ [scale.flow.transfers] := by
 induction prior with
 | nil => rfl
 | cons r rest ih => exact congrArg (List.cons r.flow.transfers) ih

set_option genInjectivity false in
structure History (Carrier : Type) where
 source : Part
 trace : List Part
 generated : Steps source trace
 observe : Part → List (Refinement Carrier)

theorem History.mk.inj {Carrier : Type} {source : SFT.Foundation.ExactPartCarrier.Part} {trace : List SFT.Foundation.ExactPartCarrier.Part} {generated : SFT.Physics.GeneratorThreeDerivation.Steps source trace} {observe : SFT.Foundation.ExactPartCarrier.Part → List (Refinement Carrier)} {source_1 : SFT.Foundation.ExactPartCarrier.Part} {trace_1 : List SFT.Foundation.ExactPartCarrier.Part} {generated_1 : SFT.Physics.GeneratorThreeDerivation.Steps source_1 trace_1} {observe_1 : SFT.Foundation.ExactPartCarrier.Part → List (Refinement Carrier)} (h : History.mk source trace generated observe = History.mk source_1 trace_1 generated_1 observe_1) :
    source = source_1 ∧ trace = trace_1 ∧ observe = observe_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem History.mk.inj_iff {Carrier : Type} {source : SFT.Foundation.ExactPartCarrier.Part} {trace : List SFT.Foundation.ExactPartCarrier.Part} {generated : SFT.Physics.GeneratorThreeDerivation.Steps source trace} {observe : SFT.Foundation.ExactPartCarrier.Part → List (Refinement Carrier)} {source_1 : SFT.Foundation.ExactPartCarrier.Part} {trace_1 : List SFT.Foundation.ExactPartCarrier.Part} {generated_1 : SFT.Physics.GeneratorThreeDerivation.Steps source_1 trace_1} {observe_1 : SFT.Foundation.ExactPartCarrier.Part → List (Refinement Carrier)} :
    History.mk source trace generated observe = History.mk source_1 trace_1 generated_1 observe_1 ↔ source = source_1 ∧ trace = trace_1 ∧ observe = observe_1 := by
  constructor
  · exact History.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def historyRecords (h : History Carrier) := h.trace.map (fun p => cascadeRecords (h.observe p))

theorem deterministicFlowHistory (source : Part) (left right : List Part)
 (a : Steps source left) (b : Steps source right) (same : left.length = right.length)
 (observe : Part → List (Refinement Carrier)) :
 left.map (fun p => cascadeRecords (observe p)) = right.map (fun p => cascadeRecords (observe p)) :=
 congrArg (fun xs => xs.map (fun p => cascadeRecords (observe p)))
  (ThermoFluctuation.deterministicSteps source left a right b same)

theorem allHistoryRowsRetained (h : History Carrier) : (historyRecords h).length = h.trace.length := by
 unfold historyRecords
 induction h.trace with
 | nil => rfl
 | cons p rest ih => exact congrArg Nat.succ ih

theorem exactFirstRecurrence (source : Part) (trace : List Part)
 (found : FoldFirstReturn.firstReturn source = .ok trace) :
 ∃ before, trace = before ++ [source] ∧ Steps source trace ∧ ∀ p, p ∈ before → p ≠ source :=
 ThermoFluctuation.nativeReturnHistory source trace found

-- The existing dynamical-system census explicitly distinguishes an absent
-- return at the finite boundary from the first observed return.
abbrev nonperiodicCensus := SFT.Mathematics.DynamicsReturns.firstReturnNoneIff
abbrev earliestCensusReturn := SFT.Mathematics.DynamicsReturns.firstReturnEarliest
end SFT.Physics.CollectiveTurbulence
