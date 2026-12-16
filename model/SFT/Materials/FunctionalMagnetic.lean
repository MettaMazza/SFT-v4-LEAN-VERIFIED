import SFT.Materials.MaterialInterface
import SFT.Materials.AlignedMoments
import SFT.Physics.FieldMagnetic
namespace SFT.Materials.FunctionalMagnetic
open SFT.Physics SFT.Mathematics.FoldScalar

-- Original FUNC-MAGNETIC retains every local moment and domain label; an
-- absent applied-field record is structural absence, not an invented scalar.
set_option genInjectivity false in
structure State (S T CS : Type) where
 domains : MaterialInterface.Carrier
 moment : String → Scalar
 appliedField : Option (FieldMagnetic.Response S T CS)

theorem State.mk.inj {S T CS : Type} {domains : SFT.Materials.MaterialInterface.Carrier} {moment : String → SFT.Mathematics.FoldScalar.Scalar} {appliedField : Option (SFT.Physics.FieldMagnetic.Response S T CS)} {domains_1 : SFT.Materials.MaterialInterface.Carrier} {moment_1 : String → SFT.Mathematics.FoldScalar.Scalar} {appliedField_1 : Option (SFT.Physics.FieldMagnetic.Response S T CS)} (h : State.mk domains moment appliedField = State.mk domains_1 moment_1 appliedField_1) :
    domains = domains_1 ∧ moment = moment_1 ∧ appliedField = appliedField_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem State.mk.inj_iff {S T CS : Type} {domains : SFT.Materials.MaterialInterface.Carrier} {moment : String → SFT.Mathematics.FoldScalar.Scalar} {appliedField : Option (SFT.Physics.FieldMagnetic.Response S T CS)} {domains_1 : SFT.Materials.MaterialInterface.Carrier} {moment_1 : String → SFT.Mathematics.FoldScalar.Scalar} {appliedField_1 : Option (SFT.Physics.FieldMagnetic.Response S T CS)} :
    State.mk domains moment appliedField = State.mk domains_1 moment_1 appliedField_1 ↔ domains = domains_1 ∧ moment = moment_1 ∧ appliedField = appliedField_1 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


variable {S T CS : Type}

def momentRows (s : State S T CS) := s.domains.lattice.cells.graph.nodes.map (fun cell => (cell,s.moment cell))
def net (s : State S T CS) := AlignedMoments.accumulate .emptyOne ((momentRows s).map Prod.snd)
def walls (s : State S T CS) := MaterialInterface.boundary s.domains

theorem everyCellRetained (s : State S T CS) :
 (momentRows s).map Prod.fst = s.domains.lattice.cells.graph.nodes := by
 unfold momentRows
 generalize s.domains.lattice.cells.graph.nodes = nodes
 induction nodes with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons h) ih

theorem wallExactly (s : State S T CS) (edge : String × String) :
 edge ∈ walls s ↔ edge ∈ s.domains.lattice.cells.graph.edges ∧ s.domains.material edge.1 ≠ s.domains.material edge.2 :=
 MaterialInterface.boundaryExactly _ _

set_option genInjectivity false in
structure Record (S T CS : Type) where
 first : MechanicalEvents.Event (State S T CS)
 last : MechanicalEvents.Event (State S T CS)
 path : MechanicalEvents.Path first last
 losses : MechanicalConservation.Network String Scalar
 lossBound : ∀ loss, loss ∈ losses → ∃ step ∈ MechanicalEvents.changes path,
  loss.sourceIdentity = step.sourceIdentity ∧ loss.actionRecord = step.actionRecord
 frequencyTemperature : SFT.Host.Canonical.Value
 provenance : SFT.Host.Canonical.Value

