import SFT.Chemistry.ReactionThermochemistry
import SFT.Chemistry.ReactionMechanism
import SFT.Chemistry.MolecularCarrier
namespace SFT.Chemistry.Photochemistry
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
set_option genInjectivity false in
structure Raw where
 photon : HeldLabel
 ground : String
 excited : String
 channel : String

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
 if !(SFT.Host.Text.equal r.photon.family "photon-carrier") ||
 !([r.ground,r.excited,r.channel].all SourceText.nonblank) || decide (r.ground=r.excited) then
 .error "photochemical witness is invalid" else .ok r

set_option genInjectivity false in
structure Channel where
 identity : String
 named : SourceText.nonblank identity=true
 endpoint : String
 path : ReactionMechanism.Mechanism
 starts : String
 chain : ReactionMechanism.Chain starts endpoint path.raw.steps
 energy : ReactionThermochemistry.Record
 reactionBinding : energy.reaction.trace=path.raw.overall

theorem Channel.mk.inj {identity : String} {named : SFT.Chemistry.SourceText.nonblank identity = Bool.true} {endpoint : String} {path : SFT.Chemistry.ReactionMechanism.Mechanism} {starts : String} {chain : SFT.Chemistry.ReactionMechanism.Chain starts endpoint (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw path))} {energy : SFT.Chemistry.ReactionThermochemistry.Record} {reactionBinding : SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionThermochemistry.Record.reaction energy) = SFT.Chemistry.ReactionMechanism.Raw.overall (SFT.Chemistry.ReactionMechanism.Mechanism.raw path)} {identity_1 : String} {named_1 : SFT.Chemistry.SourceText.nonblank identity_1 = Bool.true} {endpoint_1 : String} {path_1 : SFT.Chemistry.ReactionMechanism.Mechanism} {starts_1 : String} {chain_1 : SFT.Chemistry.ReactionMechanism.Chain starts_1 endpoint_1 (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw path_1))} {energy_1 : SFT.Chemistry.ReactionThermochemistry.Record} {reactionBinding_1 : SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionThermochemistry.Record.reaction energy_1) = SFT.Chemistry.ReactionMechanism.Raw.overall (SFT.Chemistry.ReactionMechanism.Mechanism.raw path_1)} (h : Channel.mk identity named endpoint path starts chain energy reactionBinding = Channel.mk identity_1 named_1 endpoint_1 path_1 starts_1 chain_1 energy_1 reactionBinding_1) :
    identity = identity_1 ∧ endpoint = endpoint_1 ∧ path = path_1 ∧ starts = starts_1 ∧ energy = energy_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Channel.mk.inj_iff {identity : String} {named : SFT.Chemistry.SourceText.nonblank identity = Bool.true} {endpoint : String} {path : SFT.Chemistry.ReactionMechanism.Mechanism} {starts : String} {chain : SFT.Chemistry.ReactionMechanism.Chain starts endpoint (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw path))} {energy : SFT.Chemistry.ReactionThermochemistry.Record} {reactionBinding : SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionThermochemistry.Record.reaction energy) = SFT.Chemistry.ReactionMechanism.Raw.overall (SFT.Chemistry.ReactionMechanism.Mechanism.raw path)} {identity_1 : String} {named_1 : SFT.Chemistry.SourceText.nonblank identity_1 = Bool.true} {endpoint_1 : String} {path_1 : SFT.Chemistry.ReactionMechanism.Mechanism} {starts_1 : String} {chain_1 : SFT.Chemistry.ReactionMechanism.Chain starts_1 endpoint_1 (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw path_1))} {energy_1 : SFT.Chemistry.ReactionThermochemistry.Record} {reactionBinding_1 : SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionThermochemistry.Record.reaction energy_1) = SFT.Chemistry.ReactionMechanism.Raw.overall (SFT.Chemistry.ReactionMechanism.Mechanism.raw path_1)} :
    Channel.mk identity named endpoint path starts chain energy reactionBinding = Channel.mk identity_1 named_1 endpoint_1 path_1 starts_1 chain_1 energy_1 reactionBinding_1 ↔ identity = identity_1 ∧ endpoint = endpoint_1 ∧ path = path_1 ∧ starts = starts_1 ∧ energy = energy_1 := by
  constructor
  · exact Channel.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


