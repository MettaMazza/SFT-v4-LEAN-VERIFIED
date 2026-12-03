import SFT.Physics.VacuumCovariation
import SFT.Physics.VacuumSpectrum
namespace SFT.Physics.VacuumPositiveFloor
open SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactOperations
open SFT.Mathematics.FoldScalar
open VacuumLocalDrive (PartInput positivePart positiveCount magnitude)
open GeneratorOperations (CountInput)
def support : Nat → Nat
 | 0 => 2
 | k+1 => support k+support k
theorem supportPositive (k : Nat) : 0<support k := by
 induction k with
 | zero => decide
 | succ k ih => exact Nat.add_pos_left ih _
theorem supportFormula (k : Nat) : support k=2^(k+1) := by
 induction k with
 | zero => rfl
 | succ k ih =>
  change support k+support k=2^((k+1)+1)
  rw [ih]
  exact (Nat.mul_two (2^(k+1))).symm.trans (Nat.pow_succ 2 (k+1)).symm
def floor (k : Nat) : PositiveFraction := normalizePositive 1 (support k) (by decide) (supportPositive k)
def finiteDepthFloor (depth : CountInput) : Except String PositiveFraction := do
 let k ← positiveCount depth
 pure (floor k)
def bound (carrier : Part) (depth : Nat) : Except String Part :=
 if leftCross (magnitude carrier) (floor depth)<rightCross (magnitude carrier) (floor depth) then
  .error "the driven carrier lies below its registered finite-depth floor"
 else .ok carrier
def boundedDrivenCarrier (carrier : PartInput) (depth : CountInput) : Except String Part := do
 let held ← positivePart carrier
 let k ← positiveCount depth
 bound held k
theorem finiteDepthAccepted (n : Nat) : finiteDepthFloor (.integer (.ofNat (n+1)))=.ok (floor (n+1)) := rfl
theorem zeroDepthRejected : finiteDepthFloor (.integer 0)=.error "a depth or act count must be positive" := rfl
theorem booleanDepthRejected (b : Bool) : finiteDepthFloor (.boolean b)=.error "a depth or act count must be positive" := rfl
theorem floorPositive (k : Nat) : 0<(floor k).numerator := (floor k).positive
theorem exactFloorValue (k : Nat) : (floor k).denominator=(floor k).numerator*2^(k+1) := by
 have h:=normalizedValuePreserved 1 (support k) (by decide) (supportPositive k)
 change 1*(floor k).denominator=(floor k).numerator*support k at h
 rw [Nat.one_mul,supportFormula] at h
 exact h
private theorem normalizedSameDenominator (d e : Nat) (hd : 0<d) (he : 0<e) (same : d=e) :
 normalizePositive 1 d (by decide) hd=normalizePositive 1 e (by decide) he := by
 cases same
 rfl
theorem sourceOscillatorFloor (k : Nat) : floor k=VacuumSpectrum.level (2^k) 0 (Nat.pow_pos (by decide)) :=
 normalizedSameDenominator (support k) (2^k*2) (supportPositive k)
 (Nat.mul_pos (Nat.pow_pos (by decide)) (by decide)) ((supportFormula k).trans (Nat.pow_succ 2 k))
theorem completeBinarySupport (k : Nat) : (VacuumSpectrum.levels k).length=2^k := VacuumSpectrum.completeCardinality k
theorem successorSupport (k : Nat) : support (k+1)=support k+support k := rfl
theorem acceptedBound (p : Part) (k : Nat)
 (h : ¬ leftCross (magnitude p) (floor k)<rightCross (magnitude p) (floor k)) : bound p k=.ok p := by
 unfold bound
 rw [ite_eq_right h]
theorem rejectedBelowFloor (p : Part) (k : Nat)
 (h : leftCross (magnitude p) (floor k)<rightCross (magnitude p) (floor k)) :
 bound p k=.error "the driven carrier lies below its registered finite-depth floor" := by
 unfold bound
 rw [ite_eq_left h]
theorem pairedFloor (p : Part) (k : Nat) : bound (VacuumCovariation.pair p).vacuum k=bound (VacuumCovariation.pair p).inertia k := rfl
theorem depthOne : ((floor 1).numerator,(floor 1).denominator)=(1,4) := rfl
theorem depthThree : ((floor 3).numerator,(floor 3).denominator)=(1,16) := rfl
theorem originalBound : bound VacuumLocalDrive.quarter 3=.ok VacuumLocalDrive.quarter := rfl
theorem originalBelowRejected : bound (normalizePart 1 32 (by decide) (by decide)) 3=
 .error "the driven carrier lies below its registered finite-depth floor" := rfl
end SFT.Physics.VacuumPositiveFloor