theorem Record.mk.inj {S T CS : Type} {first last : SFT.Physics.MechanicalEvents.Event (State S T CS)} {path : SFT.Physics.MechanicalEvents.Path first last} {losses : SFT.Physics.MechanicalConservation.Network String SFT.Mathematics.FoldScalar.Scalar} {lossBound : ∀ (loss : SFT.Physics.MechanicalConservation.Transfer String SFT.Mathematics.FoldScalar.Scalar), loss ∈ losses → ∃ step, step ∈ SFT.Physics.MechanicalEvents.changes path ∧ SFT.Physics.MechanicalConservation.Transfer.sourceIdentity loss = SFT.Physics.MechanicalEvents.Row.sourceIdentity step ∧ SFT.Physics.MechanicalConservation.Transfer.actionRecord loss = SFT.Physics.MechanicalEvents.Row.actionRecord step} {frequencyTemperature provenance : SFT.Host.Canonical.Value} {first_1 last_1 : SFT.Physics.MechanicalEvents.Event (State S T CS)} {path_1 : SFT.Physics.MechanicalEvents.Path first_1 last_1} {losses_1 : SFT.Physics.MechanicalConservation.Network String SFT.Mathematics.FoldScalar.Scalar} {lossBound_1 : ∀ (loss : SFT.Physics.MechanicalConservation.Transfer String SFT.Mathematics.FoldScalar.Scalar), loss ∈ losses_1 → ∃ step, step ∈ SFT.Physics.MechanicalEvents.changes path_1 ∧ SFT.Physics.MechanicalConservation.Transfer.sourceIdentity loss = SFT.Physics.MechanicalEvents.Row.sourceIdentity step ∧ SFT.Physics.MechanicalConservation.Transfer.actionRecord loss = SFT.Physics.MechanicalEvents.Row.actionRecord step} {frequencyTemperature_1 provenance_1 : SFT.Host.Canonical.Value} (h : Record.mk first last path losses lossBound frequencyTemperature provenance = Record.mk first_1 last_1 path_1 losses_1 lossBound_1 frequencyTemperature_1 provenance_1) :
    first = first_1 ∧ last = last_1 ∧ path ≍ path_1 ∧ losses = losses_1 ∧ frequencyTemperature = frequencyTemperature_1 ∧ provenance = provenance_1 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {S T CS : Type} {first last : SFT.Physics.MechanicalEvents.Event (State S T CS)} {path : SFT.Physics.MechanicalEvents.Path first last} {losses : SFT.Physics.MechanicalConservation.Network String SFT.Mathematics.FoldScalar.Scalar} {lossBound : ∀ (loss : SFT.Physics.MechanicalConservation.Transfer String SFT.Mathematics.FoldScalar.Scalar), loss ∈ losses → ∃ step, step ∈ SFT.Physics.MechanicalEvents.changes path ∧ SFT.Physics.MechanicalConservation.Transfer.sourceIdentity loss = SFT.Physics.MechanicalEvents.Row.sourceIdentity step ∧ SFT.Physics.MechanicalConservation.Transfer.actionRecord loss = SFT.Physics.MechanicalEvents.Row.actionRecord step} {frequencyTemperature provenance : SFT.Host.Canonical.Value} {first_1 last_1 : SFT.Physics.MechanicalEvents.Event (State S T CS)} {path_1 : SFT.Physics.MechanicalEvents.Path first_1 last_1} {losses_1 : SFT.Physics.MechanicalConservation.Network String SFT.Mathematics.FoldScalar.Scalar} {lossBound_1 : ∀ (loss : SFT.Physics.MechanicalConservation.Transfer String SFT.Mathematics.FoldScalar.Scalar), loss ∈ losses_1 → ∃ step, step ∈ SFT.Physics.MechanicalEvents.changes path_1 ∧ SFT.Physics.MechanicalConservation.Transfer.sourceIdentity loss = SFT.Physics.MechanicalEvents.Row.sourceIdentity step ∧ SFT.Physics.MechanicalConservation.Transfer.actionRecord loss = SFT.Physics.MechanicalEvents.Row.actionRecord step} {frequencyTemperature_1 provenance_1 : SFT.Host.Canonical.Value} :
    Record.mk first last path losses lossBound frequencyTemperature provenance = Record.mk first_1 last_1 path_1 losses_1 lossBound_1 frequencyTemperature_1 provenance_1 ↔ first = first_1 ∧ last = last_1 ∧ path ≍ path_1 ∧ losses = losses_1 ∧ frequencyTemperature = frequencyTemperature_1 ∧ provenance = provenance_1 := by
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


def stateRecord (s : State S T CS) := (s,s.appliedField,momentRows s,walls s,net s)
def history (r : Record S T CS) := (MechanicalEvents.events r.path).map (fun e => (e,stateRecord e.carrier))
def residual (r : Record S T CS) := (r.last.carrier.appliedField,net r.last.carrier)

theorem completeHistoryCount (r : Record S T CS) :
 (history r).length = MechanicalEvents.count r.path+1 :=
 (SFT.Foundation.CommonRefinement.mapLength _ _).trans (MechanicalEvents.completeEventCount _)

theorem completeHistoryEvents (r : Record S T CS) :
 (history r).map Prod.fst = MechanicalEvents.events r.path := by
 unfold history
 generalize MechanicalEvents.events r.path = events
 induction events with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons h) ih

theorem eachHistoryField (r : Record S T CS) (e : MechanicalEvents.Event (State S T CS))
 (held : e ∈ MechanicalEvents.events r.path) :
 (e,stateRecord e.carrier) ∈ history r := SFT.Foundation.Count.TraceDerivation.memMap _ _ _ held

theorem allTransitionSources (r : Record S T CS) :
 (MechanicalEvents.changes r.path).map (fun step => (step.sourceIdentity,step.actionRecord)) = MechanicalEvents.sourceRecords r.path :=
 MechanicalEvents.allSourceRecordsRetained _

theorem lossConserved (r : Record S T CS) :
 MechanicalConservation.outgoingSupport r.losses = MechanicalConservation.incomingSupport r.losses :=
 MechanicalConservation.completeConservation _

theorem everyLossHasActualTransition (r : Record S T CS) (loss : MechanicalConservation.Transfer String Scalar)
 (held : loss ∈ r.losses) : ∃ step ∈ MechanicalEvents.changes r.path,
 loss.sourceIdentity = step.sourceIdentity ∧ loss.actionRecord = step.actionRecord := r.lossBound loss held

theorem fieldAbsentResidual (r : Record S T CS) (absent : r.last.carrier.appliedField = none) :
 residual r = (none,net r.last.carrier) := by unfold residual; rw [absent]

theorem retainedRemanentOrientation (r : Record S T CS) (o : Orientation)
 (x : SFT.Foundation.ExactOperations.PositiveFraction)
 (held : net r.last.carrier = .positive o x) : (residual r).2 = .positive o x := held

theorem actualAppliedFieldOrientation (field : FieldMagnetic.Response S T CS) :
 FieldMagnetic.held field = FieldMagnetic.orientation field.transport := rfl

def record (r : Record S T CS) := (r,history r,MechanicalEvents.changes r.path,r.losses,residual r)

theorem completeInputRetained (r : Record S T CS) : (record r).1 = r := rfl

def records (rs : List (Record S T CS)) := rs.map record

theorem base (r : Record S T CS) : records [r] = [record r] := rfl

theorem successor (rs : List (Record S T CS)) (r : Record S T CS) :
 records (rs++[r]) = records rs++[record r] := by
 induction rs with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih
end SFT.Materials.FunctionalMagnetic
