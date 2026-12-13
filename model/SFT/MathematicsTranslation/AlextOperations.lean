import SFT.MathematicsTranslation.ArithmeticOperations
import SFT.MathematicsTranslation.GeneratedLaw
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic
namespace SFT.MathematicsTranslation.Alext

def val (n p : Nat) (hn : n > 0) (hp : p > 1) : Nat := Arithmetic.valuation n p hn hp

theorem val_unfold (n p : Nat) (hn : 0 < n) (hp : 1 < p) :
    val n p hn hp = if h : n % p = 0 then
      1 + val (n/p) p (Arithmetic.quotientPositive hn hp h) hp else 0 :=
  Arithmetic.valuation_unfold n p hn hp

def natPower (q : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => natPower q n * q
local instance : Pow Rat Nat := ⟨natPower⟩

def noRationalSquareTwo (bound : Nat) : Bool :=
 !((List.range' 1 bound).any fun b =>
   (List.range' 1 (2*bound)).any fun a => ((a : Rat)/b)^2 == 2)

def observation001 := decide (((7:Rat)/5)^2 < 2 ∧ (2:Rat) < ((3:Rat)/2)^2)
def observation002 := decide (((5:Rat)/4)^3 < 2 ∧ (2:Rat) < ((4:Rat)/3)^3)
def observation003 := (1+2,1+1) == (3,2)
def observation004 := (List.range' 1 4).all fun a => (List.range' 1 4).any fun b => (a*b)%5 == 1
def observation005 := ([1,2,4].map fun x => (x*x)%7) == [1,4,2]
def observation006 := ((List.range 5).map fun k => (1+k)%5) == [1,2,3,4,0]
def observation007 := (1*1,1*1,1*1+1*1) == (1,1,2)
def observation008 := decide ((4:Rat)/3 < (7:Rat)/5)
def observation009 := val 81 3 (by decide) (by decide) == 4
def observation010 := noRationalSquareTwo 20

-- Additional consequences are separate from the source's existential inverse test.
def labels := List.range 5
def units := List.range' 1 4
theorem tableClosure : (labels.all fun a => labels.all fun b =>
    labels.contains ((a+b)%5) && labels.contains ((a*b)%5)) = true := by decide +kernel

theorem uniqueInverses : (units.map fun a => units.filter fun b => (a*b)%5 == 1) =
    [[1],[3],[2],[4]] := by decide +kernel

theorem identityTable : (labels.all fun a =>
    (a+0)%5 == a && (0+a)%5 == a && (a*1)%5 == a && (1*a)%5 == a) = true := by decide +kernel

end SFT.MathematicsTranslation.Alext
