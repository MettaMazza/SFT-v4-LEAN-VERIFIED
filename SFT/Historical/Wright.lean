import SFT.Historical.Market
import SFT.Historical.DarkSectors
namespace HistoricalWright
open SFT.Foundation.FractionReduction HistoricalMarket HistoricalDark

-- Keep the paper's square law separate from the simulator's triangular sum.
def squareLoss (n m : Nat) : Ratio := (n*n-m*m,2*n)
def triangularLoss (n m : Nat) : Ratio := (n*(n+1)-m*(m+1),4*n)
def floorModes (n a b : Nat) := n*a/b

theorem floorBound (n a b : Nat) (hb : 0<b) :
 b*floorModes n a b ≤ n*a := by
 have e := remainderQuotient (n*a) b hb
 exact e ▸ Nat.le_add_left (b*(n*a/b)) (n*a%b)

-- Cross-multiplied relative correction ≤ (a/b)^2 for the unclamped floor.
theorem correction (n a b : Nat) (hb : 0<b) :
 (b*floorModes n a b)*(b*floorModes n a b) ≤ (n*a)*(n*a) :=
 Nat.mul_le_mul (floorBound n a b hb) (floorBound n a b hb)

theorem lossBalance (n m : Nat) (h : m≤n) :
 (squareLoss n m).1 + m*m = n*n :=
 subtractAdd _ _ (Nat.mul_le_mul h h)

theorem distinctLaws : squareLoss 8 2=(60,16) ∧ triangularLoss 8 2=(66,32) ∧
 floorModes 8 1 100=0 ∧ max 1 (floorModes 8 1 100)=1 := ⟨rfl,rfl,rfl,rfl⟩

theorem reportBound :
 let n := 2^56
 let m := floorModes n 10 15150000
 4*n*n < 10^13*m*m ∧ 10^13*m*m < 5*n*n := by decide

theorem spatialRatio : 3*2=6 ∧ 6=3*2 := ⟨rfl,rfl⟩

def pi : Float := 3.141592653589793
def hc : Float := 1.0545718e-34 * 299792458
def wavelength : Float := 2.103e-16
def physical (k : Nat) (radius : Float) (microns : Nat) (nearest : Bool) :
 Nat × Float × Float :=
 let n := 2^k
 let span := n.toFloat*wavelength
 let gap := microns.toFloat*1e-6
 let raw := gap/span*n.toFloat
 let m := if nearest then max 1 raw.round.toUInt64.toNat else raw.toUInt64.toNat
 let loss := squareLoss n m
 let area := loss.1.toFloat/loss.2.toFloat*hc/(span*span*span)
 let force := 2*pi*radius*area*1e12
 let reference := pi*pi*pi*hc*radius/(360*gap*gap*gap)*1e12
 (m,force,reference)
end HistoricalWright
