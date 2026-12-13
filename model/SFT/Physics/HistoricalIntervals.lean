import SFT.Physics.RestoredComparisons
import SFT.Physics.ProtonRadius
import SFT.Physics.CoupledMapCriticality

namespace SFT.Physics.HistoricalIntervals
open LeptonIntervals RestoredComparisons
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

-- Both radius formulas use the same reduced Compton scale. Every measurement
-- is compared by the same closed-interval rule, including the historical one.
def around (centre width : Rat) : Bounds :=
 (subtract centre width, add centre width)

def scale := around (normalize 210308910051 1000000000000 (by decide))
                    (normalize 66 1000000000000 (by decide))

def electronic := around (normalize 8406 10000 (by decide)) (normalize 15 10000 (by decide))
def muonic := around (normalize 84060 100000 (by decide)) (normalize 39 100000 (by decide))
def current := around (normalize 84075 100000 (by decide)) (normalize 64 100000 (by decide))
def historical := around (normalize 8751 10000 (by decide)) (normalize 61 10000 (by decide))
def scatteringCentre := normalize 831 1000 (by decide)
def statistical := normalize 7 1000 (by decide)
def systematic := normalize 12 1000 (by decide)

def radius (wavelength : Bounds) (observations : List Bounds) :
 Except String (List ((Bool × Bool) × (Bool × Bool))) := do
 if !zero.blt wavelength.1 || wavelength.2.blt wavelength.1 then throw "invalid wavelength interval"
 let predict := fun (coefficient : Rat) =>
   (multiply wavelength.1 coefficient, multiply wavelength.2 coefficient)
 let leading := predict (← ProtonRadius.leadingRadiusMultiplier)
 let terminal := predict (← ProtonRadius.terminalRadiusCoefficient)
 observations.mapM fun observed => do
   let first ← compareBounds leading observed
   let second ← compareBounds terminal observed
   pure (first,second)

theorem pairedRadii :
 radius scale [electronic,muonic,current,historical,
   around scatteringCentre statistical,around scatteringCentre (add statistical systematic)] =
 .ok [((true,true),(true,true)),((false,false),(true,true)),
      ((true,true),(true,true)),((false,false),(false,false)),
      ((false,false),(false,false)),((true,true),(true,true))] := rfl

-- A shifted observation can favour the leading formula alone.
theorem leadingOnly :
 radius scale [around (normalize 84124 100000 (by decide)) (normalize 1 100000 (by decide))] =
 .ok [((true,true),(false,false))] := rfl

def slope (power : Rat) (central full : Bounds) : Except String (Bool × Bool) := do
 let point := (power,power)
 let centre ← compareBounds point central
 let complete ← compareBounds point full
 pure (centre.2,complete.2)

def centralSlope := around (normalize 77 20 (by decide)) (normalize 9 100 (by decide))
def fullSlope := (normalize 7 2 (by decide),normalize 4 1 (by decide))

theorem upperEndpoint :
 slope (normalize 4 1 (by decide)) centralSlope fullSlope = .ok (false,true) := rfl

theorem narrowerUpperEndpoint :
 slope (normalize 4 1 (by decide)) centralSlope
   (fullSlope.1,normalize 399 100 (by decide)) = .ok (false,false) := rfl

-- The normalized transverse test changes class on either side of the
-- threshold. Its label count is a model input distinct from lattice size.
theorem normalizedClasses :
 CoupledMapCriticality.stabilityClass (.integer 2) (normalize 1 3 (by decide)) = .ok "strict-expansion" ∧
 CoupledMapCriticality.stabilityClass (.integer 2) (normalize 1 2 (by decide)) = .ok "neutral-boundary" ∧
 CoupledMapCriticality.stabilityClass (.integer 2) (normalize 2 3 (by decide)) = .ok "strict-contraction" :=
 ⟨rfl,rfl,rfl⟩
end SFT.Physics.HistoricalIntervals
