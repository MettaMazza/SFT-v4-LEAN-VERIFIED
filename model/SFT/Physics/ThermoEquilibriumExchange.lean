import SFT.Physics.ThermoEquilibrium
namespace SFT.Physics.ThermoEquilibriumExchange
open ThermoTemperature ThermoEquilibrium

set_option genInjectivity false in
structure Exchange {Part Support State ClockState Clock : Type}
    (reference : Transition Part Support State ClockState Clock) (Node Carrier : Type) where
  before : CoupledState reference
  after : CoupledState reference
  transfer : MechanicalConservation.Transfer Node Carrier

theorem _root_.SFT.Physics.ThermoEquilibriumExchange.Exchange.mk.inj : ∀ {Part Support State ClockState Clock : Type}
  {reference : SFT.Physics.ThermoTemperature.Transition Part Support State ClockState Clock} {Node Carrier : Type}
  {before after : SFT.Physics.ThermoEquilibrium.CoupledState reference}
  {transfer : SFT.Physics.MechanicalConservation.Transfer Node Carrier}
  {before_1 after_1 : SFT.Physics.ThermoEquilibrium.CoupledState reference}
  {transfer_1 : SFT.Physics.MechanicalConservation.Transfer Node Carrier},
  SFT.Physics.ThermoEquilibriumExchange.Exchange.mk before after transfer =
      SFT.Physics.ThermoEquilibriumExchange.Exchange.mk before_1 after_1 transfer_1 →
    before = before_1 ∧ after = after_1 ∧ transfer = transfer_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.ThermoEquilibriumExchange.Exchange.mk.inj_iff : ∀ {Part Support State ClockState Clock : Type}
  {reference : SFT.Physics.ThermoTemperature.Transition Part Support State ClockState Clock} {Node Carrier : Type}
  (before after : SFT.Physics.ThermoEquilibrium.CoupledState reference)
  (transfer : SFT.Physics.MechanicalConservation.Transfer Node Carrier)
  (before_1 after_1 : SFT.Physics.ThermoEquilibrium.CoupledState reference)
  (transfer_1 : SFT.Physics.MechanicalConservation.Transfer Node Carrier),
  SFT.Physics.ThermoEquilibriumExchange.Exchange.mk before after transfer =
      SFT.Physics.ThermoEquilibriumExchange.Exchange.mk before_1 after_1 transfer_1 ↔
    before = before_1 ∧ after = after_1 ∧ transfer = transfer_1 := by
  intros
  constructor
  · exact SFT.Physics.ThermoEquilibriumExchange.Exchange.mk.inj
  · rintro ⟨rfl, rfl, rfl⟩
    rfl

variable {Part Support State ClockState Clock Node Carrier : Type}
variable {reference : Transition Part Support State ClockState Clock}

def records (e : Exchange reference Node Carrier) := exchanges e.transfer

def equilibrated (e : Exchange reference Node Carrier) : Prop := sameEquilibrium e.before e.after

theorem sourceCriterion (e : Exchange reference Node Carrier) :
    equilibrated e ↔
      classView e.before.left.after = classView e.after.left.after ∧
      classView e.before.right.after = classView e.after.right.after ∧
      e.before.commonReading = e.after.commonReading := precisePreservation e.before e.after

def reverse (e : Exchange reference Node Carrier) : Exchange reference Node Carrier :=
  ⟨e.after,e.before,reciprocal e.transfer⟩

theorem reversalPreservesEquilibrium (e : Exchange reference Node Carrier) (h : equilibrated e) :
    equilibrated (reverse e) := symmetric e.before e.after h

theorem reversalReconstructs (e : Exchange reference Node Carrier) : reverse (reverse e) = e := rfl

theorem fullReciprocalAccounting (e : Exchange reference Node Carrier) :
    MechanicalConservation.outgoingSupport (records e) = MechanicalConservation.incomingSupport (records e) :=
  reciprocalAccountingClosed e.transfer

theorem transferIdentityRetained (e : Exchange reference Node Carrier) :
    (records e).map MechanicalConservation.Transfer.sourceIdentity =
      [e.transfer.sourceIdentity,e.transfer.sourceIdentity] := rfl
end SFT.Physics.ThermoEquilibriumExchange
