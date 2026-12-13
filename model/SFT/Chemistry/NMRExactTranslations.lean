import SFT.Chemistry.NMRSourceLoops
import SFT.Chemistry.MassIsotopeFragmentAnalysis
namespace SFT.Chemistry.NMRExactTranslations
open SFT.Host NuclideCarrierAnalysis
abbrev V := Canonical.Value
set_option genInjectivity false in
structure DecimalToken where
 negative : Bool
 coefficient : Nat
 exponent : Int

theorem DecimalToken.mk.inj {x0 x1 x2 y0 y1 y2} (h : DecimalToken.mk x0 x1 x2 = DecimalToken.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem DecimalToken.mk.inj_iff {x0 x1 x2 y0 y1 y2} : DecimalToken.mk x0 x1 x2 = DecimalToken.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact DecimalToken.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def digits (cs : List Char) : Option Nat :=
 if cs.isEmpty then none else cs.foldlM (fun n c => do
  let d ← MassIsotopeFragmentAnalysis.decimalDigit c
  pure (10*n+d)) 0

def sign (cs : List Char) : Bool × List Char :=
 match cs with
 | [] => (false,[])
 | c::tail => if c.toNat == 45 then (true,tail) else if c.toNat == 43 then (false,tail) else (false,cs)

def parseDecimal (token : String) : Except String DecimalToken := do
 let cs := (Text.chars (NMRSourceLoops.stripped token)).filter (fun c=>c.toNat != 95)
 let (negative,body) := sign cs
 let lowered := String.ofList (body.map (fun c=>if 65 ≤ c.toNat && c.toNat ≤ 90 then Char.ofNat (c.toNat+32) else c))
 if Text.equal lowered "inf" || Text.equal lowered "infinity" ||
   (NMRSourceLoops.starts lowered "nan" && ((Text.chars lowered).drop 3).all (fun c=>(MassIsotopeFragmentAnalysis.decimalDigit c).isSome)) ||
   (NMRSourceLoops.starts lowered "snan" && ((Text.chars lowered).drop 4).all (fun c=>(MassIsotopeFragmentAnalysis.decimalDigit c).isSome)) then
  throw "non-finite external NMR token"
 let mantissa := body.takeWhile (fun c=>c.toNat != 101 && c.toNat != 69)
 let tail := body.drop mantissa.length
 let exponent ← if tail.isEmpty then pure (0 : Int) else do
  let (neg,es) := sign (tail.drop 1)
  let n ← match digits es with
   | none => .error "[<class 'decimal.ConversionSyntax'>]"
   | some n => .ok n
  pure (if neg then -(Int.ofNat n) else Int.ofNat n)
 let integral := mantissa.takeWhile (fun c=>c.toNat != 46)
 let suffix := mantissa.drop integral.length
 let fractional := suffix.drop 1
 let ds := integral ++ fractional
 let coefficient ← match digits ds with
  | none => .error "[<class 'decimal.ConversionSyntax'>]"
  | some n => .ok n
 pure ⟨negative,coefficient,exponent-Int.ofNat fractional.length⟩

-- Decimal's unary abs uses the source runtime's default precision 28 and
-- ROUND_HALF_EVEN. The decimal inscription itself is parsed without rounding.
def magnitude (v : DecimalToken) : Nat × Nat :=
 let length := (Nat.toDigits 10 v.coefficient).length
 let removed := length-28
 let scale := 10^removed
 let q := v.coefficient/scale
 let remainder := v.coefficient%scale
 let rounded := if 2*remainder > scale || (2*remainder == scale && q%2 == 1) then q+1 else q
 let exponent := v.exponent+Int.ofNat removed
 let pair := match exponent with
  | .ofNat n => (rounded*10^n,1)
  | .negSucc n => (rounded,10^(n+1))
 let divisor := Nat.gcd pair.1 pair.2
 (pair.1/divisor,pair.2/divisor)

def assertTranslation (tag mainTag positiveSide negativeSide token : String)
 (translation : V) (rateZero : Bool := false) : Except String Unit := do
 let native ← field translation "native_magnitude" >>= text
 if Text.equal token "." || Text.equal token "?" then
  let custody ← field translation "custody_status" >>= text
  if !Text.equal native "EmptyOne" || !Text.equal custody "absent-or-unreported" then
   throw "absent NMR field lost structural EmptyOne custody"
  return ()
 let value ← parseDecimal token
 if value.coefficient == 0 then
  if !Text.equal native "EmptyOne" then throw "external zero entered native NMR magnitude"
  if Text.equal tag mainTag && rateZero then
   let custody ← field translation "custody_status" >>= text
   let side ← field translation "native_side" >>= text
   if !Text.equal custody "unresolved-external-zero-inscription" || !Text.equal side "unresolved" then
    throw "external zero rate was not retained as unresolved structural absence"
  return ()
 let pair := magnitude value
 let expected := Text.intercalate "/" [String.ofList (Nat.toDigits 10 pair.1),String.ofList (Nat.toDigits 10 pair.2)]
 if !Text.equal native expected then throw "exact rational NMR translation changed"
 if Text.equal tag mainTag then
  let side ← field translation "native_side" >>= text
  if !Text.equal side (if value.negative then negativeSide else positiveSide) then throw "held NMR side changed"
 return ()

def assertExactTranslations (rows : List V) (mainTag positiveSide negativeSide : String)
 (rateZero : Bool := false) : Except String Unit := do
 let _ ← rows.mapM fun row => do
  let translations ← field row "exact_translation" >>= fields
  let raw ← field row "raw"
  let _ ← translations.mapM fun (tag,translation) => do
   let token ← field raw tag >>= text
   assertTranslation tag mainTag positiveSide negativeSide token translation rateZero
  pure ()
 return ()
end SFT.Chemistry.NMRExactTranslations
