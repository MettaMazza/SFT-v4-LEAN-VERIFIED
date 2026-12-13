namespace SFT.Host.Binary64
set_option genInjectivity false in
/-- The input represents (-1)^negative * coefficient * 2^exponent. -/
structure Dyadic where
  negative : Bool
  coefficient : Nat
  exponent : Int

def signBit (negative : Bool) : Nat := if negative then 2^63 else 0

def finite? (bits : UInt64) : Option Dyadic :=
  let n := bits.toNat
  let e : Nat := n / 2^52 % 2048
  let f := n % 2^52
  let negative := decide (n ≥ 2^63)
  if e == 2047 then none
  else if e == 0 then some ⟨negative, f, -1074⟩
  else some ⟨negative, 2^52+f, (e : Int)-1075⟩

/-- Round a nonnegative rational to the nearest integer, choosing the even endpoint at a tie. -/
def nearestEven (n d : Nat) : Nat :=
  let q := n/d
  let twice := 2*(n%d)
  if twice < d then q else if d < twice then q+1 else q + q%2

def scaled (n : Nat) (shift : Int) : Nat :=
  match shift with
  | .ofNat k => n * 2^k
  | .negSucc k => nearestEven n (2^(k+1))

def encode (x : Dyadic) : UInt64 :=
  let sign := signBit x.negative
  if x.coefficient == 0 then UInt64.ofNat sign else
  let top := (x.coefficient.log2 : Int) + x.exponent
  if top < -1022 then UInt64.ofNat (sign + scaled x.coefficient (x.exponent+1074)) else
  if top > 1023 then UInt64.ofNat (sign + 2047*2^52) else
  let sig := scaled x.coefficient (52 - (x.coefficient.log2 : Int))
  let biased := (top+1023).toNat
  if sig == 2^53 then UInt64.ofNat (sign + (biased+1)*2^52)
  else UInt64.ofNat (sign + biased*2^52 + (sig-2^52))

theorem towardLower (n d : Nat) (h : 2*(n%d) < d) : nearestEven n d = n/d := by
 unfold nearestEven
 rw [ite_eq_left h]
theorem towardUpper (n d : Nat) (h : d < 2*(n%d)) : nearestEven n d = n/d+1 := by
 unfold nearestEven
 rw [ite_eq_right (Nat.not_lt_of_ge (Nat.le_of_lt h)),ite_eq_left h]
theorem atTie (n d : Nat) (h : 2*(n%d) = d) : nearestEven n d = n/d+(n/d)%2 := by
 unfold nearestEven
 rw [h,ite_eq_right (Nat.lt_irrefl d),ite_eq_right (Nat.lt_irrefl d)]


private def bits (op : Bool → Bool → Bool) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b => (if op (a%2 == 1) (b%2 == 1) then 1 else 0) + 2*bits op k (a/2) (b/2)
local instance : AndOp UInt64 := ⟨fun a b => UInt64.ofNat (bits (· && ·) 64 a.toNat b.toNat)⟩
local instance : OrOp UInt64 := ⟨fun a b => UInt64.ofNat (bits (· || ·) 64 a.toNat b.toNat)⟩
local instance : XorOp UInt64 := ⟨fun a b => UInt64.ofNat (bits (· != ·) 64 a.toNat b.toNat)⟩
local instance : ShiftLeft UInt64 := ⟨fun a b => UInt64.ofNat (a.toNat * 2^(b.toNat%64))⟩
local instance : ShiftRight UInt64 := ⟨fun a b => UInt64.ofNat (a.toNat / 2^(b.toNat%64))⟩
local instance : BEq UInt64 := ⟨fun a b => a.toNat == b.toNat⟩
local instance : BEq Int := ⟨fun a b => decide (a = b)⟩

private def magnitude (a : UInt64) := a &&& 0x7fffffffffffffff
private def signMask : UInt64 := 0x8000000000000000
private def negative (a : UInt64) := decide (a.toNat ≥ 2^63)
/-- Callers supply finite operands in the reduction and polynomial steps. -/
private def decodeFinite (a : UInt64) : Dyadic :=
  let e : Nat := (magnitude a).toNat / 2^52
  let f := a.toNat % 2^52
  if e == 0 then ⟨negative a, f,-1074⟩ else ⟨negative a,2^52+f,(e : Int)-1075⟩

private def signed (x : Dyadic) (bottom : Int) : Int :=
  let n : Int := Int.ofNat (x.coefficient * 2^(x.exponent-bottom).toNat)
  if x.negative then -n else n

private def addExact (x y : Dyadic) : Dyadic :=
  let bottom := if x.exponent < y.exponent then x.exponent else y.exponent
  let total := signed x bottom + signed y bottom
  ⟨total < 0 || (total == 0 && x.negative && y.negative), total.natAbs, bottom⟩
private def product (x y : Dyadic) : Dyadic :=
  ⟨x.negative != y.negative,x.coefficient*y.coefficient,x.exponent+y.exponent⟩
private def plus (a b : UInt64) := encode (addExact (decodeFinite a) (decodeFinite b))
private def minus (a b : UInt64) := plus a (b ^^^ signMask)
private def mul (a b : UInt64) := encode (product (decodeFinite a) (decodeFinite b))
private def fma (a b c : UInt64) :=
  encode (addExact (product (decodeFinite a) (decodeFinite b)) (decodeFinite c))
private def roundInt (a : UInt64) : Int :=
  let x := decodeFinite a
  let v := Int.ofNat (scaled x.coefficient x.exponent)
  if x.negative then -v else v
private def signOf (v : UInt64) := v &&& signMask
private def sinePoly (z : UInt64) : UInt64 :=
  let v := fma z 0x3de5d8fd1fd19ccd 0xbe5ae5e5a9291f5d
  let v := fma z v 0x3ec71de3567d48a1
  let v := fma z v 0xbf2a01a019bfdf03
  let v := fma z v 0x3f8111111110f7d0
  let v := fma z v 0xbfc5555555555548
  v
private def cosinePoly (z : UInt64) : UInt64 :=
  let v := fma z 0xbda8fa49a0861a9b 0x3e21ee9d7b4e3f05
  let v := fma z v 0xbe927e4f7eac4bc6
  let v := fma z v 0x3efa01a019c844f5
  let v := fma z v 0xbf56c16c16c14f91
  let v := fma z v 0x3fa555555555554b
  let v := fma z v 0xbfe0000000000000
  v

