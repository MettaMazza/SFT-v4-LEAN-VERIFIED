import SFT.Historical.Derivation
namespace HistoricalApproximation
open HistoricalDerivation SFT.Foundation.ExactOperations

def value (p q : Nat) := p.toFloat / q.toFloat

/-- Preserve the archived fallback, including its last mediant on exhaustion. -/
def mediants (x tolerance : Float) : Nat → Nat → Nat → Nat → Nat → Nat × Nat
 | 0,a,b,c,d => (a+c,b+d)
 | n+1,a,b,c,d =>
   let p := a+c
   let q := b+d
   let v := value p q
   if (v-x).abs ≤ tolerance || n == 0 then (p,q)
   else if v < x then mediants x tolerance n p q c d
   else mediants x tolerance n a b p q

def convergents (target tolerance : Float) :
 Nat → Float → Nat → Nat → Nat → Nat → Option (Nat × Nat)
 | 0,_,_,_,_,_ => none
 | n+1,x,h₀,h₁,k₀,k₁ =>
   let a := x.toUInt64.toNat
   let r := x-a.toFloat
   let h := a*h₁+h₀
   let k := a*k₁+k₀
   if 0<h && h≤k && (value h k-target).abs ≤ tolerance then some (h,k)
   else if r.abs < 1e-12 then none
   else convergents target tolerance n (1/r) h₁ h k₁ k

def approximate (target tolerance : Float) : Option (Nat × Nat) :=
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
