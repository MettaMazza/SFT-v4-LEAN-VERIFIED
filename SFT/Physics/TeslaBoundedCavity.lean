import SFT.Physics.MechanicalConstraintOscillation
import SFT.Physics.CapabilityValues
import SFT.Mathematics.ExactRatioRelations
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.TeslaBoundedCavity
abbrev Count := CapabilityValues.PositiveCount
-- Pinned tesla_resonance_family_law_v1.py: bounded_round_trip,
-- bounded_mode_period and complete_bounded_mode_prefix.
def roundTrip (cells : Count) : Nat := cells.value+cells.value
def modePeriod (cells mode : Count) : Nat := roundTrip cells*mode.value
def modePrefix (cells depth : Count) : List Nat :=
 (SFT.Foundation.CommonRefinement.indices depth.value).map (fun index=>roundTrip cells*(index+1))
def successor (cells : Count) : Count := ⟨cells.value+1,Nat.zero_lt_succ _⟩
theorem roundTripPositive (cells : Count) : 0<roundTrip cells :=
 Nat.add_pos_left cells.positive _
theorem modePositive (cells mode : Count) : 0<modePeriod cells mode :=
 Nat.mul_pos (roundTripPositive cells) mode.positive
theorem twoHeldTraversals (cells : Count) : roundTrip cells=2*cells.value :=
 (Nat.two_mul cells.value).symm
theorem successorAddsTwo (cells : Count) : roundTrip (successor cells)=roundTrip cells+2 := by
 change (cells.value+1)+(cells.value+1)=(cells.value+cells.value)+2
 change Nat.succ (Nat.succ cells.value+cells.value)=Nat.succ (Nat.succ (cells.value+cells.value))
 exact congrArg Nat.succ (Nat.succ_add _ _)
theorem distinctModeIndices (cells left right : Count)
 (same : modePeriod cells left=modePeriod cells right) : left.value=right.value :=
 SFT.Mathematics.ExactRatioRelations.cancelPositive (roundTrip cells) left.value right.value
 (roundTripPositive cells) same
theorem boundaryReturn {Support : Type} (o : MechanicalConstraintOscillation.Oscillation Support) :
 o.last.carrier=o.first.carrier := MechanicalConstraintOscillation.forcedCarrierReturn o
theorem oneBoundaryInsufficient {Support : Type} (o : MechanicalConstraintOscillation.Oscillation Support) :
 o.middle.carrier≠o.first.carrier := MechanicalConstraintOscillation.intermediateCarrierDistinct o
theorem heldTraversalCost {Support : Type} (o : MechanicalConstraintOscillation.Oscillation Support)
 (cells : Count) : MechanicalEvents.count (MechanicalConstraintOscillation.path o)*cells.value=roundTrip cells := by
 rw [MechanicalConstraintOscillation.exactTransitionCount]
 exact twoHeldTraversals cells |>.symm
theorem everyModeInPrefix (cells depth : Count) (index : Nat) (h:index<depth.value) :
 roundTrip cells*(index+1)∈modePrefix cells depth :=
 SFT.Foundation.Count.TraceDerivation.memMap _ _ _
 (SFT.Foundation.CommonRefinement.everyIndexGenerated depth.value index h)
theorem onlySupportedModes (cells depth : Count) (period : Nat) (h:period∈modePrefix cells depth) :
 ∃ index, index<depth.value ∧ period=roundTrip cells*(index+1) := by
 obtain ⟨index,held,eq⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
 exact ⟨index,SFT.Foundation.CommonRefinement.indexBounded _ _ held,eq.symm⟩
theorem completePrefixCardinality (cells depth : Count) : (modePrefix cells depth).length=depth.value := by
 have length : ∀ n, (SFT.Foundation.CommonRefinement.indices n).length=n := by
  intro n
  induction n with
  | zero=>rfl
  | succ n ih=>
    change ((SFT.Foundation.CommonRefinement.indices n).map Nat.succ).length+1=n+1
    rw [SFT.Foundation.CommonRefinement.mapLength,ih]
 unfold modePrefix
 rw [SFT.Foundation.CommonRefinement.mapLength]
 exact length depth.value
theorem leastGeneratedPeriod (cells mode : Count) : roundTrip cells≤modePeriod cells mode := by
 cases h:mode.value with
 | zero=>exact False.elim (Nat.not_lt_zero _ (h ▸ mode.positive))
 | succ n=>
  change roundTrip cells≤roundTrip cells*mode.value
  rw [h,Nat.mul_succ]
  exact Nat.le_add_left _ _
theorem originalRoundTrip : roundTrip ⟨7,by decide⟩=14 := rfl
theorem originalModePrefix : modePrefix ⟨3,by decide⟩ ⟨4,by decide⟩=[6,12,18,24] := rfl
theorem originalSuccessor : roundTrip ⟨6,by decide⟩+2=roundTrip ⟨7,by decide⟩ := rfl
end SFT.Physics.TeslaBoundedCavity