private def sineFinish (hi lo mask : UInt64) : UInt64 :=
  let a := plus hi lo
  let z := mul a a
  (plus (fma a (mul z (sinePoly z)) lo) hi) ^^^ mask
private def cosineFinish (z mask : UInt64) : UInt64 := fma z (cosinePoly z) 0x3ff0000000000000 ^^^ mask
private def cosineSplit (hi lo mask : UInt64) : UInt64 :=
  let cross := mul hi lo
  cosineFinish (fma hi hi (plus cross cross)) mask

private def middle (cosine : Bool) (a : UInt64) : UInt64 :=
  let x := if cosine then magnitude a else a
  let q := roundInt (mul x 0x3fe45f306dc9c883)
  let qf := encode ⟨q < 0,q.natAbs,0⟩
  let r := minus x (mul qf 0x3ff921fb54440000)
  let correction := mul qf 0x3d868c234c4c0000
  let hi := minus r correction
  let lo := minus (minus (minus r hi) correction) (mul qf 0x3b298a2e03707345)
  let k := UInt64.ofNat (q % 4).toNat
  let mask := if cosine then (k ^^^ (k >>> 1)) <<< 63 else (k <<< 62) &&& signMask
  if (k.toNat % 2 == 0) == cosine then cosineSplit hi lo mask else sineFinish hi lo mask
private def reductionWords : Array UInt64 := #[0x35fdafd88fc6ae84, 0x9e839cfbc5294975, 0xba93dd63f5f2f8bd, 0xa7a31fb34f2ff516, 0xb69b3f6793e584db, 0xf79788c5ad05368f, 0x8ffc4bffef02cc07, 0x4e422fc5defc941d, 0x9cc8eb1cc1a99cfa, 0x74ce38135a2fbf20, 0x74411afa975da242, 0x7f0ef58e5894d39f, 0x324977504e8c90e, 0xdb92371d2126e970, 0xff28b1d5ef5de2b0, 0x6db14acc9e21c820, 0xfe13abe8fa9a6ee0, 0x517cc1b727220a94, 0x0]

private def upperProduct (a b : UInt64) : UInt64 := UInt64.ofNat (a.toNat*b.toNat / 2^64)
private def leadingZeros (x : UInt64) : UInt64 :=
  if x == 0 then 64 else UInt64.ofNat (63-x.toNat.log2)

private def large (cosine : Bool) (a : UInt64) : UInt64 :=
  let exponent := (magnitude a).toNat / 2^52 - 1023
  let i := 15-exponent/64
  let shift := UInt64.ofNat (exponent%64)
  let first := reductionWords.getD i 0
  let second := reductionWords.getD (i+1) 0
  let third := reductionWords.getD (i+2) 0
  let fourth := reductionWords.getD (i+3) 0
  let mix := fun (lower upper : UInt64) => if shift == 0 then upper
    else (upper <<< shift) ||| (lower >>> (64-shift))
  let mantissa := signMask ||| (a <<< 11)
  let low0 := upperProduct (mix first second) mantissa
  let low := low0 + mix second third * mantissa
  let high := upperProduct (mix second third) mantissa + mix third fourth * mantissa +
    (if low.toNat < low0.toNat then 1 else 0)
  let quadrant := signOf ((high <<< 2) ^^^ (high <<< 1))
  let mask := if cosine then signOf (high ^^^ (high <<< 1)) else signOf (a ^^^ high)
  let invert := if signOf (high <<< 2) == 0 then 0 else (0xffffffffffffffff : UInt64)
  let head := (high ^^^ invert) &&& 0x1fffffffffffffff
  let zeros := leadingZeros head
  let normalized := (head <<< zeros) ||| ((low ^^^ invert) >>> (64-zeros))
  let v := upperProduct 0xc90fdaa22168c235 normalized
  if (quadrant == 0) == cosine then
    let z := encode ⟨false,(upperProduct v v).toNat,-58⟩ - ((zeros+zeros) <<< 52)
    cosineFinish z mask
  else
    let expBits := zeros <<< 52
    let reduced := encode ⟨false,v.toNat,-61⟩ - expBits
    let hi := encode ⟨false,(v &&& 0xffff000000000000).toNat,-61⟩ - expBits
    let lo := encode ⟨false,(v &&& 0xffffffffffff).toNat,-61⟩ - expBits
    let z := mul reduced reduced
    (plus (fma reduced (mul z (sinePoly z)) lo) hi) ^^^ mask

/-- ARM64 libsystem_m, image UUID 0D060230-BD2F-3C8E-ACB9-8A79F5CD8EDE.
    Input and output are the exact binary64 encodings. -/
def trigBits (cosine : Bool) (a : UInt64) : UInt64 :=
  let m := magnitude a
  if m.toNat ≥ 0x7ff0000000000000 then 0x7ff8000000000000
  else if m == 0 then (if cosine then 0x3ff0000000000000 else a)
  else if m.toNat ≤ 0x3fe921fb54442d18 then
    if cosine then cosineSplit m 0 0 else sineFinish 0 a 0
  else if m.toNat < 0x412000013be57a40 then middle cosine a
  else large cosine a

def sinBits (a : UInt64) := trigBits false a
def cosBits (a : UInt64) := trigBits true a

/- ARM64 libsystem_m 0D060230-BD2F-3C8E-ACB9-8A79F5CD8EDE.
   The TM length scale uses pow on a positive integer converted to binary64,
   with exponent round64(1/3). The two reduction tables store binary64
   coefficients, not evaluations of the length scale. -/
