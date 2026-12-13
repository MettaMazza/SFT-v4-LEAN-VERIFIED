import SFT.Host.DarwinTrig

namespace SFT.Host.Binary64
set_option backward.match.sparseCases false
private def inf : Nat := 2047*2^52
private def absWord (a : UInt64) : Nat := a.toNat % 2^63
private def hasSign (a : UInt64) : Bool := decide (a.toNat ≥ 2^63)
private def nanWord : UInt64 := 0x7ff8000000000000
private def withSign (sgn : Bool) (mag : Nat) : UInt64 := UInt64.ofNat (signBit sgn + mag)

def negBits (a : UInt64) : UInt64 :=
  if absWord a > inf then nanWord else withSign (!hasSign a) (absWord a)

private def aligned (d : Dyadic) (e : Int) : Int :=
  let n : Int := d.coefficient * 2^(d.exponent-e).toNat
  if d.negative then -n else n

/-- Align both exact dyadics before rounding their sum to binary64. -/
def addBits (a b : UInt64) : UInt64 :=
  let x := absWord a
  let y := absWord b
  if x > inf || y > inf then nanWord
  else if x == inf then
    if y == inf && hasSign a != hasSign b then nanWord else a
  else if y == inf then b
  else match finite? a, finite? b with
    | some u, some v =>
      let e := if u.exponent < v.exponent then u.exponent else v.exponent
      let z := aligned u e + aligned v e
      let sgn := z < 0 || (decide (z = 0) && u.negative && v.negative)
      encode ⟨sgn, z.natAbs, e⟩
    | _, _ => nanWord

def subBits (a b : UInt64) : UInt64 := addBits a (negBits b)

/-- Multiply integer significands and add exponents before the single rounding. -/
def mulBits (a b : UInt64) : UInt64 :=
  let x := absWord a
  let y := absWord b
  let sgn := hasSign a != hasSign b
  if x > inf || y > inf then nanWord
  else if x == inf || y == inf then
    if x == 0 || y == 0 then nanWord else withSign sgn inf
  else match finite? a, finite? b with
    | some u, some v => encode ⟨sgn, u.coefficient*v.coefficient, u.exponent+v.exponent⟩
    | _, _ => nanWord

/-- Signed zeros compare equal. A NaN compares unequal to every word. -/
def equalBits (a b : UInt64) : Bool :=
  let x := absWord a
  let y := absWord b
  x ≤ inf && y ≤ inf && (a.toNat == b.toNat || (x == 0 && y == 0))

end SFT.Host.Binary64
