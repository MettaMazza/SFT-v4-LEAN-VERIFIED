import SFT.Chemistry.ReactionIdentity
import SFT.Physics.ThermoHeatWork
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ReactionThermochemistry
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
abbrev PositiveCount := SFT.Physics.CapabilityValues.PositiveCount
set_option genInjectivity false in
structure Raw where
 inputSupport : PositiveCount
 outputSupport : PositiveCount
 orientation : HeldLabel
 conditions : HeldLabel

theorem Raw.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Raw.mk x0 x1 x2 x3 = Raw.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Raw.mk x0 x1 x2 x3 = Raw.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def admit (r : Raw) : Except String Raw :=
 if !(SFT.Host.Text.equal r.orientation.family "energy-transfer-orientation") ||
    !(SFT.Host.Text.equal r.conditions.family "thermochemical-conditions") then
 .error "energy ledger requires held orientation and conditions"
 else .ok r

inductive Side where | system | surroundings
set_option genInjectivity false in
structure Carrier where
 identity : HeldLabel
 sourceIdentity : String
 actionRecord : SFT.Host.Canonical.Value

theorem Carrier.mk.inj {x0 x1 x2 y0 y1 y2} (h : Carrier.mk x0 x1 x2 = Carrier.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Carrier.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Carrier.mk x0 x1 x2 = Carrier.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Carrier.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def transfer (a b : Side) (c : Carrier) : SFT.Physics.MechanicalConservation.Transfer Side HeldLabel :=
 ⟨a,b,c.identity,c.sourceIdentity,c.actionRecord⟩
-- The partition retains occurrences, including repeated equal labels. Its three
-- lists are the retained, absorbed and released portions of the source ledger.
set_option genInjectivity false in
structure Ledger where
 retained : List Carrier
 absorbed : List Carrier
 released : List Carrier

theorem Ledger.mk.inj {x0 x1 x2 y0 y1 y2} (h : Ledger.mk x0 x1 x2 = Ledger.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Ledger.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Ledger.mk x0 x1 x2 = Ledger.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Ledger.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def input (l : Ledger) := l.retained ++ l.released
def output (l : Ledger) := l.retained ++ l.absorbed
def network (l : Ledger) :=
 l.retained.map (transfer .system .system) ++
 l.absorbed.map (transfer .surroundings .system) ++
 l.released.map (transfer .system .surroundings)

set_option genInjectivity false in
structure Record where
 raw : Raw
 accepted : admit raw=.ok raw
 reaction : ReactionIdentity.Reaction
 ledger : Ledger
 completeInput : raw.inputSupport.value=(input ledger).length
 completeOutput : raw.outputSupport.value=(output ledger).length
 phase : HeldLabel
 reference : HeldLabel

theorem Record.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {reaction : SFT.Chemistry.ReactionIdentity.Reaction} {ledger : Ledger} {completeInput : SFT.Physics.CapabilityValues.PositiveCount.value (Raw.inputSupport raw) = List.length (input ledger)} {completeOutput : SFT.Physics.CapabilityValues.PositiveCount.value (Raw.outputSupport raw) = List.length (output ledger)} {phase reference : HeldLabel} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {reaction_1 : SFT.Chemistry.ReactionIdentity.Reaction} {ledger_1 : Ledger} {completeInput_1 : SFT.Physics.CapabilityValues.PositiveCount.value (Raw.inputSupport raw_1) = List.length (input ledger_1)} {completeOutput_1 : SFT.Physics.CapabilityValues.PositiveCount.value (Raw.outputSupport raw_1) = List.length (output ledger_1)} {phase_1 reference_1 : HeldLabel} (h : Record.mk raw accepted reaction ledger completeInput completeOutput phase reference = Record.mk raw_1 accepted_1 reaction_1 ledger_1 completeInput_1 completeOutput_1 phase_1 reference_1) :
    raw = raw_1 ∧ reaction = reaction_1 ∧ ledger = ledger_1 ∧ phase = phase_1 ∧ reference = reference_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {reaction : SFT.Chemistry.ReactionIdentity.Reaction} {ledger : Ledger} {completeInput : SFT.Physics.CapabilityValues.PositiveCount.value (Raw.inputSupport raw) = List.length (input ledger)} {completeOutput : SFT.Physics.CapabilityValues.PositiveCount.value (Raw.outputSupport raw) = List.length (output ledger)} {phase reference : HeldLabel} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {reaction_1 : SFT.Chemistry.ReactionIdentity.Reaction} {ledger_1 : Ledger} {completeInput_1 : SFT.Physics.CapabilityValues.PositiveCount.value (Raw.inputSupport raw_1) = List.length (input ledger_1)} {completeOutput_1 : SFT.Physics.CapabilityValues.PositiveCount.value (Raw.outputSupport raw_1) = List.length (output ledger_1)} {phase_1 reference_1 : HeldLabel} :
    Record.mk raw accepted reaction ledger completeInput completeOutput phase reference = Record.mk raw_1 accepted_1 reaction_1 ledger_1 completeInput_1 completeOutput_1 phase_1 reference_1 ↔ raw = raw_1 ∧ reaction = reaction_1 ∧ ledger = ledger_1 ∧ phase = phase_1 ∧ reference = reference_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


theorem completeEnergyProvenance (l : Ledger) :
 SFT.Physics.MechanicalConservation.outgoingSupport (network l)=
 SFT.Physics.MechanicalConservation.incomingSupport (network l) :=
 SFT.Physics.MechanicalConservation.completeConservation _

theorem everyEnergyOccurrenceRetained (l : Ledger) :
 SFT.Physics.MechanicalConservation.outgoingSupport (network l)=
 (network l).map SFT.Physics.MechanicalConservation.Transfer.carrier :=
 SFT.Physics.MechanicalConservation.eachDepartureRetainsCarrier _

theorem absorbedEndpoints (c : Carrier) :
 (transfer .surroundings .system c).source=Side.surroundings ∧
 (transfer .surroundings .system c).destination=Side.system := ⟨rfl,rfl⟩
theorem releasedEndpoints (c : Carrier) :
 (transfer .system .surroundings c).source=Side.system ∧
 (transfer .system .surroundings c).destination=Side.surroundings := ⟨rfl,rfl⟩
theorem pairedTransferIdentity (a b : Side) (c : Carrier) :
 (transfer a b c).carrier=c.identity ∧ (transfer a b c).sourceIdentity=c.sourceIdentity ∧
 (transfer a b c).actionRecord=c.actionRecord := ⟨rfl,rfl,rfl⟩

theorem systemSurroundingsBalance (l : Ledger) :
 (output l).length+l.released.length=(input l).length+l.absorbed.length := by
 unfold output input
 rw [SFT.Foundation.CommonRefinement.appendLength,SFT.Foundation.CommonRefinement.appendLength]
 exact Nat.add_right_comm _ _ _

theorem completeReactionEnergyBalance (r : Record) :
 r.raw.outputSupport.value+r.ledger.released.length=
 r.raw.inputSupport.value+r.ledger.absorbed.length := by
 rw [r.completeInput,r.completeOutput]
 exact systemSurroundingsBalance _

-- Products-minus-reactants is represented by positive support and an
-- orientation; the equation retains both directions without signed energy.
theorem releasedOnly (r : Record) (noneAbsorbed : r.ledger.absorbed=[]) :
 r.raw.outputSupport.value+r.ledger.released.length=r.raw.inputSupport.value := by
 have h := completeReactionEnergyBalance r
 rw [noneAbsorbed] at h
 exact h

theorem absorbedOnly (r : Record) (noneReleased : r.ledger.released=[]) :
 r.raw.outputSupport.value=r.raw.inputSupport.value+r.ledger.absorbed.length := by
 have h := completeReactionEnergyBalance r
 rw [noneReleased] at h
 exact h

theorem reactionCarriersConserved (r : Record) :
 (SFT.Physics.MatterConservedLabels.destinations (ReactionIdentity.flows r.reaction.placements)).map Prod.fst=
 r.reaction.trace.raw.conservedCarriers := ReactionIdentity.everyCarrierReachesOutput _

def appendReleased (l : Ledger) (c : Carrier) : Ledger :=
 { l with released := l.released++[c] }
def appendAbsorbed (l : Ledger) (c : Carrier) : Ledger :=
 { l with absorbed := l.absorbed++[c] }

theorem releasedSuccessorInput (l : Ledger) (c : Carrier) :
 input (appendReleased l c)=input l++[c] := by
 unfold input appendReleased
 exact (SFT.Mathematics.ExactTraceArithmetic.appendAssociative _ _ _).symm

theorem releasedSuccessorOutput (l : Ledger) (c : Carrier) :
 output (appendReleased l c)=output l := rfl

theorem absorbedSuccessorOutput (l : Ledger) (c : Carrier) :
 output (appendAbsorbed l c)=output l++[c] := by
 unfold output appendAbsorbed
 exact (SFT.Mathematics.ExactTraceArithmetic.appendAssociative _ _ _).symm

theorem absorbedSuccessorInput (l : Ledger) (c : Carrier) :
 input (appendAbsorbed l c)=input l := rfl

theorem releasedSuccessorCloses (l : Ledger) (c : Carrier) :
 (output (appendReleased l c)).length+(appendReleased l c).released.length=
 (input (appendReleased l c)).length+(appendReleased l c).absorbed.length := systemSurroundingsBalance _
theorem absorbedSuccessorCloses (l : Ledger) (c : Carrier) :
 (output (appendAbsorbed l c)).length+(appendAbsorbed l c).released.length=
 (input (appendAbsorbed l c)).length+(appendAbsorbed l c).absorbed.length := systemSurroundingsBalance _

def history (records : List Record) := records.map fun r =>
 (r.reaction.trace,r.raw,r.phase,r.reference,r.ledger)
theorem base (r : Record) : history [r]=[(r.reaction.trace,r.raw,r.phase,r.reference,r.ledger)] := rfl
theorem successorRetainsFullRecord (rs : List Record) (r : Record) :
 history (rs++[r])=history rs++[(r.reaction.trace,r.raw,r.phase,r.reference,r.ledger)] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

def originalRaw : Raw := ⟨⟨3,by decide⟩,⟨2,by decide⟩,
 ⟨"energy-transfer-orientation","released",rfl,rfl⟩,
 ⟨"thermochemical-conditions","state-one",rfl,rfl⟩⟩
theorem originalAdmitted : admit originalRaw=.ok originalRaw := rfl
end SFT.Chemistry.ReactionThermochemistry