namespace LengthPower
private def logCenters : Array (UInt64 × UInt64) := #[
  (0x000000003ff00000, 0x0000000000000000),
  (0xbc0ebef93fefc068, 0x3f8706adaf949f49),
  (0x3bab0b5d3fef81a8, 0x3f96f6435f8f3269),
  (0x3c2ec7643fef445d, 0x3fa11d9d6edefdb8),
  (0x3bbbc33d3fef0871, 0x3fa6aa8c69f82995),
  (0x3b8261bf3feecc32, 0x3fac4a04287d6529),
  (0xbb6669b23fee920f, 0x3fb0e0c68e424ace),
  (0xbc0ca7313fee56ee, 0x3fb3add69167a803),
  (0xbc20d8513fee1e52, 0x3fb6617ac26d3c85),
  (0xbbc630d63fede50f, 0x3fb92246d1c79540),
  (0x3b74d1953fedad92, 0x3fbbd24b77dbb164),
  (0x3c043bb83fed7712, 0x3fbe7af7c8933e03),
  (0x3c6e54c13fed411b, 0x3fc090e9025eddd4),
  (0x3c1ef8a03fed0cfe, 0x3fc1db051c140737),
  (0xbc117e843fecd75d, 0x3fc33127811d49f6),
  (0xbc15ffe33feca3c2, 0x3fc47cbbf2792a04),
  (0x3bf265a13fec72bb, 0x3fc5b9eaf8e6028b),
  (0x3c423d8f3fec404b, 0x3fc70275f1837cd6),
  (0x3c438f233fec0df8, 0x3fc84c8ea3631e5b),
  (0x3bca3acf3febdc79, 0x3fc9937c528da973),
  (0xbb9531f63febac9a, 0x3fcad1d89ecd0361),
  (0x3c6563203feb7d57, 0x3fcc0e457f1a4606),
  (0xbc0c163d3feb4e23, 0x3fcd4c6ec7f0fa9b),
  (0xbbba40e13feb2043, 0x3fce83b51de1e130),
  (0xbbc7e2273feaf2f4, 0x3fcfb929fcb47417),
  (0xbc1c14b63feac4f8, 0x3fd07aa91b2ca230),
  (0x3bd5ff933fea985d, 0x3fd1150405368efc),
  (0x3c1cf38b3fea6c72, 0x3fd1adfba4172d24),
  (0x3c054efc3fea41fc, 0x3fd242d294235c3a),
  (0xbba4d3ba3fea1613, 0x3fd2ddbbfb7f3c85),
  (0xbc5100723fe9ec65, 0x3fd371b8e9222827),
  (0xbc7cd2013fe9c1f1, 0x3fd4096a3fa76078),
  (0x3bdf75713fe999e1, 0x3fd49976c7cfb747),
  (0xbc041a1c3fe971c7, 0x3fd52a89b6126155),
  (0xbbd3ca043fe9495a, 0x3fd5bdb10e1494ce),
  (0x3c039bdd3fe92122, 0x3fd65101a7359962),
  (0x3b93fcad3fe8fa0a, 0x3fd6e11602431b0e),
  (0x3c3c1b243fe8d2f8, 0x3fd771f64145b29f),
  (0x3c2f706a3fe8ada3, 0x3fd7fd3a0cd1729b),
  (0x3bd918b83fe887a8, 0x3fd88bc1f2b8fde1),
  (0xbc2608613fe861f5, 0x3fd91a168bad4093),
  (0xbbfe1d823fe83bac, 0x3fd9ab83601c2e99),
  (0xbc2aee253fe81812, 0x3fda338d65098fbf),
  (0x3c1a69003fe7f4e7, 0x3fdabab52f19a9cb),
  (0xbc0f037e3fe7d08a, 0x3fdb47463d06a5f0),
  (0x3c2340b73fe7adab, 0x3fdbcedccd4da020),
  (0xbbed72fc3fe78ac8, 0x3fdc574b4f99ab6d),
  (0xbc2e1aae3fe7674e, 0x3fdce2d8491411da),
  (0xbc5131033fe74516, 0x3fdd6a3ba17a98be),
  (0xbc118bbe3fe7237e, 0x3fddefe824a6fe07),
  (0x3c2e68a13fe701f8, 0x3fde760f0bc2be8b),
  (0x3c3ea09e3fe6e2c1, 0x3fdef3a91e17bbc9),
  (0xbc6f56bb3fe6c240, 0x3fdf77299fcad5de),
  (0x3c4a86963fe6a196, 0x3fdffc0dbd620500),
  (0xbc25c2883fe6810c, 0x3fe04097743d5c6f),
  (0x3c7fac703fe66156, 0x3fe081d335d14e25),
  (0x3c33a9f83fe6421b, 0x3fe0c26c86b500df),
  (0x3c6397df3fe6239f, 0x3fe101d26a8d3ec4),
  (0x3c4eed683fe6057d, 0x3fe140d32757ef1b),
  (0xbbdc85393fe5e6c8, 0x3fe181602d908fc1),
  (0x3c257ab03fe5c88f, 0x3fe1c1412597d32d),
  (0x3bc639043fe5ac59, 0x3fe1fd31c7e401e5),
  (0x3c5c090a3fe58e2f, 0x3fe23d9f51b99eb2),
  (0x3c167a3e3fe572b0, 0x3fe278a8c472c40f),
  (0xbbf2e2123fe5552c, 0xbfda8f468bea6bab),
  (0x3c50b09f3fe538c4, 0xbfda1401a35e2207),
  (0x3c3d724e3fe51da3, 0xbfd99dad548d5854),
  (0x3bdb2df33fe5014f, 0xbfd9217b478247c6),
  (0x3c7dc05c3fe4e5f6, 0xbfd8a8f65b8148dc),
  (0xbc6280263fe4cb44, 0xbfd832b8e69895b4),
  (0xbc42ec4d3fe4af97, 0xbfd7b78304d09278),
  (0x3be07f8f3fe494df, 0xbfd73ff3131de57a),
  (0x3c5aa8043fe47a6e, 0xbfd6c907a7936f76),
  (0xbc23a9d13fe46037, 0xbfd6528920cd0775),
  (0x3c157e153fe44758, 0xbfd5e190433aef0e),
  (0xbc1c5e8c3fe42d10, 0xbfd56998ac049478),
  (0xbc26d1ef3fe414a2, 0xbfd4f9884d6cfb2f),
  (0x3c57b5cf3fe3faa2, 0xbfd481adba3bc479),
  (0x3c4c44373fe3e1a4, 0xbfd40de517e6879c),
  (0xbc702b7b3fe3c990, 0xbfd39dce8d0c6f05),
  (0x3c7803ce3fe3b1bb, 0xbfd32e56a8c00a1e),
  (0xbc76ff603fe398b0, 0xbfd2b8a31c011109),
  (0x3bd74b4a3fe380a5, 0xbfd24714e481adf7),
  (0x3bd6010c3fe36a2c, 0xbfd1dc7279db548f),
  (0x3c48b8973fe351dc, 0xbfd16889c7153834),
  (0xbc2a84b23fe339e9, 0xbfd0f5cd7fa7752c),
  (0xbbd88c373fe323ac, 0xbfd08ac35435c943),
  (0xbbc6fbf93fe30c53, 0xbfd019dc059d0e54),
  (0x3bf111ca3fe2f6db, 0xbfcf6320a3e9eb20),
  (0xbbfb7cc43fe2e05b, 0xbfce87862d120f6b),
  (0xbbc4f1023fe2ca3a, 0xbfcdae8b05ec1659),
  (0x3c056e0a3fe2b461, 0xbfccd75698d83d8e),
  (0x3bf96f3e3fe29f22, 0xbfcc051d7f25d8c7),
  (0xbbec0f453fe28808, 0xbfcb1f77901c26d4),
  (0xbbf3bc703fe27389, 0xbfca52c7fa334e41),
  (0xbbbf1f003fe25d32, 0xbfc972ab200ae538),
  (0xbc6a2c6d3fe249c6, 0xbfc8aef62d76aa72),
  (0x3c41beab3fe233c6, 0xbfc7d04afe225801),
  (0xbc54f6153fe21f57, 0xbfc70088de1f5b2d),
  (0x3c290e853fe20b41, 0xbfc6336ad8a92825),
  (0xbba6ad5e3fe1f655, 0xbfc55cd01eaa9487),
  (0x3bc5753a3fe1e203, 0xbfc48b713902f7fe),
  (0xbbdbbf393fe1ce6e, 0xbfc3c0cc1d1b1692),
  (0xbb8ae1d33fe1bb6e, 0xbfc2fb577a193876),
  (0xbbd4d76f3fe1a8ac, 0xbfc2379731e9df8f),
  (0x3c0bb1b03fe194f0, 0xbfc168c50866af19),
  (0x3c3a48a53fe18154, 0xbfc09a5bcb833e9e),
  (0x3ba5a0983fe16ed7, 0xbfbfadd6b7f005b1),
  (0x3c0b41903fe15b12, 0xbfbe0a139ddec9d0),
  (0xbc4080e43fe14803, 0xbfbc73a3428818bc),
  (0x3bc9b8cb3fe1358a, 0xbfbae8051978c11b),
  (0xbc2d8b833fe12303, 0xbfb9598fa7feff2b),
  (0xbba7a1293fe11141, 0xbfb7da11dd576bbe),
  (0xbbe388f73fe0fe07, 0xbfb63919388d8212),
  (0x3bedc80c3fe0ed3a, 0xbfb4cb396209a15a),
  (0x3c597adf3fe0da57, 0xbfb32e39f0a97dd1),
  (0x3bfa2e1c3fe0ca09, 0xbfb1c83bbb91b133),
  (0x3b44b8943fe0b80b, 0xbfb03b9bf822af8e),
  (0x3bc4ae6c3fe0a76c, 0xbfad977378a15b0c),
  (0xbc473d493fe095dd, 0xbfaa8b0f9d7eed2f),
  (0x3bfc4c603fe084a8, 0xbfa78b28a5f18eb0),
  (0xbbc08d1e3fe07294, 0xbfa461023c6c2b3f),
  (0x3b9e5abc3fe062fa, 0xbfa1a30ab127d27f),
  (0xbbf9605e3fe05187, 0xbf9d1dafa56778af),
  (0x3bcf176c3fe04027, 0xbf96f5700660f22d),
  (0x3c1200bd3fe02fe4, 0xbf912c35b1e2912e),
  (0xbc1b6a1c3fe01f94, 0xbf86b1027d8347ea),
  (0x3b806a723fe00f11, 0xbf75b2440dc383d5),
  (0x000000003fe00000, 0x0000000000000000)
]

