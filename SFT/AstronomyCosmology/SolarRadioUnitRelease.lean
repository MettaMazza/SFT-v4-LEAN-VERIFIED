import SFT.Mathematics.ExactRatioRelations
import SFT.Host.Canonical
namespace SFT.AstronomyCosmology.SolarRadioUnitRelease
open SFT.Foundation.ExactOperations SFT.Foundation.FractionReduction
open SFT.Mathematics.ExactRatioRelations SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def size (k : Nat) : Nat := 2^k
def share (k : Nat) : PositiveFraction := ratio 1 (size k) (by decide) (Nat.pow_pos (by decide))
def product (k : Nat) : PositiveFraction :=
 normalizePositive (size k*(share k).numerator) (share k).denominator
  (Nat.mul_pos (Nat.pow_pos (by decide)) (share k).positive)
  (Nat.pos_of_ne_zero (share k).denominatorNonzero)
def productCheck (k : Nat) : Bool := (product k).numerator==1 && (product k).denominator==1
def fractionValue (q : PositiveFraction) : Canonical.Value := .object [
 ("numerator",.integer (.ofNat q.numerator)),("denominator",.integer (.ofNat q.denominator))]
def whole : PositiveFraction := ratio 1 1 (by decide) (by decide)
def rowValue (k : Nat) : Canonical.Value := .array [
 .integer (.ofNat k),.integer (.ofNat (size k)),fractionValue (share k),fractionValue whole]
def depths (depth : Nat) : List Nat := (List.range depth).map (fun i => i+1)
def exponent : Nat := 1
def record (depth : Nat) : Canonical.Value := .object [
 ("rows",.array ((depths depth).map rowValue)),
 ("all_products_one",.boolean ((depths depth).all productCheck)),("exponent",.integer (.ofNat exponent))]
def release (depth : Int := 10) : Except String Canonical.Value :=
 if depth<1 then .error "positive generated depth required" else .ok (record depth.toNat)

theorem positiveSize (k : Nat) : 0<size k := Nat.pow_pos (by decide)
theorem binarySuccessor (k : Nat) : size (k+1)=size k*2 := Nat.pow_succ 2 k
theorem inverseCounts (k : Nat) : size k*(share k).numerator=(share k).denominator := by
 have h := ratioValue 1 (size k) (by decide) (positiveSize k)
 change 1*(share k).denominator=(share k).numerator*size k at h
 exact (Nat.mul_comm _ _).trans (h.symm.trans (Nat.one_mul _))
theorem unitProductAtEveryDepth (k : Nat) : (product k).numerator=1 ∧ (product k).denominator=1 :=
 (normalizationOneIff _ _ _ _).mpr (inverseCounts k)
theorem productCheckPassed (k : Nat) : productCheck k=true := by
 unfold productCheck
 rw [(unitProductAtEveryDepth k).1,(unitProductAtEveryDepth k).2]
 rfl
theorem everyGeneratedProductOne (depth : Nat) : (depths depth).all productCheck=true := by
 have allHeld (ks : List Nat) : ks.all productCheck=true := by
  induction ks with
  | nil => rfl
  | cons k ks ih =>
   change productCheck k && ks.all productCheck=true
   rw [productCheckPassed,ih]
   rfl
 exact allHeld (depths depth)
theorem completeDepthCount (depth : Nat) : (depths depth).length=depth := by
 have mapLength (xs : List Nat) : (xs.map (fun i => i+1)).length=xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact congrArg Nat.succ ih
 have loopLength (n : Nat) (acc : List Nat) : (List.range.loop n acc).length=n+acc.length := by
  induction n generalizing acc with
  | zero => exact (Nat.zero_add _).symm
  | succ n ih =>
   change (List.range.loop n (n::acc)).length=(n+1)+acc.length
   rw [ih]
   exact (Nat.add_assoc n acc.length 1).symm.trans (Nat.succ_add n acc.length).symm
 exact (mapLength (List.range depth)).trans ((loopLength depth []).trans (Nat.add_zero depth))
theorem tenOriginalDepths : depths 10=[1,2,3,4,5,6,7,8,9,10] := rfl
theorem exponentOne : exponent=1 := rfl
theorem nonpositiveRejected (depth : Int) (h : depth<1) : release depth=.error "positive generated depth required" := by
 unfold release
 rw [if_pos h]
end SFT.AstronomyCosmology.SolarRadioUnitRelease
