import SFT.Chemistry.ReactionThermochemistry
import SFT.Chemistry.ReactionMechanism
namespace SFT.Chemistry.ReactionDirection
abbrev PositiveCount := SFT.Physics.CapabilityValues.PositiveCount
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
set_option genInjectivity false in
structure Raw where
 forwardSupport : PositiveCount
 reverseSupport : PositiveCount
 selectedOrientation : HeldLabel

theorem Raw.mk.inj {x0 x1 x2 y0 y1 y2} (h : Raw.mk x0 x1 x2 = Raw.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Raw.mk x0 x1 x2 = Raw.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def admit (r : Raw) : Except String Raw :=
 if SFT.Host.Text.equal r.selectedOrientation.family "reaction-direction" then .ok r
 else .error "reaction direction must be held"
inductive Orientation where | forward | reverse
 deriving DecidableEq

def select (forward reverse : Nat) : Option Orientation :=
 if reverse < forward then some .forward
 else if forward < reverse then some .reverse else none

theorem forwardSelected (f r : Nat) (h : r<f) : select f r=some .forward := by
 unfold select
 split
 · rfl
 · rename_i no; exact False.elim (no h)
theorem reverseSelected (f r : Nat) (h : f<r) : select f r=some .reverse := by
 unfold select
 split
 · rename_i wrong; exact False.elim (Nat.lt_asymm h wrong)
 · rfl
theorem tieEmpty (n : Nat) : select n n=none := by
 unfold select
 split
 · rename_i wrong; exact False.elim (Nat.lt_irrefl _ wrong)
 · rfl

theorem forwardOnlyIf (f r : Nat) (h : select f r=some .forward) : r<f := by
 unfold select at h
 split at h
 · assumption
 · split at h <;> cases h

theorem reverseOnlyIf (f r : Nat) (h : select f r=some .reverse) : f<r := by
 unfold select at h
 split at h
 · cases h
 · split at h
   · assumption
   · cases h

theorem emptyOnlyIf (f r : Nat) (h : select f r=none) : f=r := by
 unfold select at h
 split at h
 · cases h
 · rename_i notForward
   split at h
   · cases h
   · rename_i notReverse
     exact Nat.le_antisymm (Nat.le_of_not_gt notForward) (Nat.le_of_not_gt notReverse)

set_option genInjectivity false in
structure Path where
 mechanism : ReactionMechanism.Mechanism
 steps : List ReactionMechanism.BoundStep
 completeSteps : steps.map ReactionMechanism.BoundStep.step=mechanism.raw.steps
 energy : List ReactionThermochemistry.Record
 completeEnergy : energy.map (fun r => r.reaction.trace)=
  steps.map (fun s => s.reaction.trace)
 distinctions : List HeldLabel
 support : PositiveCount
 completeSupport : distinctions.length=support.value
 conditions : HeldLabel
 energyConditions : ∀ r ∈ energy, r.raw.conditions=conditions

theorem Path.mk.inj {mechanism : SFT.Chemistry.ReactionMechanism.Mechanism} {steps : List SFT.Chemistry.ReactionMechanism.BoundStep} {completeSteps : List.map SFT.Chemistry.ReactionMechanism.BoundStep.step steps = SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw mechanism)} {energy : List SFT.Chemistry.ReactionThermochemistry.Record} {completeEnergy : List.map (fun r => SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionThermochemistry.Record.reaction r)) energy = List.map (fun s => SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction s)) steps} {distinctions : List HeldLabel} {support : PositiveCount} {completeSupport : List.length distinctions = SFT.Physics.CapabilityValues.PositiveCount.value support} {conditions : HeldLabel} {energyConditions : ∀ (r : SFT.Chemistry.ReactionThermochemistry.Record), r ∈ energy → SFT.Chemistry.ReactionThermochemistry.Raw.conditions (SFT.Chemistry.ReactionThermochemistry.Record.raw r) = conditions} {mechanism_1 : SFT.Chemistry.ReactionMechanism.Mechanism} {steps_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {completeSteps_1 : List.map SFT.Chemistry.ReactionMechanism.BoundStep.step steps_1 = SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw mechanism_1)} {energy_1 : List SFT.Chemistry.ReactionThermochemistry.Record} {completeEnergy_1 : List.map (fun r => SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionThermochemistry.Record.reaction r)) energy_1 = List.map (fun s => SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction s)) steps_1} {distinctions_1 : List HeldLabel} {support_1 : PositiveCount} {completeSupport_1 : List.length distinctions_1 = SFT.Physics.CapabilityValues.PositiveCount.value support_1} {conditions_1 : HeldLabel} {energyConditions_1 : ∀ (r : SFT.Chemistry.ReactionThermochemistry.Record), r ∈ energy_1 → SFT.Chemistry.ReactionThermochemistry.Raw.conditions (SFT.Chemistry.ReactionThermochemistry.Record.raw r) = conditions_1} (h : Path.mk mechanism steps completeSteps energy completeEnergy distinctions support completeSupport conditions energyConditions = Path.mk mechanism_1 steps_1 completeSteps_1 energy_1 completeEnergy_1 distinctions_1 support_1 completeSupport_1 conditions_1 energyConditions_1) :
    mechanism = mechanism_1 ∧ steps = steps_1 ∧ energy = energy_1 ∧ distinctions = distinctions_1 ∧ support = support_1 ∧ conditions = conditions_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Path.mk.inj_iff {mechanism : SFT.Chemistry.ReactionMechanism.Mechanism} {steps : List SFT.Chemistry.ReactionMechanism.BoundStep} {completeSteps : List.map SFT.Chemistry.ReactionMechanism.BoundStep.step steps = SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw mechanism)} {energy : List SFT.Chemistry.ReactionThermochemistry.Record} {completeEnergy : List.map (fun r => SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionThermochemistry.Record.reaction r)) energy = List.map (fun s => SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction s)) steps} {distinctions : List HeldLabel} {support : PositiveCount} {completeSupport : List.length distinctions = SFT.Physics.CapabilityValues.PositiveCount.value support} {conditions : HeldLabel} {energyConditions : ∀ (r : SFT.Chemistry.ReactionThermochemistry.Record), r ∈ energy → SFT.Chemistry.ReactionThermochemistry.Raw.conditions (SFT.Chemistry.ReactionThermochemistry.Record.raw r) = conditions} {mechanism_1 : SFT.Chemistry.ReactionMechanism.Mechanism} {steps_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {completeSteps_1 : List.map SFT.Chemistry.ReactionMechanism.BoundStep.step steps_1 = SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw mechanism_1)} {energy_1 : List SFT.Chemistry.ReactionThermochemistry.Record} {completeEnergy_1 : List.map (fun r => SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionThermochemistry.Record.reaction r)) energy_1 = List.map (fun s => SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction s)) steps_1} {distinctions_1 : List HeldLabel} {support_1 : PositiveCount} {completeSupport_1 : List.length distinctions_1 = SFT.Physics.CapabilityValues.PositiveCount.value support_1} {conditions_1 : HeldLabel} {energyConditions_1 : ∀ (r : SFT.Chemistry.ReactionThermochemistry.Record), r ∈ energy_1 → SFT.Chemistry.ReactionThermochemistry.Raw.conditions (SFT.Chemistry.ReactionThermochemistry.Record.raw r) = conditions_1} :
    Path.mk mechanism steps completeSteps energy completeEnergy distinctions support completeSupport conditions energyConditions = Path.mk mechanism_1 steps_1 completeSteps_1 energy_1 completeEnergy_1 distinctions_1 support_1 completeSupport_1 conditions_1 energyConditions_1 ↔ mechanism = mechanism_1 ∧ steps = steps_1 ∧ energy = energy_1 ∧ distinctions = distinctions_1 ∧ support = support_1 ∧ conditions = conditions_1 := by
  constructor
  · exact Path.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


