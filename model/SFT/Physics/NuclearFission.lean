import SFT.Physics.NuclearReactions
namespace SFT.Physics.NuclearFission

set_option genInjectivity false in
structure Decomposition (Part Support State ClockState Clock : Type) where
  reaction : NuclearReactions.Reaction Part Support State ClockState Clock
  oneInput : reaction.moreInputs = []
  secondOutput : MatterHadrons.Joint
  restOutputs : List MatterHadrons.Joint
  multipleOutputs : reaction.moreOutputs = secondOutput :: restOutputs

theorem Decomposition.mk.inj {Part Support State ClockState Clock : Type} {reaction : SFT.Physics.NuclearReactions.Reaction Part Support State ClockState Clock} {oneInput : SFT.Physics.NuclearReactions.Reaction.moreInputs reaction = []} {secondOutput : SFT.Physics.MatterHadrons.Joint} {restOutputs : List SFT.Physics.MatterHadrons.Joint} {multipleOutputs : SFT.Physics.NuclearReactions.Reaction.moreOutputs reaction = secondOutput :: restOutputs} {reaction_1 : SFT.Physics.NuclearReactions.Reaction Part Support State ClockState Clock} {oneInput_1 : SFT.Physics.NuclearReactions.Reaction.moreInputs reaction_1 = []} {secondOutput_1 : SFT.Physics.MatterHadrons.Joint} {restOutputs_1 : List SFT.Physics.MatterHadrons.Joint} {multipleOutputs_1 : SFT.Physics.NuclearReactions.Reaction.moreOutputs reaction_1 = secondOutput_1 :: restOutputs_1} (h : Decomposition.mk reaction oneInput secondOutput restOutputs multipleOutputs = Decomposition.mk reaction_1 oneInput_1 secondOutput_1 restOutputs_1 multipleOutputs_1) :
    reaction = reaction_1 ∧ secondOutput = secondOutput_1 ∧ restOutputs = restOutputs_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Decomposition.mk.inj_iff {Part Support State ClockState Clock : Type} {reaction : SFT.Physics.NuclearReactions.Reaction Part Support State ClockState Clock} {oneInput : SFT.Physics.NuclearReactions.Reaction.moreInputs reaction = []} {secondOutput : SFT.Physics.MatterHadrons.Joint} {restOutputs : List SFT.Physics.MatterHadrons.Joint} {multipleOutputs : SFT.Physics.NuclearReactions.Reaction.moreOutputs reaction = secondOutput :: restOutputs} {reaction_1 : SFT.Physics.NuclearReactions.Reaction Part Support State ClockState Clock} {oneInput_1 : SFT.Physics.NuclearReactions.Reaction.moreInputs reaction_1 = []} {secondOutput_1 : SFT.Physics.MatterHadrons.Joint} {restOutputs_1 : List SFT.Physics.MatterHadrons.Joint} {multipleOutputs_1 : SFT.Physics.NuclearReactions.Reaction.moreOutputs reaction_1 = secondOutput_1 :: restOutputs_1} :
    Decomposition.mk reaction oneInput secondOutput restOutputs multipleOutputs = Decomposition.mk reaction_1 oneInput_1 secondOutput_1 restOutputs_1 multipleOutputs_1 ↔ reaction = reaction_1 ∧ secondOutput = secondOutput_1 ∧ restOutputs = restOutputs_1 := by
  constructor
  · exact Decomposition.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


variable {Part Support State ClockState Clock : Type}

theorem exactlyOneInput (d : Decomposition Part Support State ClockState Clock) :
    NuclearReactions.inputs d.reaction = [d.reaction.firstInput] := by
  unfold NuclearReactions.inputs
  rw [d.oneInput]

theorem completeOutputDecomposition (d : Decomposition Part Support State ClockState Clock) :
    NuclearReactions.outputs d.reaction = d.reaction.firstOutput :: d.secondOutput :: d.restOutputs := by
  unfold NuclearReactions.outputs
  rw [d.multipleOutputs]

theorem multipleRecurrentProducts (d : Decomposition Part Support State ClockState Clock) :
    2 ≤ (NuclearReactions.outputs d.reaction).length := by
  rw [completeOutputDecomposition d]
  exact Nat.le_add_left 2 d.restOutputs.length

theorem notSingleInternalExcitation (d : Decomposition Part Support State ClockState Clock)
    (single : MatterHadrons.Joint) : NuclearReactions.outputs d.reaction ≠ [single] := by
  intro equal
  have count := congrArg List.length equal
  have bound := multipleRecurrentProducts d
  rw [count] at bound
  exact Nat.not_succ_le_self 1 bound

theorem completeFissionCarrierClosure (d : Decomposition Part Support State ClockState Clock) :
    (NuclearReactions.sourceLedger d.reaction).map Prod.snd =
      (NuclearReactions.targetLedger d.reaction).map Prod.snd :=
  NuclearReactions.completeCarrierClosure d.reaction

theorem everyProductSeparatelyRecurrent (d : Decomposition Part Support State ClockState Clock)
    (joint : MatterHadrons.Joint) (held : joint ∈ NuclearReactions.outputs d.reaction) :
    SFT.QuantumComputation.ReversibleModel.phaseAction joint.whole.word.state joint.returnTrace = .ok joint.whole.word.state :=
  NuclearReactions.everyOutputWordRecurrent d.reaction joint held
end SFT.Physics.NuclearFission
