import SFT.Physics.MatterScattering
namespace SFT.Physics.MatterDecay

set_option genInjectivity false in
inductive Carrier (Part Support State ClockState Clock : Type) where
  | label : String → MechanicalLocation.Held → Carrier Part Support State ClockState Clock
  | mechanical : MechanicalConservation.MechanicalCarrier Part Support State ClockState Clock → Carrier Part Support State ClockState Clock

theorem Carrier.label.inj {Part Support State ClockState Clock : Type} {a : String} {a_1 : SFT.Physics.MechanicalLocation.Held} {a_2 : String} {a_3 : SFT.Physics.MechanicalLocation.Held} (h : @Carrier.label Part Support State ClockState Clock a a_1 = @Carrier.label Part Support State ClockState Clock a_2 a_3) :
    a = a_2 ∧ a_1 = a_3 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Carrier.label.inj_iff {Part Support State ClockState Clock : Type} {a : String} {a_1 : SFT.Physics.MechanicalLocation.Held} {a_2 : String} {a_3 : SFT.Physics.MechanicalLocation.Held} :
    @Carrier.label Part Support State ClockState Clock a a_1 = @Carrier.label Part Support State ClockState Clock a_2 a_3 ↔ a = a_2 ∧ a_1 = a_3 := by
  constructor
  · exact Carrier.label.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

theorem Carrier.mechanical.inj {Part Support State ClockState Clock : Type} {a a_1 : SFT.Physics.MechanicalConservation.MechanicalCarrier Part Support State ClockState Clock} (h : Carrier.mechanical a = Carrier.mechanical a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Carrier.mechanical.inj_iff {Part Support State ClockState Clock : Type} {a a_1 : SFT.Physics.MechanicalConservation.MechanicalCarrier Part Support State ClockState Clock} :
    Carrier.mechanical a = Carrier.mechanical a_1 ↔ a = a_1 := by
  constructor
  · exact Carrier.mechanical.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
inductive Destination (outputs : Nat) where
  | product : Fin outputs → Destination outputs
  | boundary : String → Destination outputs

theorem Destination.boundary.inj {outputs : Nat} {a a_1 : String} (h : @Destination.boundary outputs a = @Destination.boundary outputs a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Destination.boundary.inj_iff {outputs : Nat} {a a_1 : String} :
    @Destination.boundary outputs a = @Destination.boundary outputs a_1 ↔ a = a_1 := by
  constructor
  · exact Destination.boundary.inj
  · rintro h0
    cases h0
    rfl

theorem Destination.product.inj {outputs : Nat} {a a_1 : Fin outputs} (h : Destination.product a = Destination.product a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Destination.product.inj_iff {outputs : Nat} {a a_1 : Fin outputs} :
    Destination.product a = Destination.product a_1 ↔ a = a_1 := by
  constructor
  · exact Destination.product.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
structure Pairing (PhysicalCarrier : Type) (outputs : Nat) where
  carrier : PhysicalCarrier
  destination : Destination outputs
  sourceTrace : SFT.Host.Canonical.Value

theorem Pairing.mk.inj {PhysicalCarrier : Type} {outputs : Nat} {carrier : PhysicalCarrier} {destination : Destination outputs} {sourceTrace : SFT.Host.Canonical.Value} {carrier_1 : PhysicalCarrier} {destination_1 : Destination outputs} {sourceTrace_1 : SFT.Host.Canonical.Value} (h : Pairing.mk carrier destination sourceTrace = Pairing.mk carrier_1 destination_1 sourceTrace_1) :
    carrier = carrier_1 ∧ destination = destination_1 ∧ sourceTrace = sourceTrace_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Pairing.mk.inj_iff {PhysicalCarrier : Type} {outputs : Nat} {carrier : PhysicalCarrier} {destination : Destination outputs} {sourceTrace : SFT.Host.Canonical.Value} {carrier_1 : PhysicalCarrier} {destination_1 : Destination outputs} {sourceTrace_1 : SFT.Host.Canonical.Value} :
    Pairing.mk carrier destination sourceTrace = Pairing.mk carrier_1 destination_1 sourceTrace_1 ↔ carrier = carrier_1 ∧ destination = destination_1 ∧ sourceTrace = sourceTrace_1 := by
  constructor
  · exact Pairing.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
structure Transition (Part Support State ClockState Clock : Type) where
  input : MatterAntiparticle.Constituent
  outputJoint : MatterAntiparticle.Constituent
  firstOutput : MatterAntiparticle.Constituent
  remainingOutputs : List MatterAntiparticle.Constituent
  lowerRecurrence : outputJoint.word.state.phaseCycle.length < input.word.state.phaseCycle.length
  inputReturn : List String
  inputPeriod : inputReturn.length = input.word.state.phaseCycle.length
  outputReturn : List String
  outputPeriod : outputReturn.length = outputJoint.word.state.phaseCycle.length
  completePairing : List (Pairing (Carrier Part Support State ClockState Clock) (remainingOutputs.length + 1))

theorem Transition.mk.inj {Part Support State ClockState Clock : Type} {input outputJoint firstOutput : SFT.Physics.MatterAntiparticle.Constituent} {remainingOutputs : List SFT.Physics.MatterAntiparticle.Constituent} {lowerRecurrence : List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word outputJoint))) < List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word input)))} {inputReturn : List String} {inputPeriod : List.length inputReturn = List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word input)))} {outputReturn : List String} {outputPeriod : List.length outputReturn = List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word outputJoint)))} {completePairing : List (Pairing (Carrier Part Support State ClockState Clock) (List.length remainingOutputs + 1))} {input_1 outputJoint_1 firstOutput_1 : SFT.Physics.MatterAntiparticle.Constituent} {remainingOutputs_1 : List SFT.Physics.MatterAntiparticle.Constituent} {lowerRecurrence_1 : List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word outputJoint_1))) < List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word input_1)))} {inputReturn_1 : List String} {inputPeriod_1 : List.length inputReturn_1 = List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word input_1)))} {outputReturn_1 : List String} {outputPeriod_1 : List.length outputReturn_1 = List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word outputJoint_1)))} {completePairing_1 : List (Pairing (Carrier Part Support State ClockState Clock) (List.length remainingOutputs_1 + 1))} (h : Transition.mk input outputJoint firstOutput remainingOutputs lowerRecurrence inputReturn inputPeriod outputReturn outputPeriod completePairing = Transition.mk input_1 outputJoint_1 firstOutput_1 remainingOutputs_1 lowerRecurrence_1 inputReturn_1 inputPeriod_1 outputReturn_1 outputPeriod_1 completePairing_1) :
    input = input_1 ∧ outputJoint = outputJoint_1 ∧ firstOutput = firstOutput_1 ∧ remainingOutputs = remainingOutputs_1 ∧ inputReturn = inputReturn_1 ∧ outputReturn = outputReturn_1 ∧ completePairing ≍ completePairing_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, HEq.rfl⟩

