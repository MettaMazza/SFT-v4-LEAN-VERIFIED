import SFT.Physics.FoldFirstReturn
import SFT.Foundation.FoldCastLaws
import SFT.Mathematics.OrbitOrderExistence
import SFT.Mathematics.OrbitBinaryDepth
import SFT.Biology.HomochiralAmplification
namespace SFT.Biology.SomaticGermlineOrbit
open SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.Host SFT.Physics SFT.Mathematics
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def unit (d : Nat) (positive : 0<d) : Part := normalizePart 1 d (by decide) positive
def seed (a q : Nat) (positive : 0<q) : Part :=
 unit (2^a*q) (Nat.mul_pos (Nat.pow_pos (by decide)) positive)
def transient : Nat → Part → List Part × Part
 | 0,p => ([],p)
 | n+1,p => let next := foldPart p; let rest := transient n next; (next::rest.1,rest.2)
def partValue (p : Part) : Canonical.Value :=
 .object [("numerator",.integer (.ofNat p.numerator)),("denominator",.integer (.ofNat p.denominator))]
def record (a q : Nat) (positive : 0<q) : Except String Canonical.Value := do
 let start := seed a q positive
 let (trace,current) := transient a start
 let germline := unit q positive
 let recurrent ← FoldFirstReturn.firstReturn germline
 return .object [("start",partValue start),("transient",.array (trace.map partValue)),
 ("transient_count",.integer (.ofNat trace.length)),("recurrent_entry",partValue current),
 ("odd_recurrent_orbit",.array (recurrent.map partValue)),("germline_carrier",partValue germline),
 ("germline_transient",.text "structurally-absent")]
def checked (a q : Int) (powerBool oddBool : Bool := false) : Except String Canonical.Value := do
 if powerBool || a<1 then throw "somatic transient requires a positive power"
 if oddBool || q<3 || q.toNat%2!=1 then throw "recurrence carrier requires an odd denominator beyond the Fold fibres"
 if positive : 0<q.toNat then record a.toNat q.toNat positive
 else throw "recurrence carrier requires an odd denominator beyond the Fold fibres"

theorem foldEvenUnit (d : Nat) (positive : 0<d) :
 foldPart (unit (2*d) (Nat.mul_pos (by decide) positive))=unit d positive := by
 unfold unit
 rw [FoldCastLaws.foldNormalized]
 apply FoldCastLaws.normalizationByFactors _ _ 1 d 2
 exact ExactCast.castRetains 2 (2*d) (Nat.mul_pos (by decide) positive) (by
  have h := Nat.mul_le_mul_left 2 positive
  rw [Nat.mul_one] at h
  exact h)
 rfl

theorem foldSeed (a q : Nat) (positive : 0<q) :
 foldPart (seed (a+1) q positive)=seed a q positive := by
 have hs : seed (a+1) q positive = unit (2*(2^a*q)) (Nat.mul_pos (by decide) (Nat.mul_pos (Nat.pow_pos (by decide)) positive)) := by
  unfold seed unit
  apply FoldCastLaws.normalizationByFactors _ _ 1 (2*(2^a*q)) 1
  rfl
  rw [Nat.one_mul,Nat.pow_succ,Nat.mul_comm (2^a) 2,FractionReduction.mulAssoc]
 exact (congrArg foldPart hs).trans (foldEvenUnit _ _)

theorem traceLength (n : Nat) (p : Part) : (transient n p).1.length=n := by
 induction n generalizing p with
 | zero => rfl
 | succ n ih => exact congrArg Nat.succ (ih (foldPart p))

theorem reachesGermline (a q : Nat) (positive : 0<q) :
 (transient a (seed a q positive)).2=unit q positive := by
 induction a with
 | zero =>
  exact FoldCastLaws.normalizationByFactors 1 (2^0*q) 1 q 1 (by decide)
   (Nat.mul_pos (Nat.pow_pos (by decide)) positive) (by decide) positive rfl rfl
 | succ a ih =>
  change (transient a (foldPart (seed (a+1) q positive))).2=unit q positive
  rw [foldSeed]
  exact ih

theorem firstOddDenominator (a q : Nat) (positive : 0<q) (odd : q%2=1) :
 (OrbitBinaryDepth.executedDenominator 1 (2^a*q) a)%2=1 ∧
 (∀ k, k<a → (OrbitBinaryDepth.executedDenominator 1 (2^a*q) k)%2=0) ∧
 (∀ k, OrbitBinaryDepth.executedDenominator 1 (2^a*q) (a+k)=q) :=
 OrbitBinaryDepth.firstOddDenominatorAtDepth 1 q a positive odd (OrbitBinaryDepth.gcdOneLeft _)

theorem retainedFirstReturn (q : Nat) (positive : 0<q) (trace : List Part)
 (returned : FoldFirstReturn.firstReturn (unit q positive)=.ok trace) :
 GeneratorThreeDerivation.FirstReturn (unit q positive) trace :=
 FoldFirstReturn.nativeFirstReturn _ _ returned
theorem germlineFirstPeriod (q : Nat) (positive : 0<q) (odd : q%2=1) :
 ∃ k, OrbitOrderIdentity.FirstReducedReturn 1 q k ∧ k≤q := by
 obtain ⟨k,_,first,bound⟩ := OrbitOrderExistence.firstOrderExists q positive odd
 exact ⟨k,(OrbitOrderIdentity.firstReturnIffFirstOrder 1 q k positive (OrbitBinaryDepth.gcdOneLeft q)).mpr first,bound⟩
end SFT.Biology.SomaticGermlineOrbit