private def expCenters : Array (UInt64 × UInt64) := #[
  (0x3ff0000000000000, 0x0000000000000000),
  (0x3ff0163da9fb3335, 0xbd13a4bc88ab6f0b),
  (0x3ff02c9a3e778061, 0x3ce91137d36a5dac),
  (0x3ff04315e86e7f85, 0x3d079d9482b6e550),
  (0x3ff059b0d3158574, 0xbd04ca556a1b2fa8),
  (0x3ff0706b29ddf6de, 0x3d040ee9a808de1d),
  (0x3ff0874518759bc8, 0xbcd87a10f84f53b7),
  (0x3ff09e3ecac6f383, 0xbd0801b99f4f5b18),
  (0x3ff0b5586cf9890f, 0xbd1106d9ba253401),
  (0x3ff0cc922b7247f7, 0xbd06269675ff4e35),
  (0x3ff0e3ec32d3d1a2, 0xbcb62d2d983e6844),
  (0x3ff0fb66affed31b, 0x3ce2c399e6b423b5),
  (0x3ff11301d0125b51, 0x3d0ec8769e7386f7),
  (0x3ff12abdc06c31cc, 0x3cc7cf4b389b60d3),
  (0x3ff1429aaea92de0, 0x3d09a8cab70c1007),
  (0x3ff15a98c8a58e51, 0xbcf846f8d141b1d0),
  (0x3ff172b83c7d517b, 0x3cf73c5aec1a0547),
  (0x3ff18af9388c8dea, 0x3d0673a724b46d55),
  (0x3ff1a35beb6fcb75, 0xbd03dd2c819e0908),
  (0x3ff1bbe084045cd4, 0x3d107b9a3e9b6a86),
  (0x3ff1d4873168b9aa, 0xbd136c3949dfc34e),
  (0x3ff1ed5022fcd91d, 0x3d07039d1ea652dc),
  (0x3ff2063b88628cd6, 0xbd03118ae698d206),
  (0x3ff21f49917ddc96, 0xbcf7c551db68456f),
  (0x3ff2387a6e756238, 0xbd1045c6a6d3eecb),
  (0x3ff251ce4fb2a63f, 0xbd00db2bd14acf32),
  (0x3ff26b4565e27cdd, 0xbcf77bf4b6a48214),
  (0x3ff284dfe1f56381, 0x3d1063b457a17edb),
  (0x3ff29e9df51fdee1, 0xbcfb5d8e0885ab1b),
  (0x3ff2b87fd0dad990, 0x3cb5038687737bee),
  (0x3ff2d285a6e4030b, 0xbd03a1fee8c9225c),
  (0x3ff2ecafa93e2f56, 0xbce5b2c9eff60911),
  (0x3ff306fe0a31b715, 0xbcfbd9046b69ea24),
  (0x3ff32170fc4cd831, 0xbd000e3e54fb7d75),
  (0x3ff33c08b26416ff, 0xbd06fc3180aac683),
  (0x3ff356c55f929ff1, 0x3d005491f94cc017),
  (0x3ff371a7373aa9cb, 0x3d0a6409cdf25d3a),
  (0x3ff38cae6d05d866, 0x3d120e5f6745f2e3),
  (0x3ff3a7db34e59ff7, 0x3ce9b570deeb4717),
  (0x3ff3c32dc313a8e5, 0x3d121abaf1248342),
  (0x3ff3dea64c123422, 0xbcff31b9fb32e2e4),
  (0x3ff3fa4504ac801c, 0x3d0b83c7e85e695f),
  (0x3ff4160a21f72e2a, 0x3cd1c8d3f3908470),
  (0x3ff431f5d950a897, 0x3cf452cbd4449600),
  (0x3ff44e086061892d, 0xbcbbf96ee8afb9fb),
  (0x3ff46a41ed1d0057, 0xbd10283b91b051a3),
  (0x3ff486a2b5c13cd0, 0xbce637bd8150db7d),
  (0x3ff4a32af0d7d3de, 0xbd0cd9f521d33a36),
  (0x3ff4bfdad5362a27, 0xbcf04715f70da237),
  (0x3ff4dcb299fddd0d, 0xbd0b942d586961a7),
  (0x3ff4f9b2769d2ca7, 0x3d06c785171c0daa),
  (0x3ff516daa2cf6642, 0x3d013802b6c9135a),
  (0x3ff5342b569d4f82, 0x3cf1f0a88738ea6a),
  (0x3ff551a4ca5d920f, 0x3cffd7a06db1d675),
  (0x3ff56f4736b527da, 0xbd0bb5c29f573dd8),
  (0x3ff58d12d497c7fd, 0xbcf3e81d7478cc39),
  (0x3ff5ab07dd485429, 0xbd07a560f05eeddb),
  (0x3ff5c9268a5946b7, 0xbcadfa723ae1bf17),
  (0x3ff5e76f15ad2148, 0xbd0d2407ce0f6433),
  (0x3ff605e1b976dc09, 0x3d04d74bbcd33652),
  (0x3ff6247eb03a5585, 0x3d0457f6a88ab15f),
  (0x3ff6434634ccc320, 0x3cfd5305865039df),
  (0x3ff6623882552225, 0x3d0c93b642e08a78),
  (0x3ff68155d44ca973, 0xbcd0a350f225390e),
  (0x3ff6a09e667f3bcd, 0x3d0c6cdcb8cfcc24),
  (0x3ff6c012750bdabf, 0x3ce2cec326ee0b73),
  (0x3ff6dfb23c651a2f, 0x3cdbff379bac560e),
  (0x3ff6ff7df9519484, 0x3cf85304766e7062),
  (0x3ff71f75e8ec5f74, 0x3cf1669aa6aea2d3),
  (0x3ff73f9a48a58174, 0x3d008a8544a7c319),
  (0x3ff75feb564267c9, 0x3cffe19bb8ecd7c4),
  (0x3ff780694fde5d3f, 0xbd07f77c42eaf147),
  (0x3ff7a11473eb0187, 0x3cf39ea4b4e0a91d),
  (0x3ff7c1ed0130c132, 0xbd0e308095c8fab2),
  (0x3ff7e2f336cf4e62, 0xbcdfa03bd08bcda3),
  (0x3ff80427543e1a12, 0x3d01c4a6d87e2162),
  (0x3ff82589994cce13, 0x3d0c01c85abda967),
  (0x3ff8471a4623c7ad, 0x3cf79da32bfd8963),
  (0x3ff868d99b4492ed, 0x3d0e0ce7d31c17b4),
  (0x3ff88ac7d98a6699, 0xbd080f72957b0484),
  (0x3ff8ace5422aa0db, 0xbd056f6cd720fba3),
  (0x3ff8cf3216b5448c, 0x3cdf530b22c146b2),
  (0x3ff8f1ae99157736, 0xbcf42bc69235780f),
  (0x3ff9145b0b91ffc6, 0x3d0b766e6aa0a1df),
  (0x3ff93737b0cdc5e5, 0x3cd565b633aaadee),
  (0x3ff95a44cbc8520f, 0x3ce44c91b60b1f8d),
  (0x3ff97d829fde4e50, 0x3d0a58fa485235a1),
  (0x3ff9a0f170ca07ba, 0x3cff6ff7608a3078),
  (0x3ff9c49182a3f090, 0xbce984806660caa6),
  (0x3ff9e86319e32323, 0xbce582eb35cac3f3),
  (0x3ffa0c667b5de565, 0x3d0125694bb46c7e),
  (0x3ffa309bec4a2d33, 0xbd038e88295250ef),
  (0x3ffa5503b23e255d, 0x3d099593455a26b5),
  (0x3ffa799e1330b358, 0xbd083bde4707301a),
  (0x3ffa9e6b5579fdbf, 0xbcfd72d3f1e40a93),
  (0x3ffac36bbfd3f37a, 0x3cfb3ad1802c5436),
  (0x3ffae89f995ad3ad, 0xbd0445b6038d7018),
  (0x3ffb0e07298db666, 0x3d07c789b4248453),
  (0x3ffb33a2b84f15fb, 0x3ccf667a98d32ac1),
  (0x3ffb59728de5593a, 0x3d0801f60c88f9bd),
  (0x3ffb7f76f2fb5e47, 0x3ce1eb0404780ad1),
  (0x3ffba5b030a1064a, 0x3d09df3f08eda153),
  (0x3ffbcc1e904bc1d2, 0xbcee4bb29d39c3a3),
  (0x3ffbf2c25bd71e09, 0x3d0998b2be294a3f),
  (0x3ffc199bdd85529c, 0xbcec08f260a0042a),
  (0x3ffc40ab5fffd07a, 0xbd0647d6355e9b74),
  (0x3ffc67f12e57d14b, 0xbcfe1e92a1c04f0d),
  (0x3ffc8f6d9406e7b5, 0xbcdc920234dbf34d),
  (0x3ffcb720dcef9069, 0xbce0e49a8304ef1f),
  (0x3ffcdf0b555dc3fa, 0x3cf7dc824b04c033),
  (0x3ffd072d4a07897c, 0x3d06d9ab77ff22ef),
  (0x3ffd2f87080d89f2, 0x3d072904080a5c48),
  (0x3ffd5818dcfba487, 0xbcedc682d68358e2),
  (0x3ffd80e316c98398, 0x3cfaca05497de9c9),
  (0x3ffda9e603db3285, 0xbd05e51917091778),
  (0x3ffdd321f301b460, 0xbcfd2ec7bfc90fd9),
  (0x3ffdfc97337b9b5f, 0x3cfb2b6b3f445f87),
  (0x3ffe264614f5a129, 0x3d02277152860520),
  (0x3ffe502ee78b3ff6, 0xbcede1319abb2ae2),
  (0x3ffe7a51fbc74c83, 0xbcfc86cfb6cd46e4),
  (0x3ffea4afa2a490da, 0x3d070ed6ccceec4b),
  (0x3ffecf482d8e67f1, 0x3d05693ab0188765),
  (0x3ffefa1bee615a27, 0xbd063124664aaf80),
  (0x3fff252b376bba97, 0xbcfd19790d732ab4),
  (0x3fff50765b6e4540, 0xbd0309e68da0499f),
  (0x3fff7bfdad9cbe14, 0x3d05cc2651e079fb),
  (0x3fffa7c1819e90d8, 0xbcf0fa4931906b80),
  (0x3fffd3c22b8f71f1, 0xbccb71923d729650)
]