set_option genInjectivity false in
structure Event where
 raw : Raw
 accepted : admit raw=.ok raw
 molecule : MolecularCarrier.Carrier
 moleculeIdentity : String
 namedMolecule : SourceText.nonblank moleculeIdentity=true
 photonEnergy : ReactionThermochemistry.Carrier
 photonBinding : photonEnergy.identity=raw.photon
 excitationStep : ReactionMechanism.Step
 groundBinding : excitationStep.raw.inputState=raw.ground
 excitedBinding : excitationStep.raw.outputState=raw.excited
 excitationLedger : ReactionThermochemistry.Ledger
 oneAbsorbed : excitationLedger.absorbed=[photonEnergy]
 generated : List Channel
 selected : Channel
 selectedHeld : selected∈generated
 selectedIdentity : selected.identity=raw.channel
 accessible : ∀ c∈generated, c.starts=raw.excited
 energyContinuity : ∀ c∈generated, ReactionThermochemistry.input c.energy.ledger=
  ReactionThermochemistry.output excitationLedger

theorem Event.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {molecule : SFT.Chemistry.MolecularCarrier.Carrier} {moleculeIdentity : String} {namedMolecule : SFT.Chemistry.SourceText.nonblank moleculeIdentity = Bool.true} {photonEnergy : SFT.Chemistry.ReactionThermochemistry.Carrier} {photonBinding : SFT.Chemistry.ReactionThermochemistry.Carrier.identity photonEnergy = Raw.photon raw} {excitationStep : SFT.Chemistry.ReactionMechanism.Step} {groundBinding : SFT.Chemistry.ReactionMechanism.RawStep.inputState (SFT.Chemistry.ReactionMechanism.Step.raw excitationStep) = Raw.ground raw} {excitedBinding : SFT.Chemistry.ReactionMechanism.RawStep.outputState (SFT.Chemistry.ReactionMechanism.Step.raw excitationStep) = Raw.excited raw} {excitationLedger : SFT.Chemistry.ReactionThermochemistry.Ledger} {oneAbsorbed : SFT.Chemistry.ReactionThermochemistry.Ledger.absorbed excitationLedger = [photonEnergy]} {generated : List Channel} {selected : Channel} {selectedHeld : selected ∈ generated} {selectedIdentity : Channel.identity selected = Raw.channel raw} {accessible : ∀ (c : Channel), c ∈ generated → Channel.starts c = Raw.excited raw} {energyContinuity : ∀ (c : Channel), c ∈ generated → SFT.Chemistry.ReactionThermochemistry.input (SFT.Chemistry.ReactionThermochemistry.Record.ledger (Channel.energy c)) = SFT.Chemistry.ReactionThermochemistry.output excitationLedger} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {molecule_1 : SFT.Chemistry.MolecularCarrier.Carrier} {moleculeIdentity_1 : String} {namedMolecule_1 : SFT.Chemistry.SourceText.nonblank moleculeIdentity_1 = Bool.true} {photonEnergy_1 : SFT.Chemistry.ReactionThermochemistry.Carrier} {photonBinding_1 : SFT.Chemistry.ReactionThermochemistry.Carrier.identity photonEnergy_1 = Raw.photon raw_1} {excitationStep_1 : SFT.Chemistry.ReactionMechanism.Step} {groundBinding_1 : SFT.Chemistry.ReactionMechanism.RawStep.inputState (SFT.Chemistry.ReactionMechanism.Step.raw excitationStep_1) = Raw.ground raw_1} {excitedBinding_1 : SFT.Chemistry.ReactionMechanism.RawStep.outputState (SFT.Chemistry.ReactionMechanism.Step.raw excitationStep_1) = Raw.excited raw_1} {excitationLedger_1 : SFT.Chemistry.ReactionThermochemistry.Ledger} {oneAbsorbed_1 : SFT.Chemistry.ReactionThermochemistry.Ledger.absorbed excitationLedger_1 = [photonEnergy_1]} {generated_1 : List Channel} {selected_1 : Channel} {selectedHeld_1 : selected_1 ∈ generated_1} {selectedIdentity_1 : Channel.identity selected_1 = Raw.channel raw_1} {accessible_1 : ∀ (c : Channel), c ∈ generated_1 → Channel.starts c = Raw.excited raw_1} {energyContinuity_1 : ∀ (c : Channel), c ∈ generated_1 → SFT.Chemistry.ReactionThermochemistry.input (SFT.Chemistry.ReactionThermochemistry.Record.ledger (Channel.energy c)) = SFT.Chemistry.ReactionThermochemistry.output excitationLedger_1} (h : Event.mk raw accepted molecule moleculeIdentity namedMolecule photonEnergy photonBinding excitationStep groundBinding excitedBinding excitationLedger oneAbsorbed generated selected selectedHeld selectedIdentity accessible energyContinuity = Event.mk raw_1 accepted_1 molecule_1 moleculeIdentity_1 namedMolecule_1 photonEnergy_1 photonBinding_1 excitationStep_1 groundBinding_1 excitedBinding_1 excitationLedger_1 oneAbsorbed_1 generated_1 selected_1 selectedHeld_1 selectedIdentity_1 accessible_1 energyContinuity_1) :
    raw = raw_1 ∧ molecule = molecule_1 ∧ moleculeIdentity = moleculeIdentity_1 ∧ photonEnergy = photonEnergy_1 ∧ excitationStep = excitationStep_1 ∧ excitationLedger = excitationLedger_1 ∧ generated = generated_1 ∧ selected = selected_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Event.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {molecule : SFT.Chemistry.MolecularCarrier.Carrier} {moleculeIdentity : String} {namedMolecule : SFT.Chemistry.SourceText.nonblank moleculeIdentity = Bool.true} {photonEnergy : SFT.Chemistry.ReactionThermochemistry.Carrier} {photonBinding : SFT.Chemistry.ReactionThermochemistry.Carrier.identity photonEnergy = Raw.photon raw} {excitationStep : SFT.Chemistry.ReactionMechanism.Step} {groundBinding : SFT.Chemistry.ReactionMechanism.RawStep.inputState (SFT.Chemistry.ReactionMechanism.Step.raw excitationStep) = Raw.ground raw} {excitedBinding : SFT.Chemistry.ReactionMechanism.RawStep.outputState (SFT.Chemistry.ReactionMechanism.Step.raw excitationStep) = Raw.excited raw} {excitationLedger : SFT.Chemistry.ReactionThermochemistry.Ledger} {oneAbsorbed : SFT.Chemistry.ReactionThermochemistry.Ledger.absorbed excitationLedger = [photonEnergy]} {generated : List Channel} {selected : Channel} {selectedHeld : selected ∈ generated} {selectedIdentity : Channel.identity selected = Raw.channel raw} {accessible : ∀ (c : Channel), c ∈ generated → Channel.starts c = Raw.excited raw} {energyContinuity : ∀ (c : Channel), c ∈ generated → SFT.Chemistry.ReactionThermochemistry.input (SFT.Chemistry.ReactionThermochemistry.Record.ledger (Channel.energy c)) = SFT.Chemistry.ReactionThermochemistry.output excitationLedger} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {molecule_1 : SFT.Chemistry.MolecularCarrier.Carrier} {moleculeIdentity_1 : String} {namedMolecule_1 : SFT.Chemistry.SourceText.nonblank moleculeIdentity_1 = Bool.true} {photonEnergy_1 : SFT.Chemistry.ReactionThermochemistry.Carrier} {photonBinding_1 : SFT.Chemistry.ReactionThermochemistry.Carrier.identity photonEnergy_1 = Raw.photon raw_1} {excitationStep_1 : SFT.Chemistry.ReactionMechanism.Step} {groundBinding_1 : SFT.Chemistry.ReactionMechanism.RawStep.inputState (SFT.Chemistry.ReactionMechanism.Step.raw excitationStep_1) = Raw.ground raw_1} {excitedBinding_1 : SFT.Chemistry.ReactionMechanism.RawStep.outputState (SFT.Chemistry.ReactionMechanism.Step.raw excitationStep_1) = Raw.excited raw_1} {excitationLedger_1 : SFT.Chemistry.ReactionThermochemistry.Ledger} {oneAbsorbed_1 : SFT.Chemistry.ReactionThermochemistry.Ledger.absorbed excitationLedger_1 = [photonEnergy_1]} {generated_1 : List Channel} {selected_1 : Channel} {selectedHeld_1 : selected_1 ∈ generated_1} {selectedIdentity_1 : Channel.identity selected_1 = Raw.channel raw_1} {accessible_1 : ∀ (c : Channel), c ∈ generated_1 → Channel.starts c = Raw.excited raw_1} {energyContinuity_1 : ∀ (c : Channel), c ∈ generated_1 → SFT.Chemistry.ReactionThermochemistry.input (SFT.Chemistry.ReactionThermochemistry.Record.ledger (Channel.energy c)) = SFT.Chemistry.ReactionThermochemistry.output excitationLedger_1} :
    Event.mk raw accepted molecule moleculeIdentity namedMolecule photonEnergy photonBinding excitationStep groundBinding excitedBinding excitationLedger oneAbsorbed generated selected selectedHeld selectedIdentity accessible energyContinuity = Event.mk raw_1 accepted_1 molecule_1 moleculeIdentity_1 namedMolecule_1 photonEnergy_1 photonBinding_1 excitationStep_1 groundBinding_1 excitedBinding_1 excitationLedger_1 oneAbsorbed_1 generated_1 selected_1 selectedHeld_1 selectedIdentity_1 accessible_1 energyContinuity_1 ↔ raw = raw_1 ∧ molecule = molecule_1 ∧ moleculeIdentity = moleculeIdentity_1 ∧ photonEnergy = photonEnergy_1 ∧ excitationStep = excitationStep_1 ∧ excitationLedger = excitationLedger_1 ∧ generated = generated_1 ∧ selected = selected_1 := by
  constructor
  · exact Event.mk.inj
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


