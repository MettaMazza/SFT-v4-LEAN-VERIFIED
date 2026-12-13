import SFT.Host.Text
import SFT.Host.DecimalText
import SFT.Host.Binary64Division
import SFT.Host.Binary64Arithmetic
import SFT.Host.Binary64Sqrt

namespace SFT.Host.Binary64
set_option genInjectivity false in
structure Scalar where
  bits : UInt64
  deriving Inhabited

namespace Scalar
def ofFloat (x : Float) : Scalar := ⟨x.toBits⟩
def ofInt (x : Int) : Scalar := ⟨encode ⟨x < 0, x.natAbs, 0⟩⟩
def ofNat (n : Nat) : Scalar := ⟨encode ⟨false, n, 0⟩⟩
instance (n : Nat) : OfNat Scalar n := ⟨ofNat n⟩
instance : Add Scalar := ⟨fun a b => ⟨addBits a.bits b.bits⟩⟩
instance : Sub Scalar := ⟨fun a b => ⟨subBits a.bits b.bits⟩⟩
instance : Mul Scalar := ⟨fun a b => ⟨mulBits a.bits b.bits⟩⟩
instance : Div Scalar := ⟨fun a b => ⟨divBits a.bits b.bits⟩⟩
instance : Neg Scalar := ⟨fun a => ⟨negBits a.bits⟩⟩
instance : BEq Scalar := ⟨fun a b => equalBits a.bits b.bits⟩
def sqrt (x : Scalar) : Scalar := ⟨sqrtBits x.bits⟩
def sin (x : Scalar) : Scalar := ⟨sinBits x.bits⟩
def cos (x : Scalar) : Scalar := ⟨cosBits x.bits⟩

/-- Decimal literals denote a natural coefficient times a signed power of ten. -/
def ofScientific (m : Nat) (negativeExponent : Bool) (e : Nat) : Scalar :=
  if negativeExponent then ⟨ratioBits m (10^e)⟩ else ofNat (m*10^e)
instance : OfScientific Scalar := ⟨ofScientific⟩
def abs (x : Scalar) : Scalar := ⟨UInt64.ofNat (x.bits.toNat % 2^63)⟩

def less (x y : Scalar) : Bool :=
  let a := (abs x).bits.toNat
  let b := (abs y).bits.toNat
  if a > 0x7ff0000000000000 || b > 0x7ff0000000000000 then false
  else if a == 0 && b == 0 then false
  else if x.bits.toNat ≥ 0x8000000000000000 then
    y.bits.toNat < 0x8000000000000000 || a > b
  else y.bits.toNat < 0x8000000000000000 && a < b

instance : LT Scalar := ⟨fun x y => less x y = true⟩
instance : LE Scalar := ⟨fun x y => (less x y || x == y) = true⟩
instance (x y : Scalar) : Decidable (x < y) := inferInstanceAs (Decidable (less x y = true))
instance (x y : Scalar) : Decidable (x ≤ y) := inferInstanceAs (Decidable ((less x y || x == y) = true))
end Scalar

namespace Scalar
private def fused (x y z : Scalar) : Scalar := ⟨fusedFiniteBits x.bits y.bits z.bits⟩
private def exponentField (v : Scalar) := v.bits.toNat / 2^52 % 2048

-- Reduce y/x by the tangent subtraction formula, retaining the residual
-- of x + t*y and the split high/low parts of the accumulated angle.
private def angleStep (x y residual high low sign t hi lo : Scalar) :
    Scalar × Scalar × Scalar × Scalar × Scalar :=
  if y.bits.toNat < (x*t).bits.toNat then (x,y,residual,high,low) else
  let d := fused y t x
  let correction := fused y t (x-d)
  (d, fused x (-t) y, residual + correction, fused sign hi high, fused sign lo low)

private def angleFinish (x y residual high low sign : Scalar) : Scalar :=
  let gap := exponentField x - exponentField y
  if gap > 30 then
    if gap ≥ 61 && !(high == 0) then high + low else
    let ratio := (sign*y/x) * ⟨0x47f0000000000000⟩
    let adjusted := fused ratio ⟨0xbbf0000000000000⟩ ratio
    high + (if ratio == 0 then low else fused adjusted ⟨0x37f0000000000000⟩ low)
  else
    let a := sign*y
    let z := a/x
    let z2 := z*z
    let remainder := fused (-z) x a
    let dz := fused (-residual) z remainder / x
    let term := z2 * ⟨0xbfd555555555548f⟩
    let factor := term + 1
    let tail := term + (1-factor) + ⟨0xbc4027f9f7e28f03⟩
    let leading := z*factor
    let error := fused dz factor (fused z tail (fused z factor (-leading)))
    let p := fused (z2 + ⟨0xc000bd56e27c9fd4⟩) z2 ⟨0x3ffaf261ae1512b6⟩
    let q := fused (z2 + ⟨0x3feb594d97787601⟩) z2 ⟨0x3ff9e459e5bf3b17⟩
    let higher := (z * ⟨0x3fb2c93f48b79173⟩) * (q*z2) * (p*z2)
    let total := high+leading
    total + ((leading+(high-total)) + ((low+higher)+error))