private def one : UInt64 := 0x3ff0000000000000

-- Compensated evaluation of log₂ in a bin centred on a rounded reciprocal.
private def normalized (base : UInt64) : Nat × Int :=
  let f := base.toNat % 2^52
  let e := base.toNat / 2^52
  if e == 0 then
    let shift := 52 - f.log2
    (f*2^shift - 2^52, -1022 - Int.ofNat shift)
  else (f, Int.ofNat e - 1023)

private def logParts (base : UInt64) : UInt64 × UInt64 :=
  let (fraction, exp) := normalized base
  let index := (fraction + 2^44) / 2^45
  let exponent := exp + (if index ≥ 64 then 1 else 0)
  let whole := encode ⟨exponent < 0, exponent.natAbs, 0⟩
  let (packed, center) := logCenters.getD index (0,0)
  let inverse := UInt64.ofNat (packed.toNat % 2^32 * 2^32)
  let tail := UInt64.ofNat (packed.toNat / 2^32 * 2^32)
  let mantissa := one + UInt64.ofNat fraction
  let head := UInt64.ofNat (mantissa.toNat / 2^21 * 2^21)
  let approx := mul inverse mantissa
  let z := minus approx one
  let residual := fma inverse (minus mantissa head) (fma inverse head (approx ^^^ signMask))
  let p := fma z 0xbfc714b312ffc98e 0x3fca619f928980a6
  let p := fma z p 0xbfcec709dd391af8
  let p := fma z p 0x3fd2776c50e28d61
  let p := fma z p 0xbfd71547652b82c7
  let z2 := mul z z
  let highTerms := mul (mul z2 z2) p
  let a := fma 0x3fdec709dc3a0400 z 0xbfe71547652b82fe
  let errorA := fma 0x3fdec709dc3a0400 z ((minus a 0xbfe71547652b82fe) ^^^ signMask)
  let aLow := plus errorA (fma 0x3fdec709dc3a0400 residual (fma 0x3c5746f307c00c8e z 0xbc677aa5cbc36d0f))
  let b := fma a z 0x3ff71547652b82fe
  let errorB := fma a z ((minus b 0x3ff71547652b82fe) ^^^ signMask)
  let bLow := plus errorB (fma a residual (fma aLow z 0x3c7777cbae0ed1aa))
  let linear := mul b z
  let errorLinear := plus (fma b z (linear ^^^ signMask)) (fma b residual (mul bLow z))
  let sum := plus (plus (plus whole center) linear) highTerms
  let hi := UInt64.ofNat (sum.toNat / 2 * 2)
  let lo := plus (plus (plus (minus whole hi) center) linear) highTerms
  (hi, plus (plus tail lo) errorLinear)

