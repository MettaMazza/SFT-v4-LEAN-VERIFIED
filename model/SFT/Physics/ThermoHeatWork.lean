import SFT.Physics.ThermoEquilibriumExchange
import SFT.InformationScience.ConservationReverse
namespace SFT.Physics.ThermoHeatWork
open SFT.InformationScience SFT.Mathematics.ProbabilityObservations
open SFT.Mathematics.GeometryTopology

-- HEAT_WORK uses the inherited closed/retained observation distinction.
-- The complete energy-transfer network is retained independently of which
-- of its source labels the receiving observation resolves.
set_option genInjectivity false in
structure ObservedTransfers (Node Carrier : Type) where
  network : MechanicalConservation.Network Node Carrier
  sourceSupport : List String
  receiver : Observation
  valid : ConservationLedger.validateTransformation sourceSupport receiver = .ok receiver
  sourceLabelsPresent : ∀ t, t ∈ network → t.sourceIdentity ∈ sourceSupport

theorem _root_.SFT.Physics.ThermoHeatWork.ObservedTransfers.mk.inj : ∀ {Node Carrier : Type} {network : SFT.Physics.MechanicalConservation.Network Node Carrier}
  {sourceSupport : List String} {receiver : SFT.Mathematics.ProbabilityObservations.Observation}
  {valid : SFT.InformationScience.ConservationLedger.validateTransformation sourceSupport receiver = Except.ok receiver}
  {sourceLabelsPresent :
    ∀ (t : SFT.Physics.MechanicalConservation.Transfer Node Carrier),
      t ∈ network → SFT.Physics.MechanicalConservation.Transfer.sourceIdentity t ∈ sourceSupport}
  {network_1 : SFT.Physics.MechanicalConservation.Network Node Carrier} {sourceSupport_1 : List String}
  {receiver_1 : SFT.Mathematics.ProbabilityObservations.Observation}
  {valid_1 :
    SFT.InformationScience.ConservationLedger.validateTransformation sourceSupport_1 receiver_1 = Except.ok receiver_1}
  {sourceLabelsPresent_1 :
    ∀ (t : SFT.Physics.MechanicalConservation.Transfer Node Carrier),
      t ∈ network_1 → SFT.Physics.MechanicalConservation.Transfer.sourceIdentity t ∈ sourceSupport_1},
  SFT.Physics.ThermoHeatWork.ObservedTransfers.mk network sourceSupport receiver valid sourceLabelsPresent =
      SFT.Physics.ThermoHeatWork.ObservedTransfers.mk network_1 sourceSupport_1 receiver_1 valid_1
        sourceLabelsPresent_1 →
    network = network_1 ∧ sourceSupport = sourceSupport_1 ∧ receiver = receiver_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.ThermoHeatWork.ObservedTransfers.mk.inj_iff : ∀ {Node Carrier : Type} (network : SFT.Physics.MechanicalConservation.Network Node Carrier)
  (sourceSupport : List String) (receiver : SFT.Mathematics.ProbabilityObservations.Observation)
  (valid : SFT.InformationScience.ConservationLedger.validateTransformation sourceSupport receiver = Except.ok receiver)
  (sourceLabelsPresent :
    ∀ (t : SFT.Physics.MechanicalConservation.Transfer Node Carrier),
      t ∈ network → SFT.Physics.MechanicalConservation.Transfer.sourceIdentity t ∈ sourceSupport)
  (network_1 : SFT.Physics.MechanicalConservation.Network Node Carrier) (sourceSupport_1 : List String)
  (receiver_1 : SFT.Mathematics.ProbabilityObservations.Observation)
  (valid_1 :
    SFT.InformationScience.ConservationLedger.validateTransformation sourceSupport_1 receiver_1 = Except.ok receiver_1)
  (sourceLabelsPresent_1 :
    ∀ (t : SFT.Physics.MechanicalConservation.Transfer Node Carrier),
      t ∈ network_1 → SFT.Physics.MechanicalConservation.Transfer.sourceIdentity t ∈ sourceSupport_1),
  SFT.Physics.ThermoHeatWork.ObservedTransfers.mk network sourceSupport receiver valid sourceLabelsPresent =
      SFT.Physics.ThermoHeatWork.ObservedTransfers.mk network_1 sourceSupport_1 receiver_1 valid_1
        sourceLabelsPresent_1 ↔
    network = network_1 ∧ sourceSupport = sourceSupport_1 ∧ receiver = receiver_1 := by
  intros
  constructor
  · exact SFT.Physics.ThermoHeatWork.ObservedTransfers.mk.inj
  · rintro ⟨rfl, rfl, rfl⟩
    rfl