-- A single occurrence has exactly one molecular destination; its input label
-- and provenance remain in the absorption transfer.
def absorption (e : Event) : SFT.Physics.MatterConservedLabels.Flow HeldLabel String :=
 ⟨e.raw.photon,e.raw.photon.label,.output e.moleculeIdentity⟩

theorem oneRadiationInput (e : Event) :
 SFT.Physics.MatterConservedLabels.inputs [absorption e]=[(e.raw.photon,e.raw.photon.label)] := rfl

theorem oneMolecularDestination (e : Event) :
 SFT.Physics.MatterConservedLabels.destinations [absorption e]=[(e.raw.photon,.output e.moleculeIdentity)] := rfl

theorem absorptionDoesNotCopy (e : Event) :
 (SFT.Physics.MatterConservedLabels.destinations [absorption e]).length=1 := rfl

theorem absorbedEnergyIsOriginalPhoton (e : Event) :
 e.excitationLedger.absorbed.map ReactionThermochemistry.Carrier.identity=[e.raw.photon] := by
 rw [e.oneAbsorbed]
 change [e.photonEnergy.identity]=[e.raw.photon]
 rw [e.photonBinding]

theorem excitationEnergyCloses (e : Event) :
 (ReactionThermochemistry.output e.excitationLedger).length+e.excitationLedger.released.length=
 (ReactionThermochemistry.input e.excitationLedger).length+1 := by
 have h := ReactionThermochemistry.systemSurroundingsBalance e.excitationLedger
 rw [e.oneAbsorbed] at h
 exact h