private def expParts (hi lo : UInt64) : UInt64 :=
  let x := decodeFinite hi
  let n := Int.ofNat (x.coefficient * 2^x.exponent.toNat)
  let k := (if x.negative then -n else n) / (Int.ofNat (2^(-x.exponent).toNat))
  if k < -137600 then 0 else if k > 131200 then 0x7ff0000000000000 else
  let fraction := minus hi (encode ⟨k < 0,k.natAbs,0⟩)
  let (center, delta) := expCenters.getD (k%128).toNat (0,0)
  let z := plus (minus lo delta) fraction
  let p := fma fraction 0x3d25e52272171bcd 0x3dc3b2a8abdac87b
  let p := fma fraction p 0x3e5c6b08d783107a
  let p := fma z p 0x3eeebfbdff82bda7
  let p := fma z p 0x3f762e42fefa39ef
  let scaledCenter := UInt64.ofNat (Int.ofNat center.toNat + (k/256) * 2^52).toNat
  let factor := UInt64.ofNat (Int.ofNat one.toNat + (k/128 - k/256) * 2^52).toNat
  mul (fma scaledCenter (mul z p) scaledCenter) factor

def thirdPowerBits (lengthBase : Nat) : UInt64 :=
  let base := encode ⟨false, lengthBase, 0⟩
  if base == one then one else
  let (hi,lo) := logParts base
  -- 128 times the nearest binary64 value to 1/3.
  let power := 0x4045555555555555
  let leading := mul power hi
  expParts leading (fma power lo (fma power hi (leading ^^^ signMask)))

/-- Power calls in Discovery use exponents 2, 3, 1/2, or base 10 with
a sampled real exponent. Keep the ARM64 pow reduction even for integers. -/
def discoveryPowerBits (base exponent : UInt64) : UInt64 :=
  let mag := base &&& 0x7fffffffffffffff
  let inf := 0x7ff0000000000000
  let sign := if exponent == 0x4008000000000000 then signOf base else 0
  if (exponent &&& 0x7fffffffffffffff) == 0 || base == one then one else
  if mag > inf || (exponent &&& 0x7fffffffffffffff) > inf then 0x7ff8000000000000 else
  if mag == 0 || mag == inf then mag ||| sign else
  if signOf base != 0 && exponent == 0x3fe0000000000000 then 0x7ff8000000000000 else
  if mag == one then one ||| sign else
  if (exponent &&& 0x7fffffffffffffff) > 0x43f0000000000000 then
    if (mag > one) == (signOf exponent == 0) then inf else 0
  else if (exponent &&& 0x7fffffffffffffff) < 0x3be0000000000000 then one else
  let (hi,lo) := logParts mag
  let power := mul exponent 0x4060000000000000
  let leading := mul power hi
  sign ||| expParts leading (fma power lo (fma power hi (leading ^^^ signMask)))

