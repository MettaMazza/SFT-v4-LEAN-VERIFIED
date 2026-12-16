import SFT.Physics.CollectiveFlow
namespace SFT.Physics.CollectiveInviscid
open MechanicalConservation
open SFT.Mathematics.FoldScalar

-- V3 INVISCID distinguishes the normal pressure channel from resolved
-- tangential momentum exchange, while retaining the original records.
set_option genInjectivity false in
inductive Channel where
 | normal (pressure : CollectivePressure.ClosedMagnitude)
 | tangential (momentum : Scalar)

theorem Channel.normal.inj {pressure pressure_1 : SFT.Physics.CollectivePressure.ClosedMagnitude} (h : Channel.normal pressure = Channel.normal pressure_1) :
    pressure = pressure_1 := by
  cases h
  exact rfl

theorem Channel.normal.inj_iff {pressure pressure_1 : SFT.Physics.CollectivePressure.ClosedMagnitude} :
    Channel.normal pressure = Channel.normal pressure_1 ↔ pressure = pressure_1 := by
  constructor
  · exact Channel.normal.inj
  · rintro h0
    cases h0
    rfl

theorem Channel.tangential.inj {momentum momentum_1 : SFT.Mathematics.FoldScalar.Scalar} (h : Channel.tangential momentum = Channel.tangential momentum_1) :
    momentum = momentum_1 := by
  cases h
  exact rfl

theorem Channel.tangential.inj_iff {momentum momentum_1 : SFT.Mathematics.FoldScalar.Scalar} :
    Channel.tangential momentum = Channel.tangential momentum_1 ↔ momentum = momentum_1 := by
  constructor
  · exact Channel.tangential.inj
  · rintro h0
    cases h0
    rfl


def normalOnly : Network String Channel → Bool
 | [] => true
 | row :: rest => match row.carrier with
   | .normal _ => normalOnly rest
   | .tangential _ => false

theorem normalOnlyIff (rows : Network String Channel) :
 normalOnly rows = true ↔ ∀ row, row ∈ rows → ∃ pressure, row.carrier = .normal pressure := by
 induction rows with
 | nil =>
   constructor
   · intro _ row h; cases h
   · intro _; rfl
 | cons first rest ih =>
   cases channel : first.carrier with
   | normal value =>
     constructor
     · intro accepted row member
       have tail : normalOnly rest = true := by
         unfold normalOnly at accepted
         rw [channel] at accepted
         exact accepted
       cases member with
       | head => exact ⟨value,channel⟩
       | tail _ h => exact ih.mp tail row h
     · intro all
       unfold normalOnly
       rw [channel]
       exact ih.mpr (fun row member => all row (List.Mem.tail first member))
   | tangential value =>
     constructor
     · intro accepted
       unfold normalOnly at accepted
       rw [channel] at accepted
       cases accepted
     · intro all
       obtain ⟨pressure,equal⟩ := all first (List.Mem.head rest)
       rw [channel] at equal
       cases equal

set_option genInjectivity false in
structure InviscidFlow where
 flow : CollectiveFlow.Flow Channel
 admitted : normalOnly flow.transfers = true

theorem InviscidFlow.mk.inj {flow : SFT.Physics.CollectiveFlow.Flow Channel} {admitted : normalOnly (SFT.Physics.CollectiveFlow.Flow.transfers flow) = Bool.true} {flow_1 : SFT.Physics.CollectiveFlow.Flow Channel} {admitted_1 : normalOnly (SFT.Physics.CollectiveFlow.Flow.transfers flow_1) = Bool.true} (h : InviscidFlow.mk flow admitted = InviscidFlow.mk flow_1 admitted_1) :
    flow = flow_1 := by
  cases h
  exact rfl

theorem InviscidFlow.mk.inj_iff {flow : SFT.Physics.CollectiveFlow.Flow Channel} {admitted : normalOnly (SFT.Physics.CollectiveFlow.Flow.transfers flow) = Bool.true} {flow_1 : SFT.Physics.CollectiveFlow.Flow Channel} {admitted_1 : normalOnly (SFT.Physics.CollectiveFlow.Flow.transfers flow_1) = Bool.true} :
    InviscidFlow.mk flow admitted = InviscidFlow.mk flow_1 admitted_1 ↔ flow = flow_1 := by
  constructor
  · exact InviscidFlow.mk.inj
  · rintro h0
    cases h0
    rfl


theorem noTangentialTransfer (f : InviscidFlow) (row : Transfer String Channel)
 (member : row ∈ f.flow.transfers) (momentum : Scalar) : row.carrier ≠ .tangential momentum := by
 obtain ⟨pressure,h⟩ := (normalOnlyIff _).mp f.admitted row member
 intro other
 rw [h] at other
 cases other

theorem normalExchangeRemainsAdjacent (f : InviscidFlow) (row : Transfer String Channel)
 (member : row ∈ f.flow.transfers) :
 (row.source,row.destination) ∈ f.flow.cells.graph.edges ∧ ∃ pressure, row.carrier = .normal pressure :=
 ⟨f.flow.adjacent row member,(normalOnlyIff _).mp f.admitted row member⟩

theorem fullCarrierLedgerRetained (f : InviscidFlow) :
 outgoingSupport f.flow.transfers = incomingSupport f.flow.transfers := completeConservation _

set_option genInjectivity false in
structure CellState where
 pressure : CollectivePressure.ClosedMagnitude
 tangentialMotion : Scalar
 sourceIdentity : String

theorem CellState.mk.inj {x0 x1 x2 y0 y1 y2} (h : CellState.mk x0 x1 x2 = CellState.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem CellState.mk.inj_iff {x0 x1 x2 y0 y1 y2} : CellState.mk x0 x1 x2 = CellState.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact CellState.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def updateNormal {State : Type} (cell : CellState)
 (boundary : CollectivePressure.BoundaryRecurrence State) (normalMomentum : Scalar) : CellState :=
 ⟨CollectivePressure.pressure boundary normalMomentum,cell.tangentialMotion,cell.sourceIdentity⟩

theorem tangentLabelRetained {State : Type} (cell : CellState)
 (boundary : CollectivePressure.BoundaryRecurrence State) (normalMomentum : Scalar) :
 (updateNormal cell boundary normalMomentum).tangentialMotion = cell.tangentialMotion := rfl

theorem sourceIdentityRetained {State : Type} (cell : CellState)
 (boundary : CollectivePressure.BoundaryRecurrence State) (normalMomentum : Scalar) :
 (updateNormal cell boundary normalMomentum).sourceIdentity = cell.sourceIdentity := rfl

theorem exactNormalPressure {State : Type} (cell : CellState)
 (boundary : CollectivePressure.BoundaryRecurrence State) (normalMomentum : Scalar) :
 (updateNormal cell boundary normalMomentum).pressure = CollectivePressure.pressure boundary normalMomentum := rfl

theorem normalSuccessor (source destination identity : String) (action : SFT.Host.Canonical.Value)
 (pressure : CollectivePressure.ClosedMagnitude) (rows : Network String Channel) :
 normalOnly (⟨source,destination,.normal pressure,identity,action⟩ :: rows) = normalOnly rows := rfl

theorem tangentialSuccessorRejected (source destination identity : String) (action : SFT.Host.Canonical.Value)
 (momentum : Scalar) (rows : Network String Channel) :
 normalOnly (⟨source,destination,.tangential momentum,identity,action⟩ :: rows) = false := rfl
end SFT.Physics.CollectiveInviscid