theorem Transition.mk.inj_iff {Part Support State ClockState Clock : Type} {input outputJoint firstOutput : SFT.Physics.MatterAntiparticle.Constituent} {remainingOutputs : List SFT.Physics.MatterAntiparticle.Constituent} {lowerRecurrence : List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word outputJoint))) < List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word input)))} {inputReturn : List String} {inputPeriod : List.length inputReturn = List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word input)))} {outputReturn : List String} {outputPeriod : List.length outputReturn = List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word outputJoint)))} {completePairing : List (Pairing (Carrier Part Support State ClockState Clock) (List.length remainingOutputs + 1))} {input_1 outputJoint_1 firstOutput_1 : SFT.Physics.MatterAntiparticle.Constituent} {remainingOutputs_1 : List SFT.Physics.MatterAntiparticle.Constituent} {lowerRecurrence_1 : List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word outputJoint_1))) < List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word input_1)))} {inputReturn_1 : List String} {inputPeriod_1 : List.length inputReturn_1 = List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word input_1)))} {outputReturn_1 : List String} {outputPeriod_1 : List.length outputReturn_1 = List.length (SFT.QuantumComputation.ReversibleModel.State.phaseCycle (SFT.Physics.QuantumPhysicalState.Prepared.state (SFT.Physics.MatterAntiparticle.Constituent.word outputJoint_1)))} {completePairing_1 : List (Pairing (Carrier Part Support State ClockState Clock) (List.length remainingOutputs_1 + 1))} :
    Transition.mk input outputJoint firstOutput remainingOutputs lowerRecurrence inputReturn inputPeriod outputReturn outputPeriod completePairing = Transition.mk input_1 outputJoint_1 firstOutput_1 remainingOutputs_1 lowerRecurrence_1 inputReturn_1 inputPeriod_1 outputReturn_1 outputPeriod_1 completePairing_1 ↔ input = input_1 ∧ outputJoint = outputJoint_1 ∧ firstOutput = firstOutput_1 ∧ remainingOutputs = remainingOutputs_1 ∧ inputReturn = inputReturn_1 ∧ outputReturn = outputReturn_1 ∧ completePairing ≍ completePairing_1 := by
  constructor
  · exact Transition.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


