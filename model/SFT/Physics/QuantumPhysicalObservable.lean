import SFT.Physics.QuantumPhysicalEvolution
import SFT.QuantumComputation.Measurement
namespace SFT.Physics.QuantumPhysicalObservable
open SFT.QuantumComputation.ReversibleModel SFT.QuantumComputation.ReversibleObservation

set_option genInjectivity false in
structure Measurement (prepared : QuantumPhysicalState.Prepared) where
  partition : Classification
  observedClass : String
  selected : State
  records : List Record
  generated : observe prepared.state partition observedClass = .ok (selected,records)

theorem Measurement.mk.inj {prepared : SFT.Physics.QuantumPhysicalState.Prepared} {partition : SFT.QuantumComputation.ReversibleObservation.Classification} {observedClass : String} {selected : SFT.QuantumComputation.ReversibleModel.State} {records : List SFT.QuantumComputation.ReversibleObservation.Record} {generated : SFT.QuantumComputation.ReversibleObservation.observe (SFT.Physics.QuantumPhysicalState.Prepared.state prepared) partition observedClass = Except.ok (selected, records)} {partition_1 : SFT.QuantumComputation.ReversibleObservation.Classification} {observedClass_1 : String} {selected_1 : SFT.QuantumComputation.ReversibleModel.State} {records_1 : List SFT.QuantumComputation.ReversibleObservation.Record} {generated_1 : SFT.QuantumComputation.ReversibleObservation.observe (SFT.Physics.QuantumPhysicalState.Prepared.state prepared) partition_1 observedClass_1 = Except.ok (selected_1, records_1)} (h : Measurement.mk partition observedClass selected records generated = Measurement.mk partition_1 observedClass_1 selected_1 records_1 generated_1) :
    partition = partition_1 ∧ observedClass = observedClass_1 ∧ selected = selected_1 ∧ records = records_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Measurement.mk.inj_iff {prepared : SFT.Physics.QuantumPhysicalState.Prepared} {partition : SFT.QuantumComputation.ReversibleObservation.Classification} {observedClass : String} {selected : SFT.QuantumComputation.ReversibleModel.State} {records : List SFT.QuantumComputation.ReversibleObservation.Record} {generated : SFT.QuantumComputation.ReversibleObservation.observe (SFT.Physics.QuantumPhysicalState.Prepared.state prepared) partition observedClass = Except.ok (selected, records)} {partition_1 : SFT.QuantumComputation.ReversibleObservation.Classification} {observedClass_1 : String} {selected_1 : SFT.QuantumComputation.ReversibleModel.State} {records_1 : List SFT.QuantumComputation.ReversibleObservation.Record} {generated_1 : SFT.QuantumComputation.ReversibleObservation.observe (SFT.Physics.QuantumPhysicalState.Prepared.state prepared) partition_1 observedClass_1 = Except.ok (selected_1, records_1)} :
    Measurement.mk partition observedClass selected records generated = Measurement.mk partition_1 observedClass_1 selected_1 records_1 generated_1 ↔ partition = partition_1 ∧ observedClass = observedClass_1 ∧ selected = selected_1 ∧ records = records_1 := by
  constructor
  · exact Measurement.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def sourceBoundRecord {p : QuantumPhysicalState.Prepared} (m : Measurement p) :=
  (p.sourceIdentity,p.preparation,m.partition,m.observedClass,m.records)

theorem partitionExactlySelected {p : QuantumPhysicalState.Prepared} (m : Measurement p) (branch : Word × String) :
    branch ∈ m.selected.branches ↔ branch ∈ p.state.branches ∧
      SFT.InformationScience.EncodingMaps.lookupFirst m.partition branch.1 = some m.observedClass :=
  observationMembership _ _ _ _ _ m.generated branch

theorem everySourceClassRecorded {p : QuantumPhysicalState.Prepared} (m : Measurement p)
    (branch : Word × String) (member : branch ∈ p.state.branches) :
    ∃ outcome, SFT.InformationScience.EncodingMaps.lookupFirst m.partition branch.1 = some outcome ∧
      (branch,outcome) ∈ m.records :=
  SFT.QuantumComputation.Measurement.totalObservationRelation _ _ _ _ _ m.generated branch member

theorem closedClassNotErased {p : QuantumPhysicalState.Prepared} (m : Measurement p)
    (branch : Word × String) (member : branch ∈ p.state.branches) (outcome : String)
    (classified : SFT.InformationScience.EncodingMaps.lookupFirst m.partition branch.1 = some outcome)
    (different : outcome ≠ m.observedClass) : branch ∉ m.selected.branches ∧ (branch,outcome) ∈ m.records :=
  SFT.QuantumComputation.Measurement.closedDistinctionRetained _ _ _ _ _ _ m.generated branch member classified different

theorem fullStateReconstructed {p : QuantumPhysicalState.Prepared} (m : Measurement p) :
    (⟨m.records.map Prod.fst,m.selected.phaseCycle⟩ : State) = p.state :=
  SFT.QuantumComputation.Measurement.reconstructEntireState _ _ _ _ _ m.generated

theorem fullPreparationRetained {p : QuantumPhysicalState.Prepared} (m : Measurement p) :
    (sourceBoundRecord m).1 = p.sourceIdentity ∧ (sourceBoundRecord m).2.1 = p.preparation := ⟨rfl,rfl⟩
end SFT.Physics.QuantumPhysicalObservable