theorem excitedStateDistinct (e : Event) : e.raw.ground≠e.raw.excited := by
 intro same
 have h := e.accepted
 unfold admit at h
 rw [decide_eq_true same] at h
 cases first : !(SFT.Host.Text.equal e.raw.photon.family "photon-carrier") ||
  !([e.raw.ground,e.raw.excited,e.raw.channel].all SourceText.nonblank) <;> rw [first] at h <;> cases h

theorem selectedChannelGenerated (e : Event) : e.selected∈e.generated := e.selectedHeld

theorem selectedChannelStartsExcited (e : Event) : e.selected.starts=e.raw.excited :=
 e.accessible _ e.selectedHeld

theorem selectedPathFromExcitation (e : Event) :
 ReactionMechanism.Chain e.raw.excited e.selected.endpoint e.selected.path.raw.steps := by
 rw [← selectedChannelStartsExcited e]
 exact e.selected.chain

theorem completeExcitationAndChannelPath (e : Event) :
 ReactionMechanism.Chain e.raw.ground e.selected.endpoint
  (e.excitationStep::e.selected.path.raw.steps) := by
 rw [← e.groundBinding]
 exact .cons e.excitationStep e.selected.chain
  (e.excitedBinding.trans (selectedChannelStartsExcited e).symm)