variable {Part Support State ClockState Clock : Type}

def outputs (t : Transition Part Support State ClockState Clock) := t.firstOutput :: t.remainingOutputs

def released (t : Transition Part Support State ClockState Clock) :=
  t.completePairing.map (fun row => (t.input.word.sourceIdentity,row.carrier,row.sourceTrace))

def received (t : Transition Part Support State ClockState Clock) :=
  t.completePairing.map (fun row => (row.destination,row.carrier,row.sourceTrace))

theorem entireCarrierAndTracePaired (t : Transition Part Support State ClockState Clock) :
    (released t).map Prod.snd = (received t).map Prod.snd := by
  have all (rows : List (Pairing (Carrier Part Support State ClockState Clock) (t.remainingOutputs.length + 1))) :
      (rows.map (fun row => (t.input.word.sourceIdentity,row.carrier,row.sourceTrace))).map Prod.snd =
        (rows.map (fun row => (row.destination,row.carrier,row.sourceTrace))).map Prod.snd := by
    induction rows with
    | nil => rfl
    | cons row rest ih => exact congrArg (List.cons (row.carrier,row.sourceTrace)) ih
  exact all _

theorem everyConservedAggregatePaired (t : Transition Part Support State ClockState Clock)
    {Result : Type} (aggregate : List (Carrier Part Support State ClockState Clock × SFT.Host.Canonical.Value) → Result) :
    aggregate ((released t).map Prod.snd) = aggregate ((received t).map Prod.snd) :=
  congrArg aggregate (entireCarrierAndTracePaired t)

theorem everyOutputCarrierHasInput (t : Transition Part Support State ClockState Clock)
    (destination : Destination (t.remainingOutputs.length + 1))
    (carrier : Carrier Part Support State ClockState Clock) (trace : SFT.Host.Canonical.Value)
    (held : (destination,carrier,trace) ∈ received t) :
    (t.input.word.sourceIdentity,carrier,trace) ∈ released t := by
  obtain ⟨row,member,equal⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ held
  have same := congrArg Prod.snd equal
  have present := SFT.Foundation.Count.TraceDerivation.memMap
    (fun row : Pairing (Carrier Part Support State ClockState Clock) (t.remainingOutputs.length + 1) =>
      (t.input.word.sourceIdentity,row.carrier,row.sourceTrace)) row t.completePairing member
  change (t.input.word.sourceIdentity,(row.carrier,row.sourceTrace)) ∈ released t at present
  change (row.carrier,row.sourceTrace) = (carrier,trace) at same
  rw [same] at present
  exact present

theorem everyInputCarrierHasOutput (t : Transition Part Support State ClockState Clock)
    (row : Pairing (Carrier Part Support State ClockState Clock) (t.remainingOutputs.length + 1))
    (held : row ∈ t.completePairing) : (row.destination,row.carrier,row.sourceTrace) ∈ received t :=
  SFT.Foundation.Count.TraceDerivation.memMap _ _ _ held

theorem noProductlessDisappearance (t : Transition Part Support State ClockState Clock) : 0 < (outputs t).length :=
  Nat.zero_lt_succ _

theorem notUnchangedSelfReturn (t : Transition Part Support State ClockState Clock) :
    t.outputJoint.word.state.phaseCycle.length ≠ t.input.word.state.phaseCycle.length :=
  Nat.ne_of_lt t.lowerRecurrence

theorem originalRecurrenceRetained (t : Transition Part Support State ClockState Clock) :
    SFT.QuantumComputation.ReversibleModel.phaseAction t.input.word.state t.inputReturn = .ok t.input.word.state :=
  QuantumPhysicalSpin.fullOrientationRecurrenceReturns _ _ t.inputPeriod

theorem productRecurrenceRetained (t : Transition Part Support State ClockState Clock) :
    SFT.QuantumComputation.ReversibleModel.phaseAction t.outputJoint.word.state t.outputReturn = .ok t.outputJoint.word.state :=
  QuantumPhysicalSpin.fullOrientationRecurrenceReturns _ _ t.outputPeriod
end SFT.Physics.MatterDecay
