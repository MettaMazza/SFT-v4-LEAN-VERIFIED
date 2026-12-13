import SFT.Host.Binary64Scalar
import SFT.Historical.Derivation
set_option backward.match.sparseCases false
open SFT.Host.Binary64 (Scalar)
namespace HistoricalApproximation
open HistoricalDerivation SFT.Foundation.ExactOperations

-- Float.toUInt64 truncates toward zero and saturates. Float.round first
-- rounds halfway cases away from zero when the source requests it.
def unsigned (v : Scalar) (nearest : Bool) : Nat :=
 match SFT.Host.Binary64.finite? v.bits with
 | none => if v.bits.toNat == 0x7ff0000000000000 then 2^64-1 else 0
 | some d =>
  if d.negative then 0 else
  let up := d.coefficient * 2^d.exponent.toNat
  let down := 2^(-d.exponent).toNat
  min (2^64-1) ((up + (if nearest then down/2 else 0))/down)

def value (p q : Nat) := (Scalar.ofNat p) / (Scalar.ofNat q)

/-- Preserve the archived fallback, including its last mediant on exhaustion. -/
def mediants (x tolerance : Scalar) : Nat → Nat → Nat → Nat → Nat → Nat × Nat
 | 0,a,b,c,d => (a+c,b+d)
 | n+1,a,b,c,d =>
   let p := a+c
   let q := b+d
   let v := value p q
   if (v-x).abs ≤ tolerance || n == 0 then (p,q)
   else if v < x then mediants x tolerance n p q c d
   else mediants x tolerance n a b p q

def convergents (target tolerance : Scalar) :
 Nat → Scalar → Nat → Nat → Nat → Nat → Option (Nat × Nat)
 | 0,_,_,_,_,_ => none
 | n+1,x,h₀,h₁,k₀,k₁ =>
   let a := unsigned x false
   let r := x-(Scalar.ofNat a)
   let h := a*h₁+h₀
   let k := a*k₁+k₀
   if 0<h && h≤k && (value h k-target).abs ≤ tolerance then some (h,k)
   else if r.abs < 1e-12 then none
   else convergents target tolerance n (1/r) h₁ h k₁ k

def approximate (target tolerance : Scalar) : Option (Nat × Nat) :=
 if target ≤ 0 || target > 1 then none
 else match convergents target tolerance 20 target 0 1 1 0 with
   | some pair => some pair
   | none => some (mediants target tolerance 1000 0 1 1 1)

-- The original target is a floating value. These integer inequalities also
-- give signed error bounds throughout the displayed decimal interval.
theorem quarterBounds :
 7853981633974483*452 < 355*10000000000000000 ∧
 (355*10000000000000000-7853981633974482*452)*100000 < 452*10000000000000000 ∧
 7853981633974483*14 < 11*10000000000000000 ∧
 (11*10000000000000000-7853981633974482*14)*1000 < 14*10000000000000000 := by decide
end HistoricalApproximation