theorem selectedEnergyStartsAtExcitation (e : Event) :
 ReactionThermochemistry.input e.selected.energy.ledger=ReactionThermochemistry.output e.excitationLedger :=
 e.energyContinuity _ e.selectedHeld

theorem everyChannelEnergyCloses (e : Event) (c : Channel) (_held : c∈e.generated) :
 c.energy.raw.outputSupport.value+c.energy.ledger.released.length=
 c.energy.raw.inputSupport.value+c.energy.ledger.absorbed.length :=
 ReactionThermochemistry.completeReactionEnergyBalance _

def endpoints (e : Event) := e.generated.map Channel.endpoint

theorem endpointExactlyGenerated (e : Event) (x : String) :
 x∈endpoints e ↔ ∃ c∈e.generated,c.endpoint=x :=
 ⟨fun h => SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h,
 fun ⟨c,held,same⟩ => same ▸ SFT.Foundation.Count.TraceDerivation.memMap _ _ _ held⟩

def appendChannel (e : Event) (c : Channel) (starts : c.starts=e.raw.excited)
 (energy : ReactionThermochemistry.input c.energy.ledger=ReactionThermochemistry.output e.excitationLedger) : Event :=
 { e with generated := e.generated++[c],
          selectedHeld := SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ e.selectedHeld,
          accessible := by
           intro x held
           cases SFT.Foundation.Count.TraceDerivation.memAppendCases x e.generated [c] held with
           | inl old => exact e.accessible x old
           | inr fresh => cases fresh with
             | head => exact starts
             | tail _ h => cases h
          energyContinuity := by
           intro x held
           cases SFT.Foundation.Count.TraceDerivation.memAppendCases x e.generated [c] held with
           | inl old => exact e.energyContinuity x old
           | inr fresh => cases fresh with
             | head => exact energy
             | tail _ h => cases h }

theorem successorRetainsPhoton (e : Event) (c : Channel) (starts : c.starts=e.raw.excited)
 (energy : ReactionThermochemistry.input c.energy.ledger=ReactionThermochemistry.output e.excitationLedger) :
 (appendChannel e c starts energy).raw.photon=e.raw.photon ∧
 (appendChannel e c starts energy).excitationLedger=e.excitationLedger := ⟨rfl,rfl⟩

theorem successorAddsOnlyGeneratedEndpoint (e : Event) (c : Channel) (starts : c.starts=e.raw.excited)
 (energy : ReactionThermochemistry.input c.energy.ledger=ReactionThermochemistry.output e.excitationLedger) :
 endpoints (appendChannel e c starts energy)=endpoints e++[c.endpoint] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

theorem successorPreservesChannelEnergy (e : Event) (c : Channel) (starts : c.starts=e.raw.excited)
 (energy : ReactionThermochemistry.input c.energy.ledger=ReactionThermochemistry.output e.excitationLedger)
 (x : Channel) (held : x∈(appendChannel e c starts energy).generated) :
 x.energy.raw.outputSupport.value+x.energy.ledger.released.length=
 x.energy.raw.inputSupport.value+x.energy.ledger.absorbed.length :=
 everyChannelEnergyCloses _ _ held

def originalRaw : Raw := ⟨⟨"photon-carrier","photon-one",rfl,rfl⟩,"ground","excited","reaction-channel-one"⟩
theorem originalAdmitted : admit originalRaw=.ok originalRaw := rfl
end SFT.Chemistry.Photochemistry