/-- Polar angle, using the same split constants and rounding steps as the
    ARM64 libsystem_m implementation used by the protein predictor. -/
def atan2 (y x : Scalar) : Scalar := Id.run do
  let ax := abs x
  let ay := abs y
  let inf := 0x7ff0000000000000
  if ax.bits.toNat > inf || ay.bits.toNat > inf then return ⟨0x7ff8000000000000⟩
  let negativeY := decide (y.bits.toNat ≥ 2^63)
  let negativeX := decide (x.bits.toNat ≥ 2^63)
  let signedZero : Scalar := if negativeY then ⟨0x8000000000000000⟩ else 0
  let direction : Scalar := if negativeY then -1 else 1
  let high := if negativeX then direction * ⟨0x400921fb54440000⟩ else signedZero
  let low := if negativeX then direction * ⟨0x3d968c234c4c6629⟩ else signedZero
  let sign := if negativeX then -direction else direction
  if ax == ay then
    if ay == 0 then return high+low
    return fused sign ⟨0x3fe921fb54440000⟩ high + fused sign ⟨0x3d768c234c4c6629⟩ low
  let swap := decide (ax.bits.toNat < ay.bits.toNat)
  let high := if swap then fused sign ⟨0x3ff921fb54440000⟩ high else high
  let low := if swap then fused sign ⟨0x3d868c234c4c6629⟩ low else low
  let sign := if swap then -sign else sign
  let (den,num) := if swap then (ay,ax) else (ax,ay)
  if den.bits.toNat == inf || num == 0 then return high+low
  let e := exponentField den
  if e ≥ 1535 && exponentField num < 1531 then
    return angleFinish den num 0 high low sign
  let scale : Scalar := if e ≤ 511 then ⟨0x4ff0000000000000⟩
    else if e ≥ 1535 then ⟨0x2ff0000000000000⟩ else 1
  let (x,y,r,h,l) := angleStep (den*scale) (num*scale) 0 high low sign
    0.5 ⟨0x3fddac6705600000⟩ ⟨0x3d9bb4f68adfc88c⟩
  let (x,y,r,h,l) := angleStep x y r h l sign
    0.25 ⟨0x3fcf5b75f92c0000⟩ ⟨0x3d701bac55b71e7c⟩
  let (x,y,r,h,l) := angleStep x y r h l sign
    0.125 ⟨0x3fbfd5ba9aac0000⟩ ⟨0x3d47b6e32c89798a⟩
  return angleFinish x y r h l sign