-- The source supplies complete condition-bound path support. No target value
-- or imported spontaneity equation enters the comparison.
set_option genInjectivity false in
structure Comparison where
 forward : Path
 reverse : Path
 sameConditions : forward.conditions=reverse.conditions
 forwardStart : String
 forwardEnd : String
 forwardChain : ReactionMechanism.Chain forwardStart forwardEnd forward.mechanism.raw.steps
 reverseChain : ReactionMechanism.Chain forwardEnd forwardStart reverse.mechanism.raw.steps

theorem Comparison.mk.inj {forward reverse : Path} {sameConditions : Path.conditions forward = Path.conditions reverse} {forwardStart forwardEnd : String} {forwardChain : SFT.Chemistry.ReactionMechanism.Chain forwardStart forwardEnd (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw (Path.mechanism forward)))} {reverseChain : SFT.Chemistry.ReactionMechanism.Chain forwardEnd forwardStart (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw (Path.mechanism reverse)))} {forward_1 reverse_1 : Path} {sameConditions_1 : Path.conditions forward_1 = Path.conditions reverse_1} {forwardStart_1 forwardEnd_1 : String} {forwardChain_1 : SFT.Chemistry.ReactionMechanism.Chain forwardStart_1 forwardEnd_1 (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw (Path.mechanism forward_1)))} {reverseChain_1 : SFT.Chemistry.ReactionMechanism.Chain forwardEnd_1 forwardStart_1 (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw (Path.mechanism reverse_1)))} (h : Comparison.mk forward reverse sameConditions forwardStart forwardEnd forwardChain reverseChain = Comparison.mk forward_1 reverse_1 sameConditions_1 forwardStart_1 forwardEnd_1 forwardChain_1 reverseChain_1) :
    forward = forward_1 ∧ reverse = reverse_1 ∧ forwardStart = forwardStart_1 ∧ forwardEnd = forwardEnd_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Comparison.mk.inj_iff {forward reverse : Path} {sameConditions : Path.conditions forward = Path.conditions reverse} {forwardStart forwardEnd : String} {forwardChain : SFT.Chemistry.ReactionMechanism.Chain forwardStart forwardEnd (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw (Path.mechanism forward)))} {reverseChain : SFT.Chemistry.ReactionMechanism.Chain forwardEnd forwardStart (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw (Path.mechanism reverse)))} {forward_1 reverse_1 : Path} {sameConditions_1 : Path.conditions forward_1 = Path.conditions reverse_1} {forwardStart_1 forwardEnd_1 : String} {forwardChain_1 : SFT.Chemistry.ReactionMechanism.Chain forwardStart_1 forwardEnd_1 (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw (Path.mechanism forward_1)))} {reverseChain_1 : SFT.Chemistry.ReactionMechanism.Chain forwardEnd_1 forwardStart_1 (SFT.Chemistry.ReactionMechanism.Raw.steps (SFT.Chemistry.ReactionMechanism.Mechanism.raw (Path.mechanism reverse_1)))} :
    Comparison.mk forward reverse sameConditions forwardStart forwardEnd forwardChain reverseChain = Comparison.mk forward_1 reverse_1 sameConditions_1 forwardStart_1 forwardEnd_1 forwardChain_1 reverseChain_1 ↔ forward = forward_1 ∧ reverse = reverse_1 ∧ forwardStart = forwardStart_1 ∧ forwardEnd = forwardEnd_1 := by
  constructor
  · exact Comparison.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def direction (c : Comparison) := select c.forward.support.value c.reverse.support.value

