import SFT.Physics.WaveResonance
import SFT.Physics.FieldActionReaction
namespace SFT.Physics.WaveEnergyMomentum

set_option genInjectivity false in
structure Transport (Part Support State ClockState Clock Cell : Type) where
  carrier : FieldRadiation.Carrier Part Support State ClockState Clock
  start : MechanicalEvents.Event Cell
  adjacent : MechanicalEvents.Event Cell → MechanicalEvents.Event Cell → Prop
  arrival : FieldLocality.Arrival adjacent start
  held : MechanicalLocation.Held
  momentumHeld : MechanicalMomentum.orientation carrier.momentum = held
  actionRecord : SFT.Host.Canonical.Value

theorem Transport.mk.inj {Part Support State ClockState Clock Cell : Type} {carrier : SFT.Physics.FieldRadiation.Carrier Part Support State ClockState Clock} {start : SFT.Physics.MechanicalEvents.Event Cell} {adjacent : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrival : SFT.Physics.FieldLocality.Arrival adjacent start} {held : SFT.Physics.MechanicalLocation.Held} {momentumHeld : SFT.Physics.MechanicalMomentum.orientation (SFT.Physics.FieldRadiation.Carrier.momentum carrier) = held} {actionRecord : SFT.Host.Canonical.Value} {carrier_1 : SFT.Physics.FieldRadiation.Carrier Part Support State ClockState Clock} {start_1 : SFT.Physics.MechanicalEvents.Event Cell} {adjacent_1 : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrival_1 : SFT.Physics.FieldLocality.Arrival adjacent_1 start_1} {held_1 : SFT.Physics.MechanicalLocation.Held} {momentumHeld_1 : SFT.Physics.MechanicalMomentum.orientation (SFT.Physics.FieldRadiation.Carrier.momentum carrier_1) = held_1} {actionRecord_1 : SFT.Host.Canonical.Value} (h : Transport.mk carrier start adjacent arrival held momentumHeld actionRecord = Transport.mk carrier_1 start_1 adjacent_1 arrival_1 held_1 momentumHeld_1 actionRecord_1) :
    carrier = carrier_1 ∧ start = start_1 ∧ adjacent = adjacent_1 ∧ arrival ≍ arrival_1 ∧ held = held_1 ∧ actionRecord = actionRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, rfl, rfl⟩

theorem Transport.mk.inj_iff {Part Support State ClockState Clock Cell : Type} {carrier : SFT.Physics.FieldRadiation.Carrier Part Support State ClockState Clock} {start : SFT.Physics.MechanicalEvents.Event Cell} {adjacent : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrival : SFT.Physics.FieldLocality.Arrival adjacent start} {held : SFT.Physics.MechanicalLocation.Held} {momentumHeld : SFT.Physics.MechanicalMomentum.orientation (SFT.Physics.FieldRadiation.Carrier.momentum carrier) = held} {actionRecord : SFT.Host.Canonical.Value} {carrier_1 : SFT.Physics.FieldRadiation.Carrier Part Support State ClockState Clock} {start_1 : SFT.Physics.MechanicalEvents.Event Cell} {adjacent_1 : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrival_1 : SFT.Physics.FieldLocality.Arrival adjacent_1 start_1} {held_1 : SFT.Physics.MechanicalLocation.Held} {momentumHeld_1 : SFT.Physics.MechanicalMomentum.orientation (SFT.Physics.FieldRadiation.Carrier.momentum carrier_1) = held_1} {actionRecord_1 : SFT.Host.Canonical.Value} :
    Transport.mk carrier start adjacent arrival held momentumHeld actionRecord = Transport.mk carrier_1 start_1 adjacent_1 arrival_1 held_1 momentumHeld_1 actionRecord_1 ↔ carrier = carrier_1 ∧ start = start_1 ∧ adjacent = adjacent_1 ∧ arrival ≍ arrival_1 ∧ held = held_1 ∧ actionRecord = actionRecord_1 := by
  constructor
  · exact Transport.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


variable {Part Support State ClockState Clock Cell : Type}

def transfer (t : Transport Part Support State ClockState Clock Cell) :=
  (⟨t.start,t.arrival.destination,t.carrier,t.carrier.sourceIdentity,t.actionRecord⟩ :
    MechanicalConservation.Transfer (MechanicalEvents.Event Cell) (FieldRadiation.Carrier Part Support State ClockState Clock))

def sourceLoss (t : Transport Part Support State ClockState Clock Cell) := FieldActionReaction.sourceLoss (transfer t)
def remoteGain (t : Transport Part Support State ClockState Clock Cell) := FieldActionReaction.recipientGain (transfer t)

def pathRecords (t : Transport Part Support State ClockState Clock Cell) :=
  (MechanicalEvents.changes (FieldLocality.trace t.arrival.propagation)).map (fun row => (row,t.carrier,t.held))

theorem sameEnergyAtBothEnds (t : Transport Part Support State ClockState Clock Cell) :
    (sourceLoss t).carrier.energy = (remoteGain t).carrier.energy := rfl

theorem sameWorkAtBothEnds (t : Transport Part Support State ClockState Clock Cell) :
    MechanicalWorkEnergy.value (sourceLoss t).carrier.energy = MechanicalWorkEnergy.value (remoteGain t).carrier.energy := rfl

theorem sameMomentumAtBothEnds (t : Transport Part Support State ClockState Clock Cell) :
    (sourceLoss t).carrier.momentum = (remoteGain t).carrier.momentum := rfl

theorem heldMomentumAtResponse (t : Transport Part Support State ClockState Clock Cell) :
    MechanicalMomentum.orientation (remoteGain t).carrier.momentum = t.held := t.momentumHeld

theorem completePathRecovered (t : Transport Part Support State ClockState Clock Cell) :
    (pathRecords t).map Prod.fst = MechanicalEvents.changes (FieldLocality.trace t.arrival.propagation) := by
  have all (rows : List (MechanicalEvents.Row Cell)) :
      (rows.map (fun row => (row,t.carrier,t.held))).map Prod.fst = rows := by
    induction rows with
    | nil => rfl
    | cons row rest ih => exact congrArg (List.cons row) ih
  exact all _

theorem eachPathRecordRetainsCarrier (t : Transport Part Support State ClockState Clock Cell) :
    ∀ row ∈ pathRecords t, row.2.1 = t.carrier ∧ row.2.2 = t.held := by
  intro row member
  obtain ⟨original,_,eq⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ member
  cases eq
  exact ⟨rfl,rfl⟩

theorem eachPathTransitionCausal (t : Transport Part Support State ClockState Clock Cell) :
    ∀ row ∈ MechanicalEvents.changes (FieldLocality.trace t.arrival.propagation), t.adjacent row.before row.after :=
  FieldLocality.everyTransitionAdjacent _

theorem sourceResponseAccountingOpposed (t : Transport Part Support State ClockState Clock Cell) :
    (remoteGain t).held = MechanicalLocation.opposite (sourceLoss t).held := rfl

theorem completeNetworkConservation (ts : List (Transport Part Support State ClockState Clock Cell)) :
    MechanicalConservation.outgoingSupport (ts.map transfer) = MechanicalConservation.incomingSupport (ts.map transfer) :=
  MechanicalConservation.completeConservation _
end SFT.Physics.WaveEnergyMomentum