-- Split exponential centres for the ARM64 libsystem_m reduction at k/128.
private def exponentialCenters : Array (UInt64 × UInt64) := #[
  (0x3ff0000000000000, 0x0000000000000000),
  (0x3ff0163da9fb3335, 0x3d13a4bc88ab6f0b),
  (0x3ff02c9a3e778060, 0x3d25448c4f3a3faa),
  (0x3ff04315e86e7f84, 0x3d20cea8d139df85),
  (0x3ff059b0d3158574, 0x3d04ca556a1b2fa8),
  (0x3ff0706b29ddf6dd, 0x3d2173b2871f2217),
  (0x3ff0874518759bc8, 0x3cd87a10f84f53b7),
  (0x3ff09e3ecac6f383, 0x3d0801b99f4f5b18),
  (0x3ff0b5586cf9890f, 0x3d1106d9ba253401),
  (0x3ff0cc922b7247f7, 0x3d06269675ff4e35),
  (0x3ff0e3ec32d3d1a2, 0x3cb62d2d983e6844),
  (0x3ff0fb66affed31a, 0x3d24935522e05558),
  (0x3ff11301d0125b50, 0x3d1bdebf5fb67959),
  (0x3ff12abdc06c31cb, 0x3d25245852cc8960),
  (0x3ff1429aaea92ddf, 0x3d1df748a567f8da),
  (0x3ff15a98c8a58e51, 0x3cf846f8d141b1d0),
  (0x3ff172b83c7d517a, 0x3d224349c9dfc205),
  (0x3ff18af9388c8de9, 0x3d1ee14f25e66832),
  (0x3ff1a35beb6fcb75, 0x3d03dd2c819e0908),
  (0x3ff1bbe084045cd3, 0x3d192b6b9f4c306a),
  (0x3ff1d4873168b9aa, 0x3d136c3949dfc34e),
  (0x3ff1ed5022fcd91c, 0x3d1db25aa6565c95),
  (0x3ff2063b88628cd6, 0x3d03118ae698d206),
  (0x3ff21f49917ddc96, 0x3cf7c551db68456f),
  (0x3ff2387a6e756238, 0x3d1045c6a6d3eecb),
  (0x3ff251ce4fb2a63f, 0x3d00db2bd14acf32),
  (0x3ff26b4565e27cdd, 0x3cf77bf4b6a48214),
  (0x3ff284dfe1f56380, 0x3d177f3dc394bd27),
  (0x3ff29e9df51fdee1, 0x3cfb5d8e0885ab1b),
  (0x3ff2b87fd0dad98f, 0x3d2390730108bc38),
  (0x3ff2d285a6e4030b, 0x3d03a1fee8c9225c),
  (0x3ff2ecafa93e2f56, 0x3ce5b2c9eff60911),
  (0x3ff306fe0a31b715, 0x3cfbd9046b69ea24),
  (0x3ff32170fc4cd831, 0x3d000e3e54fb7d75),
  (0x3ff33c08b26416ff, 0x3d06fc3180aac683),
  (0x3ff356c55f929ff0, 0x3d1e07c0017dfc4a),
  (0x3ff371a7373aa9ca, 0x3d18cb357ddac301),
  (0x3ff38cae6d05d865, 0x3d13ba556658c94d),
  (0x3ff3a7db34e59ff6, 0x3d212ee4dbdbae86),
  (0x3ff3c32dc313a8e4, 0x3d1345c8212d2278),
  (0x3ff3dea64c123422, 0x3cff31b9fb32e2e4),
  (0x3ff3fa4504ac801b, 0x3d17378cb7144a8a),
  (0x3ff4160a21f72e29, 0x3d21d4e28014ce07),
  (0x3ff431f5d950a896, 0x3d1f7ec78b0a541a),
  (0x3ff44e086061892d, 0x3cbbf96ee8afb9fb),
  (0x3ff46a41ed1d0057, 0x3d10283b91b051a3),
  (0x3ff486a2b5c13cd0, 0x3ce637bd8150db7d),
  (0x3ff4a32af0d7d3de, 0x3d0cd9f521d33a36),
  (0x3ff4bfdad5362a27, 0x3cf04715f70da237),
  (0x3ff4dcb299fddd0d, 0x3d0b942d586961a7),
  (0x3ff4f9b2769d2ca6, 0x3d17d36cccde36a5),
  (0x3ff516daa2cf6641, 0x3d1a6a7e10f26745),
  (0x3ff5342b569d4f81, 0x3d1e59e8ae6a99de),
  (0x3ff551a4ca5d920e, 0x3d1ab0010b956f3f),
  (0x3ff56f4736b527da, 0x3d0bb5c29f573dd8),
  (0x3ff58d12d497c7fd, 0x3cf3e81d7478cc39),
  (0x3ff5ab07dd485429, 0x3d07a560f05eeddb),
  (0x3ff5c9268a5946b7, 0x3cadfa723ae1bf17),
  (0x3ff5e76f15ad2148, 0x3d0d2407ce0f6433),
  (0x3ff605e1b976dc08, 0x3d171eb321c101b5),
  (0x3ff6247eb03a5584, 0x3d172ffea320da87),
  (0x3ff6434634ccc31f, 0x3d19d919a952ca95),
  (0x3ff6623882552224, 0x3d12b620c0998aac),
  (0x3ff68155d44ca973, 0x3cd0a350f225390e),
  (0x3ff6a09e667f3bcc, 0x3d126e8d1ea7de88),
  (0x3ff6c012750bdabe, 0x3d1e1e012931967d),
  (0x3ff6dfb23c651a2e, 0x3d1e8b028d2e51bb),
  (0x3ff6ff7df9519483, 0x3d1a098f71bcc9b0),
  (0x3ff71f75e8ec5f73, 0x3d1b984227e443e3),
  (0x3ff73f9a48a58173, 0x3d17807bd5e512c0),
  (0x3ff75feb564267c8, 0x3d17a16a40378bdb),
  (0x3ff780694fde5d3f, 0x3d07f77c42eaf147),
  (0x3ff7a11473eb0186, 0x3d1a5b034b27b244),
  (0x3ff7c1ed0130c132, 0x3d0e308095c8fab2),
  (0x3ff7e2f336cf4e62, 0x3cdfa03bd08bcda3),
  (0x3ff80427543e1a11, 0x3d15df63c009a845),
  (0x3ff82589994cce12, 0x3d10964d359847c9),
  (0x3ff8471a4623c7ac, 0x3d18857d98c4418d),
  (0x3ff868d99b4492ec, 0x3d0e78c3e7b184a0),
  (0x3ff88ac7d98a6699, 0x3d080f72957b0484),
  (0x3ff8ace5422aa0db, 0x3d056f6cd720fba3),
  (0x3ff8cf3216b5448b, 0x3d1bd0cf46f2f2b2),
  (0x3ff8f1ae99157736, 0x3cf42bc69235780f),
  (0x3ff9145b0b91ffc5, 0x3d0f715c3d56cd59),
  (0x3ff93737b0cdc5e4, 0x3d1bf4d1acf902db),
  (0x3ff95a44cbc8520e, 0x3d1a991ae1b50822),
  (0x3ff97d829fde4e4f, 0x3d0f9bcff58b04aa),
  (0x3ff9a0f170ca07b9, 0x3d14f656fe0ffb05),
  (0x3ff9c49182a3f090, 0x3ce984806660caa6),
  (0x3ff9e86319e32323, 0x3ce582eb35cac3f3),
  (0x3ffa0c667b5de564, 0x3d13c8ba7b0b1398),
  (0x3ffa309bec4a2d33, 0x3d038e88295250ef),
  (0x3ffa5503b23e255c, 0x3d0e84e556f025f4),
  (0x3ffa799e1330b358, 0x3d083bde4707301a),
  (0x3ffa9e6b5579fdbf, 0x3cfd72d3f1e40a93),
  (0x3ffac36bbfd3f379, 0x3d14cacf4c4b05e2),
  (0x3ffae89f995ad3ad, 0x3d0445b6038d7018),
  (0x3ffb0e07298db665, 0x3d0ed34583749cd0),
  (0x3ffb33a2b84f15fa, 0x3d1a2c7497c16670),
  (0x3ffb59728de55939, 0x3d0e0244cd9df3b7),
  (0x3ffb7f76f2fb5e46, 0x3d189f65d4b96070),
  (0x3ffba5b030a10649, 0x3d0b9006b1da3a39),
  (0x3ffbcc1e904bc1d2, 0x3cee4bb29d39c3a3),
  (0x3ffbf2c25bd71e08, 0x3d0b4338a23cfc57),
  (0x3ffc199bdd85529c, 0x3cec08f260a0042a),
  (0x3ffc40ab5fffd07a, 0x3d0647d6355e9b74),
  (0x3ffc67f12e57d14b, 0x3cfe1e92a1c04f0d),
  (0x3ffc8f6d9406e7b5, 0x3cdc920234dbf34d),
  (0x3ffcb720dcef9069, 0x3ce0e49a8304ef1f),
  (0x3ffcdf0b555dc3f9, 0x3d139e87e388d84e),
  (0x3ffd072d4a07897b, 0x3d0c0ae7070a6c51),
  (0x3ffd2f87080d89f1, 0x3d0b7531d7fbf731),
  (0x3ffd5818dcfba487, 0x3cedc682d68358e2),
  (0x3ffd80e316c98397, 0x3d1256cea656ebcd),
  (0x3ffda9e603db3285, 0x3d05e51917091778),
  (0x3ffdd321f301b460, 0x3cfd2ec7bfc90fd9),
  (0x3ffdfc97337b9b5e, 0x3d11d72cedf8d91c),
  (0x3ffe264614f5a128, 0x3d0ed88162f63e73),
  (0x3ffe502ee78b3ff6, 0x3cede1319abb2ae2),
  (0x3ffe7a51fbc74c83, 0x3cfc86cfb6cd46e4),
  (0x3ffea4afa2a490d9, 0x3d0926f89159b0a1),
  (0x3ffecf482d8e67f0, 0x3d0a89ed8a4d4206),
  (0x3ffefa1bee615a27, 0x3d063124664aaf80),
  (0x3fff252b376bba97, 0x3cfd19790d732ab4),
  (0x3fff50765b6e4540, 0x3d0309e68da0499f),
  (0x3fff7bfdad9cbe13, 0x3d091ff9e4e92cf9),
  (0x3fffa7c1819e90d8, 0x3cf0fa4931906b80),
  (0x3fffd3c22b8f71f1, 0x3ccb71923d729650)
]