variable {Node Carrier : Type}

def closedLabels (o : ObservedTransfers Node Carrier) := ConservationLedger.closed o.sourceSupport o.receiver
def heldLabels (o : ObservedTransfers Node Carrier) := ConservationLedger.retained o.sourceSupport o.receiver

inductive LabelClass where | closed | held

def classify (o : ObservedTransfers Node Carrier) (pair : String × String) : LabelClass :=
  if image o.receiver pair.1 = image o.receiver pair.2 then .closed else .held

theorem closedMeaning (o : ObservedTransfers Node Carrier) (pair : String × String) :
    pair ∈ closedLabels o ↔ pair ∈ EncodingLoss.sourcePairs o.sourceSupport ∧
      image o.receiver pair.1 = image o.receiver pair.2 := ConservationLedger.closedMeaning _ _ _

theorem heldMeaning (o : ObservedTransfers Node Carrier) (pair : String × String) :
    pair ∈ heldLabels o ↔ pair ∈ EncodingLoss.sourcePairs o.sourceSupport ∧
      image o.receiver pair.1 ≠ image o.receiver pair.2 := ConservationLedger.retainedMeaning _ _ _

theorem completeClassification (o : ObservedTransfers Node Carrier) (pair : String × String)
    (member : pair ∈ EncodingLoss.sourcePairs o.sourceSupport) :
    pair ∈ heldLabels o ∨ pair ∈ closedLabels o := ConservationLedger.pairExhaustion _ _ _ member

theorem classesDisjoint (o : ObservedTransfers Node Carrier) (pair : String × String)
    (held : pair ∈ heldLabels o) (closed : pair ∈ closedLabels o) : False :=
  ConservationLedger.pairDisjoint _ _ _ held closed

theorem heatLabelClosedInReceiver (o : ObservedTransfers Node Carrier) (pair : String × String)
    (closed : pair ∈ closedLabels o) :
    ∃ label, pair.1 ∈ fibre o.sourceSupport o.receiver label ∧ pair.2 ∈ fibre o.sourceSupport o.receiver label :=
  ConservationLedger.closedFibre _ _ _ o.valid closed

theorem workLabelRemainsDistinguishable (o : ObservedTransfers Node Carrier) (pair : String × String)
    (held : pair ∈ heldLabels o) : image o.receiver pair.1 ≠ image o.receiver pair.2 :=
  ((heldMeaning o pair).mp held).2

theorem closedLabelNotReconstructible (o : ObservedTransfers Node Carrier) (pair : String × String)
    (closed : pair ∈ closedLabels o) (different : pair.1 ≠ pair.2)
    (decode : Option String → String)
    (left : decode (image o.receiver pair.1) = pair.1)
    (right : decode (image o.receiver pair.2) = pair.2) : False :=
  different (left.symm.trans ((congrArg decode ((closedMeaning o pair).mp closed).2).trans right))

theorem completeEnergyProvenance (o : ObservedTransfers Node Carrier) :
    MechanicalConservation.outgoingSupport o.network = MechanicalConservation.incomingSupport o.network :=
  MechanicalConservation.completeConservation _

theorem everyOriginalCarrierRetained (o : ObservedTransfers Node Carrier) :
    MechanicalConservation.outgoingSupport o.network = o.network.map MechanicalConservation.Transfer.carrier :=
  MechanicalConservation.eachDepartureRetainsCarrier _
end SFT.Physics.ThermoHeatWork
