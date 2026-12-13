import SFT.Host.DarwinTrig

namespace SFT.Host.Binary64
set_option backward.match.sparseCases false

/-- Scale an exact ratio by a power of two, then round once to nearest even. -/
private def roundedRatio (n d : Nat) (shift : Int) : Nat :=
  match shift with
  | .ofNat k => nearestEven (n * 2^k) d
  | .negSucc k => nearestEven n (d * 2^(k+1))

private def divideFinite (x y : Dyadic) : UInt64 :=
  let sign := signBit (x.negative != y.negative)
  let infinity := UInt64.ofNat (sign + 2047*2^52)
  if x.coefficient == 0 then UInt64.ofNat sign else
  let n := x.coefficient
  let d := y.coefficient
  let estimate := (n.log2 : Int) - d.log2
  let below := n * 2^(-estimate).toNat < d * 2^estimate.toNat
  let exponent := x.exponent - y.exponent
  let top := (if below then estimate-1 else estimate) + exponent
  if top < -1022 then UInt64.ofNat (sign + roundedRatio n d (exponent+1074))
  else if top > 1023 then infinity
  else
    let significand := roundedRatio n d (exponent + 52 - top)
    let biased := (top+1023).toNat
    UInt64.ofNat (sign + biased*2^52 + (significand-2^52))

/-- Round a nonnegative ratio from its integer operands without a preliminary
rounding of either operand. A zero denominator follows IEEE division. -/
def ratioBits (n d : Nat) : UInt64 :=
  if d == 0 then (if n == 0 then 0x7ff8000000000000 else 0x7ff0000000000000)
  else divideFinite ⟨false,n,0⟩ ⟨false,d,0⟩

/-- IEEE binary64 division with the canonical NaN used by Lean's Float model. -/
def divBits (a b : UInt64) : UInt64 :=
  let x := a.toNat % 2^63
  let y := b.toNat % 2^63
  let inf := 2047*2^52
  let sign := signBit ((decide (a.toNat ≥ 2^63)) != (decide (b.toNat ≥ 2^63)))
  if x > inf || y > inf || (x == inf && y == inf) || (x == 0 && y == 0)
    then 0x7ff8000000000000
  else if x == inf || y == 0 then UInt64.ofNat (sign+inf)
  else if y == inf then UInt64.ofNat sign
  else
    match finite? a, finite? b with
    | some lhs, some rhs => divideFinite lhs rhs
    | _, _ => 0x7ff8000000000000

end SFT.Host.Binary64