private def floorFinite (x : Scalar) : Int :=
  match finite? x.bits with
  | none => 0
  | some v =>
    let n := Int.ofNat (v.coefficient * 2^v.exponent.toNat)
    (if v.negative then -n else n) / Int.ofNat (2^(-v.exponent).toNat)

private def scaleNormal (x : Scalar) (power : Int) : Scalar :=
  ⟨UInt64.ofNat (Int.ofNat x.bits.toNat + power * 2^52).toNat⟩

/-- Binary64 exponential for the simulated annealing acceptance probability.
    The subnormal branch compensates the addition of one before scaling. -/
def exp (x : Scalar) : Scalar :=
  if x.abs.bits.toNat > 0x7ff0000000000000 then ⟨0x7ff8000000000000⟩
  else if x.bits.toNat ≥ 0xc0874a0000000000 then 0
  else if x.bits.toNat ≥ 0x40862e42fefa39f0 && x.bits.toNat < 2^63 then ⟨0x7ff0000000000000⟩
  else
    let c : Scalar := ⟨0x40671547652b82fe⟩
    let product := x*c
    let k := floorFinite product
    let fraction := product - ofInt k
    let error := fused x ⟨0x3ce777d0ffda0d24⟩ (fused x c (-product))
    let (base, tail) := exponentialCenters.getD (k%128).toNat (0,0)
    let center : Scalar := ⟨base⟩
    let r := fraction + (⟨tail⟩ + error)
    let a := fused r (fraction + ⟨0x408ef1584af17ecd⟩) ⟨0x4114ffde7cc02cf4⟩
    let b := fused r (fraction + ⟨0xc0513b4d4879e55e⟩) ⟨0x4118b31b87eb8904⟩
    let p := r * ⟨0x3d25e52272e0eaec⟩ * a * b
    let e := k / 128
    if e ≥ -1022 then scaleNormal (fused p center center) e else
      let m := scaleNormal center (e+1022)
      let s := m+1
      let lo := fused m p (m-(s-1))
      ((s+lo)-1) * ⟨0x0010000000000000⟩