theorem completeCensusDeterminesDirection (c : Comparison) :
 direction c=select c.forward.distinctions.length c.reverse.distinctions.length := by
 rw [c.forward.completeSupport,c.reverse.completeSupport]
 rfl

theorem completeForwardPreference (c : Comparison)
 (h : c.reverse.distinctions.length<c.forward.distinctions.length) : direction c=some .forward := by
 rw [completeCensusDeterminesDirection]
 exact forwardSelected _ _ h

theorem completeReversePreference (c : Comparison)
 (h : c.forward.distinctions.length<c.reverse.distinctions.length) : direction c=some .reverse := by
 rw [completeCensusDeterminesDirection]
 exact reverseSelected _ _ h

theorem completeTieEmpty (c : Comparison)
 (h : c.forward.distinctions.length=c.reverse.distinctions.length) : direction c=none := by
 rw [completeCensusDeterminesDirection,h]
 exact tieEmpty _

theorem retainedForwardEnergy (c : Comparison) (r : ReactionThermochemistry.Record)
 (_held : r∈c.forward.energy) :
 r.raw.outputSupport.value+r.ledger.released.length=r.raw.inputSupport.value+r.ledger.absorbed.length :=
 ReactionThermochemistry.completeReactionEnergyBalance r

theorem retainedReverseEnergy (c : Comparison) (r : ReactionThermochemistry.Record)
 (_held : r∈c.reverse.energy) :
 r.raw.outputSupport.value+r.ledger.released.length=r.raw.inputSupport.value+r.ledger.absorbed.length :=
 ReactionThermochemistry.completeReactionEnergyBalance r

