import SFT.Physics.NuclearFission
namespace SFT.Physics.NuclearFusion
open SFT.Foundation.ExactOperations SFT.Mathematics.FoldScalar

def totalInertia (first : MatterHadrons.Joint) : List MatterHadrons.Joint → PositiveFraction
  | [] => first.whole.inertial
  | next::rest => sumMagnitude first.whole.inertial (totalInertia next rest)

set_option genInjectivity false in
structure Composition (Part Support State ClockState Clock : Type) where
  reaction : NuclearReactions.Reaction Part Support State ClockState Clock
  secondInput : MatterHadrons.Joint
  restInputs : List MatterHadrons.Joint
  multipleInputs : reaction.moreInputs = secondInput :: restInputs
  oneOutput : reaction.moreOutputs = []
  binding : NuclearBinding.Composition Support State Clock
  boundIsOutput : binding.bound = reaction.firstOutput
  separatedIsCompleteInput : binding.separated = totalInertia reaction.firstInput reaction.moreInputs

theorem Composition.mk.inj {Part Support State ClockState Clock : Type} {reaction : SFT.Physics.NuclearReactions.Reaction Part Support State ClockState Clock} {secondInput : SFT.Physics.MatterHadrons.Joint} {restInputs : List SFT.Physics.MatterHadrons.Joint} {multipleInputs : SFT.Physics.NuclearReactions.Reaction.moreInputs reaction = secondInput :: restInputs} {oneOutput : SFT.Physics.NuclearReactions.Reaction.moreOutputs reaction = []} {binding : SFT.Physics.NuclearBinding.Composition Support State Clock} {boundIsOutput : SFT.Physics.NuclearBinding.Composition.bound binding = SFT.Physics.NuclearReactions.Reaction.firstOutput reaction} {separatedIsCompleteInput : SFT.Physics.NuclearBinding.Composition.separated binding = totalInertia (SFT.Physics.NuclearReactions.Reaction.firstInput reaction) (SFT.Physics.NuclearReactions.Reaction.moreInputs reaction)} {reaction_1 : SFT.Physics.NuclearReactions.Reaction Part Support State ClockState Clock} {secondInput_1 : SFT.Physics.MatterHadrons.Joint} {restInputs_1 : List SFT.Physics.MatterHadrons.Joint} {multipleInputs_1 : SFT.Physics.NuclearReactions.Reaction.moreInputs reaction_1 = secondInput_1 :: restInputs_1} {oneOutput_1 : SFT.Physics.NuclearReactions.Reaction.moreOutputs reaction_1 = []} {binding_1 : SFT.Physics.NuclearBinding.Composition Support State Clock} {boundIsOutput_1 : SFT.Physics.NuclearBinding.Composition.bound binding_1 = SFT.Physics.NuclearReactions.Reaction.firstOutput reaction_1} {separatedIsCompleteInput_1 : SFT.Physics.NuclearBinding.Composition.separated binding_1 = totalInertia (SFT.Physics.NuclearReactions.Reaction.firstInput reaction_1) (SFT.Physics.NuclearReactions.Reaction.moreInputs reaction_1)} (h : Composition.mk reaction secondInput restInputs multipleInputs oneOutput binding boundIsOutput separatedIsCompleteInput = Composition.mk reaction_1 secondInput_1 restInputs_1 multipleInputs_1 oneOutput_1 binding_1 boundIsOutput_1 separatedIsCompleteInput_1) :
    reaction = reaction_1 ∧ secondInput = secondInput_1 ∧ restInputs = restInputs_1 ∧ binding = binding_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Composition.mk.inj_iff {Part Support State ClockState Clock : Type} {reaction : SFT.Physics.NuclearReactions.Reaction Part Support State ClockState Clock} {secondInput : SFT.Physics.MatterHadrons.Joint} {restInputs : List SFT.Physics.MatterHadrons.Joint} {multipleInputs : SFT.Physics.NuclearReactions.Reaction.moreInputs reaction = secondInput :: restInputs} {oneOutput : SFT.Physics.NuclearReactions.Reaction.moreOutputs reaction = []} {binding : SFT.Physics.NuclearBinding.Composition Support State Clock} {boundIsOutput : SFT.Physics.NuclearBinding.Composition.bound binding = SFT.Physics.NuclearReactions.Reaction.firstOutput reaction} {separatedIsCompleteInput : SFT.Physics.NuclearBinding.Composition.separated binding = totalInertia (SFT.Physics.NuclearReactions.Reaction.firstInput reaction) (SFT.Physics.NuclearReactions.Reaction.moreInputs reaction)} {reaction_1 : SFT.Physics.NuclearReactions.Reaction Part Support State ClockState Clock} {secondInput_1 : SFT.Physics.MatterHadrons.Joint} {restInputs_1 : List SFT.Physics.MatterHadrons.Joint} {multipleInputs_1 : SFT.Physics.NuclearReactions.Reaction.moreInputs reaction_1 = secondInput_1 :: restInputs_1} {oneOutput_1 : SFT.Physics.NuclearReactions.Reaction.moreOutputs reaction_1 = []} {binding_1 : SFT.Physics.NuclearBinding.Composition Support State Clock} {boundIsOutput_1 : SFT.Physics.NuclearBinding.Composition.bound binding_1 = SFT.Physics.NuclearReactions.Reaction.firstOutput reaction_1} {separatedIsCompleteInput_1 : SFT.Physics.NuclearBinding.Composition.separated binding_1 = totalInertia (SFT.Physics.NuclearReactions.Reaction.firstInput reaction_1) (SFT.Physics.NuclearReactions.Reaction.moreInputs reaction_1)} :
    Composition.mk reaction secondInput restInputs multipleInputs oneOutput binding boundIsOutput separatedIsCompleteInput = Composition.mk reaction_1 secondInput_1 restInputs_1 multipleInputs_1 oneOutput_1 binding_1 boundIsOutput_1 separatedIsCompleteInput_1 ↔ reaction = reaction_1 ∧ secondInput = secondInput_1 ∧ restInputs = restInputs_1 ∧ binding = binding_1 := by
  constructor
  · exact Composition.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