private def decimalCenters : Array (UInt64 × UInt64) := #[
  (0x3ff0000000000000, 0x0000000000000000),
  (0x3fefc07f01fb38d4, 0x3f6bafd4727c9364),
  (0x3fef81f81f81a3e5, 0x3f7b9476a50f6475),
  (0x3fef44659e49d2b1, 0x3f849b085150a16d),
  (0x3fef07c1f07c3108, 0x3f8b5e908eaf3398),
  (0x3feecc07b3017601, 0x3f910a83a84b1f39),
  (0x3fee9131abf09b55, 0x3f945f4f5acd2447),
  (0x3fee573ac902a11f, 0x3f97adc3df306138),
  (0x3fee1e1e1e1e0ae1, 0x3f9af5f92b020224),
  (0x3fede5d6e3f7cbaf, 0x3f9e3806acc7e0f9),
  (0x3fedae6076b8f76b, 0x3fa0ba01a81b0d1d),
  (0x3fed77b654b7b0b1, 0x3fa25502c0ffd549),
  (0x3fed41d41d410288, 0x3fa3ed1199ac1d02),
  (0x3fed0cb58f6e27bc, 0x3fa58238eeb7e4d6),
  (0x3fecd8568902fb3f, 0x3fa714834281fa6c),
  (0x3feca4b3055ed9ba, 0x3fa8a3fadeb884d0),
  (0x3fec71c71c70f481, 0x3faa30a9d6105e4b),
  (0x3fec3f8f01c3ce79, 0x3fabba9a058f4bc9),
  (0x3fec0e0703826caa, 0x3fad41d5164a5b23),
  (0x3febdd2b89930e8e, 0x3faec6647ebd4665),
  (0x3febacf914c177b9, 0x3fb02428c1f18d98),
  (0x3feb7d6c3dd95825, 0x3fb0e3d29d848db3),
  (0x3feb4e81b4e7b01f, 0x3fb1a2344551cc7e),
  (0x3feb2036406badd7, 0x3fb25f5215eeba23),
  (0x3feaf286bca2397c, 0x3fb31b3055c23663),
  (0x3feac5701ac4d7c0, 0x3fb3d5d335c7aa31),
  (0x3fea98ef60696bd7, 0x3fb48f3ed1e3553a),
  (0x3fea6d01a6cfc64f, 0x3fb547773198a06b),
  (0x3fea41a41a40b6e9, 0x3fb5fe80488ee159),
  (0x3fea16d3f97b18da, 0x3fb6b45df6f07593),
  (0x3fe9ec8e95113011, 0x3fb769140a20ed4f),
  (0x3fe9c2d14ee59e3b, 0x3fb81ca63d015f6c),
  (0x3fe9999999992278, 0x3fb8cf1838884d6e),
  (0x3fe970e4f80c4ba4, 0x3fb9806d94167d88),
  (0x3fe948b0fcd69907, 0x3fba30a9d60b536d),
  (0x3fe920fb49d1de51, 0x3fbadfd074126264),
  (0x3fe8f9c18f9b4e11, 0x3fbb8de4d3aec4d9),
  (0x3fe8d3018d2f1d8b, 0x3fbc3aea4a60d466),
  (0x3fe8acb90f6c68a1, 0x3fbce6e41e442e9e),
  (0x3fe886e5f0abeab2, 0x3fbd91d58669a0d9),
  (0x3fe861861862484b, 0x3fbe3bc1ab0aa46f),
  (0x3fe83c977ab327e6, 0x3fbee4aba60f1033),
  (0x3fe8181818173ae4, 0x3fbf8c96834a7e48),
  (0x3fe7f405fd00d922, 0x3fc019c2a066360c),
  (0x3fe7d05f417c0774, 0x3fc06cbd67a915cd),
  (0x3fe7ad2208e0dbe0, 0x3fc0bf3d0937ebc3),
  (0x3fe78a4c81784397, 0x3fc11142f081f8db),
  (0x3fe767dce433bafd, 0x3fc162d082aed3fe),
  (0x3fe745d1745de7ba, 0x3fc1b3e71ec75d90),
  (0x3fe724287f468d6d, 0x3fc204881def4ac9),
  (0x3fe702e05c0c18e3, 0x3fc254b4d35d0f5f),
  (0x3fe6e1f76b42428f, 0x3fc2a46e8caa0de1),
  (0x3fe6c16c16c06c9b, 0x3fc2f3b691c81020),
  (0x3fe6a13cd1528b5e, 0x3fc3428e2542415b),
  (0x3fe681681681a1f6, 0x3fc390f684497c90),
  (0x3fe661ec6a5049d6, 0x3fc3def0e6e1face),
  (0x3fe642c8590aa5ef, 0x3fc42c7e7fe5304e),
  (0x3fe623fa7701094f, 0x3fc479a07d3c4360),
  (0x3fe605816057fe92, 0x3fc4c65807e96e6b),
  (0x3fe5e75bb8cfdcfb, 0x3fc512a64429fcb4),
  (0x3fe5c9882b922e81, 0x3fc55e8c518d5130),
  (0x3fe5ac056b01183e, 0x3fc5aa0b4b0a3393),
  (0x3fe58ed230825723, 0x3fc5f5244722cd0f),
  (0x3fe571ed3c514831, 0x3fc63fd857fa0cf1),
  (0x3fe555555555be48, 0xbfbffbfc2bbe9af4),
  (0x3fe5390948f33af7, 0xbfbf68216c986b90),
  (0x3fe51d07eae25fe5, 0xbfbed50a4a23c997),
  (0x3fe501501501bd58, 0xbfbe42b4c16eed44),
  (0x3fe4e5e0a72ea8ca, 0xbfbdb11ed764c030),
  (0x3fe4cab88726a83c, 0xbfbd204698d07526),
  (0x3fe4afd6a051e80f, 0xbfbc902a19e1cbfd),
  (0x3fe49539e3b27047, 0xbfbc00c776701e92),
  (0x3fe47ae147ad26e5, 0xbfbb721cd16c4e1c),
  (0x3fe460cbc7f6ce28, 0xbfbae428550f01d9),
  (0x3fe446f8656250ca, 0xbfba56e8325c6c50),
  (0x3fe42d6625d45a4e, 0xbfb9ca5aa16e608d),
  (0x3fe4141414137fce, 0xbfb93e7de0f90978),
  (0x3fe3fb013fb1102f, 0xbfb8b3503651ddb3),
  (0x3fe3e22cbce5a6b7, 0xbfb828cfed2f2caf),
  (0x3fe3c995a47afe53, 0xbfb79efb57ad28ba),
  (0x3fe3b13b13b04947, 0xbfb715d0ce3125d3),
  (0x3fe3991c2c17b662, 0xbfb68d4eaf2263a3),
  (0x3fe3813813803a55, 0xbfb605735ee3df92),
  (0x3fe3698df3de9d20, 0xbfb57e3d47c709af),
  (0x3fe3521cfb2b1096, 0xbfb4f7aad9b97441),
  (0x3fe33ae45b573065, 0xbfb471ba8a7ab790),
  (0x3fe323e34a2baef3, 0xbfb3ec6ad5440f5a),
  (0x3fe30d190131cd5b, 0xbfb367ba3aafd5ee),
  (0x3fe2f684bda0a126, 0xbfb2e3a740b43dff),
  (0x3fe2e025c04c5430, 0xbfb2603072a73dd8),
  (0x3fe2c9fb4d8060d5, 0xbfb1dd5460c3fb8b),
  (0x3fe2b404ad01d56c, 0xbfb15b11a098953a),
  (0x3fe29e4129e3187d, 0xbfb0d966cc5f2b50),
  (0x3fe288b012898ed6, 0xbfb05852837b79c2),
  (0x3fe27350b881d871, 0xbfafafa6d3a047d3),
  (0x3fe25e22707fbbf8, 0xbfaeafd0502b92c7),
  (0x3fe249249249e9cf, 0xbfadb11ed7700a68),
  (0x3fe23456789bb267, 0xbfacb38fcce476e8),
  (0x3fe21fb781227951, 0xbfabb7209d242ce5),
  (0x3fe20b470c676cac, 0xbfaabbcebd80ef57),
  (0x3fe1f7047dc1c36b, 0xbfa9c197abf7fb7a),
  (0x3fe1e2ef3b3fd2c9, 0xbfa8c878eeb197cb),
  (0x3fe1cf06ada1ee29, 0xbfa7d070145824fe),
  (0x3fe1bb4a4045ee1f, 0xbfa6d97ab3addfcf),
  (0x3fe1a7b961199740, 0xbfa5e3966b7356cb),
  (0x3fe19453808caf9f, 0xbfa4eec0e24633c5),
  (0x3fe181181181a457, 0xbfa3faf7c669fbf0),
  (0x3fe16e0689430a4c, 0xbfa30838cdca801e),
  (0x3fe15b1e5f74ca8f, 0xbfa21681b5c42118),
  (0x3fe1485f0e0bc882, 0xbfa125d0433b42f6),
  (0x3fe135c81135efed, 0xbfa0362241e83be8),
  (0x3fe12358e75dd419, 0xbf9e8eeb0a0393c4),
  (0x3fe1111111104099, 0xbf9cb38fccc387a4),
  (0x3fe0fef010fe3855, 0xbf9ada2e8e2b8ccc),
  (0x3fe0ecf56be75b6e, 0xbf9902c31d763f47),
  (0x3fe0db20a89031a0, 0xbf972d4956e25992),
  (0x3fe0c9714fbdd2a2, 0xbf9559bd2420786b),
  (0x3fe0b7e6ec259ec9, 0xbf93881a7b81aa5e),
  (0x3fe0a6810a68f2a2, 0xbf91b85d605c7d78),
  (0x3fe0953f3900460b, 0xbf8fd503c36764ef),
  (0x3fe084210841501d, 0xbf8c3d08374fd2e0),
  (0x3fe073260a48f47f, 0xbf88a8c06be7337e),
  (0x3fe0624dd2f253e0, 0xbf851824c77c8587),
  (0x3fe05197f7d73005, 0xbf818b2dc8d1e1bf),
  (0x3fe04104104183ee, 0xbf7c03a80b1c8a49),
  (0x3fe03091b51e60a3, 0xbf74f82051c84636),
  (0x3fe0204081017ac2, 0xbf6be76bd7050239),
  (0x3fe01010100fc088, 0xbf5bd96a1cf3fdd8),
  (0x3fe0000000000000, 0x0000000000000000)]

