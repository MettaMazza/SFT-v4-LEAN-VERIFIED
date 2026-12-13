import SFT.Host.NatFraction

namespace SFT.Host.RationalArithmetic
open NatFraction

def mul (a b : Rat) := signedRatio (a.num * b.num) (a.den * b.den)

def sub (a b : Rat) :=
 signedRatio (a.num * b.den - b.num * a.den) (a.den * b.den)

def inv (a : Rat) : Rat :=
 match a.num with
 | .ofNat n => ratio a.den n
 | .negSucc n => -(ratio a.den (n+1))

def div (a b : Rat) := mul a (inv b)

scoped instance : OfNat Rat n := ⟨ofInt (Int.ofNat n)⟩
scoped instance : NatCast Rat := ⟨fun n => ofInt (Int.ofNat n)⟩
scoped instance : IntCast Rat := ⟨ofInt⟩
scoped instance : Add Rat := ⟨NatFraction.add⟩
scoped instance : Sub Rat := ⟨sub⟩
scoped instance : Mul Rat := ⟨mul⟩
scoped instance : Div Rat := ⟨div⟩

end SFT.Host.RationalArithmetic
