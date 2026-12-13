import SFT.Applications.Discovery.USDECore
import SFT.Host.Binary64Scalar
namespace SFT.Host.Binary64.Scalar
def discoveryPow (x y : Scalar) : Scalar := ⟨LengthPower.discoveryPowerBits x.bits y.bits⟩
def log10 (x : Scalar) : Scalar := ⟨LengthPower.decimalLogBits x.bits⟩
end SFT.Host.Binary64.Scalar
open SFT.Host.Binary64 (Scalar)
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.USDEEigenvalues
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Display
open SFT.Host.Text

def polynomial (e2 e3 x : Scalar) : Scalar := Scalar.discoveryPow x 3 - Scalar.discoveryPow x 2 + e2*x - e3

def bisectLoop (e2 e3 : Scalar) (signA : Bool) : Nat → Scalar → Scalar → Scalar
 | 0, a, b => (a+b)/2
 | fuel+1, a, b =>
  let c := (a+b)/2
  if (polynomial e2 e3 c > 0) == signA then bisectLoop e2 e3 signA fuel c b
  else bisectLoop e2 e3 signA fuel a c

def bisect (e2 e3 lo hi : Scalar) : Scalar := bisectLoop e2 e3 (polynomial e2 e3 lo > 0) 64 lo hi

def solveCoefficients (e2 e3 : Scalar) : List Scalar :=
 let discriminant := 1.0-3.0*e2
 -- Negative real discriminants enter the source's complex branch, whose
 -- comparison in bisection raises and is caught by its try/except.
 if discriminant < 0 then [] else
 let det := Scalar.discoveryPow discriminant (1.0/2.0)
 let xMinus := (1.0-det)/3.0
 let xPlus := (1.0+det)/3.0
 let x1 := bisect e2 e3 0 xMinus
 let x2 := bisect e2 e3 xMinus xPlus
 let x3 := bisect e2 e3 xPlus 1.0
 [Scalar.discoveryPow x1 2,Scalar.discoveryPow x2 2,Scalar.discoveryPow x3 2]

def solveEigenvalues (sector : Int) : Except String (List Scalar) :=
 if sector = 0 then .error "float division by zero"
 else
  let e2 := 1.0 / Scalar.ofInt (sector*2)
  let e3 := 1.0 / Scalar.ofInt (2*wholePower sector 5-1)
  .ok (solveCoefficients e2 e3)

set_option genInjectivity false in
structure FamilyResult where
 a : Nat
 b : Nat
 c : Nat
 d : Nat
 power : Nat
 eigenvalues : List Scalar
 description : String

theorem FamilyResult.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : FamilyResult.mk x0 x1 x2 x3 x4 x5 x6 = FamilyResult.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem FamilyResult.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : FamilyResult.mk x0 x1 x2 x3 x4 x5 x6 = FamilyResult.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact FamilyResult.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def familyDescription (a b c d power : Nat) : String :=
 join ["e2=",number (Int.ofNat a),"/(",number (Int.ofNat b),"*m), e3=",number (Int.ofNat c),"/(",number (Int.ofNat d),"*m^",number (Int.ofNat power),"-1)"]

def solveEigenvaluesOpenEnded (sector : Int) : Except String (List FamilyResult) :=
 if sector = 0 then .error "float division by zero"
 else if sector = 1 ∨ sector = -1 then .error "float division by zero"
 else .ok ((List.range 5).flatMap fun ai => (List.range 5).flatMap fun bi =>
  (List.range 5).flatMap fun ci => (List.range 5).flatMap fun di =>
   [3,4,5].filterMap fun power =>
    let a := ai+1
    let b := bi+1
    let c := ci+1
    let d := di+1
    let e2 := Scalar.ofNat a / Scalar.ofInt (Int.ofNat b*sector)
    let e3 := Scalar.ofNat c / Scalar.ofInt (Int.ofNat d*wholePower sector (Int.ofNat power)-1)
    let eigenvalues := solveCoefficients e2 e3
    if eigenvalues.isEmpty then none else some {a,b,c,d,power,eigenvalues,description := familyDescription a b c d power})
end SFT.Applications.Discovery.USDEEigenvalues