theorem sameStrictOrderSameDirection (f r f' r' : Nat)
 (forwardOrder : (r<f) ↔ (r'<f')) (reverseOrder : (f<r) ↔ (f'<r')) :
 select f r=select f' r' := by
 by_cases hf : r<f
 · rw [forwardSelected _ _ hf,forwardSelected _ _ (forwardOrder.mp hf)]
 · by_cases hr : f<r
   · rw [reverseSelected _ _ hr,reverseSelected _ _ (reverseOrder.mp hr)]
   · have equal : f=r := Nat.le_antisymm (Nat.le_of_not_gt hf) (Nat.le_of_not_gt hr)
     have hf' : ¬ r'<f' := fun h => hf (forwardOrder.mpr h)
     have hr' : ¬ f'<r' := fun h => hr (reverseOrder.mpr h)
     have equal' : f'=r' := Nat.le_antisymm (Nat.le_of_not_gt hf') (Nat.le_of_not_gt hr')
     rw [equal,equal',tieEmpty,tieEmpty]

theorem changedDirectionRequiresChangedOrder (f r f' r' : Nat)
 (changed : select f r≠select f' r') :
 ¬ ((r<f ↔ r'<f') ∧ (f<r ↔ f'<r')) :=
 fun h => changed (sameStrictOrderSameDirection _ _ _ _ h.1 h.2)

def appendDistinction (p : Path) (d : HeldLabel) : Path where
 mechanism := p.mechanism
 steps := p.steps
 completeSteps := p.completeSteps
 energy := p.energy
 completeEnergy := p.completeEnergy
 distinctions := p.distinctions++[d]
 support := ⟨p.support.value+1,Nat.zero_lt_succ _⟩
 completeSupport := by
  rw [SFT.Foundation.CommonRefinement.appendLength,p.completeSupport]
  rfl
 conditions := p.conditions
 energyConditions := p.energyConditions

theorem successorRetainsEveryDistinction (p : Path) (d old : HeldLabel)
 (held : old∈p.distinctions) : old∈(appendDistinction p d).distinctions :=
 SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

theorem successorKeepsEnergyAndConditions (p : Path) (d : HeldLabel) :
 (appendDistinction p d).energy=p.energy ∧ (appendDistinction p d).conditions=p.conditions := ⟨rfl,rfl⟩

theorem successorExactCount (p : Path) (d : HeldLabel) :
 (appendDistinction p d).support.value=p.support.value+1 := rfl

def originalRaw : Raw := ⟨⟨3,by decide⟩,⟨2,by decide⟩,⟨"reaction-direction","forward",rfl,rfl⟩⟩
theorem originalAdmitted : admit originalRaw=.ok originalRaw := rfl
theorem originalBase : select originalRaw.forwardSupport.value originalRaw.reverseSupport.value=some .forward := rfl
end SFT.Chemistry.ReactionDirection
