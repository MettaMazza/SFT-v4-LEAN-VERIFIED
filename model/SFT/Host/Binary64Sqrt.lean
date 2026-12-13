import SFT.Host.DarwinTrig

namespace SFT.Host.Binary64

/-- Pick the floor square root one bit at a time, from high to low. -/
private def rootBits (n : Nat) : Nat → Nat → Nat
  | 0, acc => acc
  | k+1, acc =>
    let trial := acc + 2^k
    rootBits n k (if trial*trial ≤ n then trial else acc)

/-- IEEE binary64 square root, including signed zero and canonical NaN. -/
def sqrtBits (bits : UInt64) : UInt64 :=
  let raw := bits.toNat
  if raw % 2^63 == 0 then bits else
  if raw ≥ 2^63 then 0x7ff8000000000000 else
  match finite? bits with
  | none => if raw == 2047*2^52 then bits else 0x7ff8000000000000
  | some x =>
    let top := ((x.coefficient.log2 : Int) + x.exponent) / 2
    -- The scaled root lies in [2^52, 2^53); the binary shift is nonnegative.
    let n := x.coefficient * 2^(x.exponent + 104 - 2*top).toNat
    let lo := rootBits n 53 0
    let midpoint := 2*lo+1
    -- The radicand is an integer, so 4*n can never equal this odd square.
    let rounded := if midpoint*midpoint < 4*n then lo+1 else lo
    UInt64.ofNat ((top+1023).toNat * 2^52 + (rounded-2^52))

end SFT.Host.Binary64
