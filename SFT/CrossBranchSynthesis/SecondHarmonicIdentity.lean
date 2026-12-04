import SFT.EarthEnvironment.TippingFoldLock
namespace SFT.CrossBranchSynthesis.SecondHarmonicIdentity
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations ExactValueIdentity FoldDynamics FoldCastLaws HalfOneDerivation
open SFT.EarthEnvironment.TippingFoldLock (partValue)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def parts : List Part := [normalizePart 1 16 (by decide) (by decide),normalizePart 1 8 (by decide) (by decide),normalizePart 1 4 (by decide) (by decide),halfOne]
def rows : List (Part × Part × PositiveFraction) := parts.map fun p => (p,foldPart p,sumParts p p)
def doublingCheck : Bool := rows.all fun (_,folded,doubled) =>
 folded.numerator == doubled.numerator && folded.denominator == doubled.denominator
def operationCount : Nat := 2
def countCheck : Bool := operationCount == 2
def positiveValue (p : PositiveFraction) : Canonical.Value := .object [
 ("numerator",.integer (.ofNat p.numerator)),("denominator",.integer (.ofNat p.denominator))]
def record : Canonical.Value := .object [
 ("rows",.array (rows.map fun (p,f,d) => .array [partValue p,partValue f,positiveValue d])),
 ("all_exact_doubling_before_or_at_completion",.boolean doublingCheck),
 ("operation_count",.integer (.ofNat operationCount))]
theorem originalDoublingWitness : doublingCheck=true := rfl
theorem originalCountWitness : countCheck=true := rfl
theorem allOriginalRows : rows.length=4 := rfl
theorem exactCopyCount : operationCount=2 := rfl
theorem exactBeforeOrAtCompletion (p : Part) (half : p.numerator+p.numerator ≤ p.denominator) :
 foldPart p=normalizePart (p.numerator+p.numerator) p.denominator
 (Nat.add_pos_left p.positive _) half :=
 castNormalizedAdmitted _ _ _ (denominatorPositive p) half
theorem sourceSumEqualsFold (p : Part) (half : p.numerator+p.numerator ≤ p.denominator) :
 (foldPart p).numerator=(sumParts p p).numerator ∧
 (foldPart p).denominator=(sumParts p p).denominator := by
 have positive := Nat.add_pos_left (Nat.mul_pos p.positive (denominatorPositive p)) (p.numerator*p.denominator)
 have bound : p.numerator*p.denominator+p.numerator*p.denominator ≤ p.denominator*p.denominator := by
  rw [Nat.mul_comm p.numerator p.denominator,← Nat.mul_add]
  exact Nat.mul_le_mul_left p.denominator half
 have scaled := normalizationByFactors
  (p.numerator*p.denominator+p.numerator*p.denominator) (p.denominator*p.denominator)
  (p.numerator+p.numerator) p.denominator p.denominator positive bound (Nat.add_pos_left p.positive _) half
  (by rw [Nat.mul_add,Nat.mul_comm p.denominator p.numerator]) rfl
 have same := (exactBeforeOrAtCompletion p half).trans scaled.symm
 exact ⟨congrArg Part.numerator same,congrArg Part.denominator same⟩
theorem completedHalf : foldPart halfOne=ExactOperations.one := halfFoldsToOne
theorem fullDoubleAndCast (p : Part) : foldPart p=
 castPositive (normalizePositive (p.numerator+p.numerator) p.denominator
 (Nat.add_pos_left p.positive _) (denominatorPositive p)) := rfl
end SFT.CrossBranchSynthesis.SecondHarmonicIdentity
