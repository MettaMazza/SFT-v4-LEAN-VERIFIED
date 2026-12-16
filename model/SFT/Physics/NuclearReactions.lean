import SFT.Physics.NuclearRadioactivity
namespace SFT.Physics.NuclearReactions

set_option genInjectivity false in
inductive Endpoint (count : Nat) where
  | word : Fin count → Endpoint count
  | boundary : String → Endpoint count

theorem Endpoint.boundary.inj {count : Nat} {a a_1 : String} (h : @Endpoint.boundary count a = @Endpoint.boundary count a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Endpoint.boundary.inj_iff {count : Nat} {a a_1 : String} :
    @Endpoint.boundary count a = @Endpoint.boundary count a_1 ↔ a = a_1 := by
  constructor
  · exact Endpoint.boundary.inj
  · rintro h0
    cases h0
    rfl

theorem Endpoint.word.inj {count : Nat} {a a_1 : Fin count} (h : Endpoint.word a = Endpoint.word a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Endpoint.word.inj_iff {count : Nat} {a a_1 : Fin count} :
    Endpoint.word a = Endpoint.word a_1 ↔ a = a_1 := by
  constructor
  · exact Endpoint.word.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
inductive Carrier (Part Support State ClockState Clock : Type) where
  | material : MatterHadrons.Joint → Carrier Part Support State ClockState Clock
  | physical : MatterDecay.Carrier Part Support State ClockState Clock → Carrier Part Support State ClockState Clock

theorem Carrier.material.inj {Part Support State ClockState Clock : Type} {a a_1 : SFT.Physics.MatterHadrons.Joint} (h : @Carrier.material Part Support State ClockState Clock a = @Carrier.material Part Support State ClockState Clock a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Carrier.material.inj_iff {Part Support State ClockState Clock : Type} {a a_1 : SFT.Physics.MatterHadrons.Joint} :
    @Carrier.material Part Support State ClockState Clock a = @Carrier.material Part Support State ClockState Clock a_1 ↔ a = a_1 := by
  constructor
  · exact Carrier.material.inj
  · rintro h0
    cases h0
    rfl

theorem Carrier.physical.inj {Part Support State ClockState Clock : Type} {a a_1 : SFT.Physics.MatterDecay.Carrier Part Support State ClockState Clock} (h : Carrier.physical a = Carrier.physical a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Carrier.physical.inj_iff {Part Support State ClockState Clock : Type} {a a_1 : SFT.Physics.MatterDecay.Carrier Part Support State ClockState Clock} :
    Carrier.physical a = Carrier.physical a_1 ↔ a = a_1 := by
  constructor
  · exact Carrier.physical.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
structure Row (PhysicalCarrier : Type) (inputs outputs : Nat) where
  source : Endpoint inputs
  target : Endpoint outputs
  carrier : PhysicalCarrier
  provenance : SFT.Host.Canonical.Value

theorem Row.mk.inj {PhysicalCarrier : Type} {inputs outputs : Nat} {source : Endpoint inputs} {target : Endpoint outputs} {carrier : PhysicalCarrier} {provenance : SFT.Host.Canonical.Value} {source_1 : Endpoint inputs} {target_1 : Endpoint outputs} {carrier_1 : PhysicalCarrier} {provenance_1 : SFT.Host.Canonical.Value} (h : Row.mk source target carrier provenance = Row.mk source_1 target_1 carrier_1 provenance_1) :
    source = source_1 ∧ target = target_1 ∧ carrier = carrier_1 ∧ provenance = provenance_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {PhysicalCarrier : Type} {inputs outputs : Nat} {source : Endpoint inputs} {target : Endpoint outputs} {carrier : PhysicalCarrier} {provenance : SFT.Host.Canonical.Value} {source_1 : Endpoint inputs} {target_1 : Endpoint outputs} {carrier_1 : PhysicalCarrier} {provenance_1 : SFT.Host.Canonical.Value} :
    Row.mk source target carrier provenance = Row.mk source_1 target_1 carrier_1 provenance_1 ↔ source = source_1 ∧ target = target_1 ∧ carrier = carrier_1 ∧ provenance = provenance_1 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Reaction (Part Support State ClockState Clock : Type) where
  firstInput : MatterHadrons.Joint
  moreInputs : List MatterHadrons.Joint
  firstOutput : MatterHadrons.Joint
  moreOutputs : List MatterHadrons.Joint
  channels : List (Row (Carrier Part Support State ClockState Clock) (moreInputs.length + 1) (moreOutputs.length + 1))

theorem Reaction.mk.inj {Part Support State ClockState Clock : Type} {firstInput : SFT.Physics.MatterHadrons.Joint} {moreInputs : List SFT.Physics.MatterHadrons.Joint} {firstOutput : SFT.Physics.MatterHadrons.Joint} {moreOutputs : List SFT.Physics.MatterHadrons.Joint} {channels : List (Row (Carrier Part Support State ClockState Clock) (List.length moreInputs + 1) (List.length moreOutputs + 1))} {firstInput_1 : SFT.Physics.MatterHadrons.Joint} {moreInputs_1 : List SFT.Physics.MatterHadrons.Joint} {firstOutput_1 : SFT.Physics.MatterHadrons.Joint} {moreOutputs_1 : List SFT.Physics.MatterHadrons.Joint} {channels_1 : List (Row (Carrier Part Support State ClockState Clock) (List.length moreInputs_1 + 1) (List.length moreOutputs_1 + 1))} (h : Reaction.mk firstInput moreInputs firstOutput moreOutputs channels = Reaction.mk firstInput_1 moreInputs_1 firstOutput_1 moreOutputs_1 channels_1) :
    firstInput = firstInput_1 ∧ moreInputs = moreInputs_1 ∧ firstOutput = firstOutput_1 ∧ moreOutputs = moreOutputs_1 ∧ channels ≍ channels_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, HEq.rfl⟩

theorem Reaction.mk.inj_iff {Part Support State ClockState Clock : Type} {firstInput : SFT.Physics.MatterHadrons.Joint} {moreInputs : List SFT.Physics.MatterHadrons.Joint} {firstOutput : SFT.Physics.MatterHadrons.Joint} {moreOutputs : List SFT.Physics.MatterHadrons.Joint} {channels : List (Row (Carrier Part Support State ClockState Clock) (List.length moreInputs + 1) (List.length moreOutputs + 1))} {firstInput_1 : SFT.Physics.MatterHadrons.Joint} {moreInputs_1 : List SFT.Physics.MatterHadrons.Joint} {firstOutput_1 : SFT.Physics.MatterHadrons.Joint} {moreOutputs_1 : List SFT.Physics.MatterHadrons.Joint} {channels_1 : List (Row (Carrier Part Support State ClockState Clock) (List.length moreInputs_1 + 1) (List.length moreOutputs_1 + 1))} :
    Reaction.mk firstInput moreInputs firstOutput moreOutputs channels = Reaction.mk firstInput_1 moreInputs_1 firstOutput_1 moreOutputs_1 channels_1 ↔ firstInput = firstInput_1 ∧ moreInputs = moreInputs_1 ∧ firstOutput = firstOutput_1 ∧ moreOutputs = moreOutputs_1 ∧ channels ≍ channels_1 := by
  constructor
  · exact Reaction.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


variable {Part Support State ClockState Clock : Type}

def inputs (r : Reaction Part Support State ClockState Clock) := r.firstInput :: r.moreInputs

def outputs (r : Reaction Part Support State ClockState Clock) := r.firstOutput :: r.moreOutputs

def sourceLedger (r : Reaction Part Support State ClockState Clock) := r.channels.map (fun row => (row.source,row.carrier,row.provenance))

def targetLedger (r : Reaction Part Support State ClockState Clock) := r.channels.map (fun row => (row.target,row.carrier,row.provenance))

theorem completeCarrierClosure (r : Reaction Part Support State ClockState Clock) :
    (sourceLedger r).map Prod.snd = (targetLedger r).map Prod.snd := by
  have all (rows : List (Row (Carrier Part Support State ClockState Clock) (r.moreInputs.length + 1) (r.moreOutputs.length + 1))) :
      (rows.map (fun row => (row.source,row.carrier,row.provenance))).map Prod.snd =
        (rows.map (fun row => (row.target,row.carrier,row.provenance))).map Prod.snd := by
    induction rows with
    | nil => rfl
    | cons row rest ih => exact congrArg (List.cons (row.carrier,row.provenance)) ih
  exact all _

theorem everyAggregateConserved (r : Reaction Part Support State ClockState Clock) {Result : Type}
    (aggregate : List (Carrier Part Support State ClockState Clock × SFT.Host.Canonical.Value) → Result) :
    aggregate ((sourceLedger r).map Prod.snd) = aggregate ((targetLedger r).map Prod.snd) :=
  congrArg aggregate (completeCarrierClosure r)

theorem everyChannelHasSourceAndTarget (r : Reaction Part Support State ClockState Clock)
    (row : Row (Carrier Part Support State ClockState Clock) (r.moreInputs.length + 1) (r.moreOutputs.length + 1))
    (held : row ∈ r.channels) :
    (row.source,row.carrier,row.provenance) ∈ sourceLedger r ∧
      (row.target,row.carrier,row.provenance) ∈ targetLedger r :=
  ⟨SFT.Foundation.Count.TraceDerivation.memMap _ _ _ held,SFT.Foundation.Count.TraceDerivation.memMap _ _ _ held⟩

theorem sourceAndTargetCounts (r : Reaction Part Support State ClockState Clock) :
    (sourceLedger r).length = r.channels.length ∧ (targetLedger r).length = r.channels.length :=
  ⟨SFT.Foundation.CommonRefinement.mapLength _ _,SFT.Foundation.CommonRefinement.mapLength _ _⟩

theorem everyTargetFromOriginalChannel (r : Reaction Part Support State ClockState Clock)
    (target : Endpoint (r.moreOutputs.length + 1)) (carrier : Carrier Part Support State ClockState Clock)
    (provenance : SFT.Host.Canonical.Value) (held : (target,carrier,provenance) ∈ targetLedger r) :
    ∃ row ∈ r.channels, (row.target,row.carrier,row.provenance) = (target,carrier,provenance) :=
  SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ held

theorem everyInputWordRecurrent (r : Reaction Part Support State ClockState Clock)
    (joint : MatterHadrons.Joint) (_held : joint ∈ inputs r) :
    SFT.QuantumComputation.ReversibleModel.phaseAction joint.whole.word.state joint.returnTrace = .ok joint.whole.word.state :=
  MatterHadrons.jointRecurrenceRetained joint

theorem everyOutputWordRecurrent (r : Reaction Part Support State ClockState Clock)
    (joint : MatterHadrons.Joint) (_held : joint ∈ outputs r) :
    SFT.QuantumComputation.ReversibleModel.phaseAction joint.whole.word.state joint.returnTrace = .ok joint.whole.word.state :=
  MatterHadrons.jointRecurrenceRetained joint
end SFT.Physics.NuclearReactions