variable {Part Support State ClockState Clock : Type}

def completeRecord (c : Composition Part Support State ClockState Clock) :=
  (NuclearReactions.inputs c.reaction,NuclearReactions.outputs c.reaction,
    c.reaction.channels,NuclearBinding.releasedRecord c.binding)

theorem completeIncidentComposition (c : Composition Part Support State ClockState Clock) :
    NuclearReactions.inputs c.reaction = c.reaction.firstInput :: c.secondInput :: c.restInputs := by
  unfold NuclearReactions.inputs; rw [c.multipleInputs]

theorem multipleIncidentWords (c : Composition Part Support State ClockState Clock) :
    2 ≤ (NuclearReactions.inputs c.reaction).length := by
  rw [completeIncidentComposition c]
  exact Nat.le_add_left 2 c.restInputs.length

theorem exactlyOneBoundProduct (c : Composition Part Support State ClockState Clock) :
    NuclearReactions.outputs c.reaction = [c.binding.bound] := by
  unfold NuclearReactions.outputs
  rw [c.oneOutput,c.boundIsOutput]

theorem wholeInputExceedsBoundSupport (c : Composition Part Support State ClockState Clock) :
    rightCross (totalInertia c.reaction.firstInput c.reaction.moreInputs) c.reaction.firstOutput.whole.inertial <
      leftCross (totalInertia c.reaction.firstInput c.reaction.moreInputs) c.reaction.firstOutput.whole.inertial := by
  rw [← c.separatedIsCompleteInput,← c.boundIsOutput]
  exact c.binding.releasedPositive

theorem completeFusionCarrierClosure (c : Composition Part Support State ClockState Clock) :
    (NuclearReactions.sourceLedger c.reaction).map Prod.snd =
      (NuclearReactions.targetLedger c.reaction).map Prod.snd := NuclearReactions.completeCarrierClosure c.reaction

theorem namedPositiveRelease (c : Composition Part Support State ClockState Clock) :
    (NuclearBinding.releasedRecord c.binding).1 = c.binding.destination ∧
      0 < (NuclearBinding.releasedEnergy c.binding).numerator :=
  ⟨rfl,(NuclearBinding.releasedEnergy c.binding).positive⟩

theorem sourceMassEnergyRelease (c : Composition Part Support State ClockState Clock) :
    ((NuclearBinding.reduction c.binding).numerator *
      ((WaveSpeedRelation.speed c.binding.limit).numerator * (WaveSpeedRelation.speed c.binding.limit).numerator)) *
      (NuclearBinding.releasedEnergy c.binding).denominator =
    (NuclearBinding.releasedEnergy c.binding).numerator *
      ((NuclearBinding.reduction c.binding).denominator *
       ((WaveSpeedRelation.speed c.binding.limit).denominator * (WaveSpeedRelation.speed c.binding.limit).denominator)) :=
  NuclearBinding.exactReleasedEnergy c.binding

theorem productRecurrenceRetained (c : Composition Part Support State ClockState Clock) :
    SFT.QuantumComputation.ReversibleModel.phaseAction c.binding.bound.whole.word.state c.binding.bound.returnTrace =
      .ok c.binding.bound.whole.word.state := NuclearBinding.boundRecurrenceRetained c.binding
end SFT.Physics.NuclearFusion