/-- ARM64 binary64 log10 reduction. The zero-exponent branch retains
the residual of the product with the reciprocal near unity. -/
def decimalLogBits (base : UInt64) : UInt64 :=
  if base &&& 0x7fffffffffffffff == 0 then 0xfff0000000000000 else
  if base > 0x7ff0000000000000 then 0x7ff8000000000000 else
  if base == 0x7ff0000000000000 then base else
  let (f,e) := normalized base
  let i := (f+2^44)/2^45
  let k := e + (if i ≥ 64 then 1 else 0)
  let m := one + UInt64.ofNat f
  let (inv,center) := decimalCenters.getD i (0,0)
  let z := fma m inv (one ^^^ signMask)
  let a := fma z 0x3fafc431f82b9b9d 0xbfb49704e9bc168e
  let b := fma z (plus z 0x3ff609d14c7ee9be) 0x3ff9de61616cdf2b
  let c := fma z (plus z 0xbff3f6ab6ec10818) 0x3ffab7d4f0547db7
  let tail := mul (mul (mul (mul z z) a) b) c
  if k != 0 then
    let top := center &&& 0xfffffffff8000000
    let low := plus (minus center top) tail
    let scale := encode ⟨k < 0, k.natAbs, 0⟩
    let high := fma scale 0x3fd3441350000000 top
    plus (plus (plus (mul scale 0x3e03ef3fde623e25) (mul z 0x3fdbcb7b1526e50e)) low) high
  else
    let product := mul inv m
    let head := (minus product one) &&& 0xfffffffff8000000
    let err := plus (fma inv m (product ^^^ signMask)) (minus (minus product one) head)
    let lin := mul head 0x3fdbcb7b18000000
    let hi := plus center lin
    let lo := minus lin (minus hi center)
    let rem := fma err 0x3fdbcb7b18000000 (mul z 0xbe26c8d78e6acaa4)
    plus (plus (plus rem lo) tail) hi
end LengthPower
def fusedFiniteBits (a b c : UInt64) : UInt64 := fma a b c
end SFT.Host.Binary64