open SFT.Host.Text (chars)
def fieldDigits (xs : List Char) : Nat :=
 xs.foldl (fun n c => n*10 + (c.toNat - 48)) 0

def signedInteger? (s : String) : Option Int := do
 let xs := chars s
 let neg := xs.head? == some '-'
 let ds := if neg then xs.drop 1 else xs
 if !SFT.Host.DecimalText.isNat ds then none else
 let n := fieldDigits (ds.filter Char.isDigit)
 return if neg then -(Int.ofNat n) else Int.ofNat n

/-- Signed decimal with optional fraction and exponent, in JSON syntax. -/
def parseDecimal (s : String) : Except String Scalar := do
 let xs := ((chars s).dropWhile Char.isWhitespace).reverse.dropWhile Char.isWhitespace |>.reverse
 let neg := xs.head? == some '-'
 let (whole,rest) := (if neg then xs.drop 1 else xs).span Char.isDigit
 if whole.isEmpty || (whole.head? == some '0' && whole.length > 1) then throw "invalid decimal integer"
 let point := rest.head? == some '.'
 let (frac,rest) := if point then (rest.drop 1).span Char.isDigit else ([],rest)
 if point && frac.isEmpty then throw "invalid decimal fraction"
 let mut power : Int := -(Int.ofNat frac.length)
 if !rest.isEmpty then
  if rest.head? != some 'e' && rest.head? != some 'E' then throw "invalid decimal suffix"
  let t := rest.drop 1
  let minus := t.head? == some '-'
  let ds := if minus || t.head? == some '+' then t.drop 1 else t
  if ds.isEmpty || !ds.all Char.isDigit then throw "invalid decimal exponent"
  let e := fieldDigits ds
  if !minus && e > USize.size then throw "exp too large"
  power := power + (if minus then -(Int.ofNat e) else Int.ofNat e)
 let m := fieldDigits (whole ++ frac)
 if m == 0 then return 0
 let v : Scalar := if power > 308 then ⟨0x7ff0000000000000⟩
   else if power < -(Int.ofNat (whole.length + frac.length + 324)) then 0
   else Scalar.ofScientific m (power < 0) power.natAbs
 return if neg then -v else v
end Scalar
end SFT.Host.Binary64
