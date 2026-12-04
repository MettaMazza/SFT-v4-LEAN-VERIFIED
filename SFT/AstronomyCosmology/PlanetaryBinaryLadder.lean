import SFT.Mathematics.ExactRatioRelations
import SFT.Host.Canonical
namespace SFT.AstronomyCosmology.PlanetaryBinaryLadder
open SFT.Foundation.ExactOperations SFT.Mathematics.ExactRatioRelations SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def start : PositiveFraction := ratio 1 128 (by decide) (by decide)
def valueAt (k : Nat) : PositiveFraction := compose start (ratio (2^k) 1 (Nat.pow_pos (by decide)) (by decide))
def values : List PositiveFraction := (List.range 8).map valueAt
def ratioAt (k : Nat) : PositiveFraction := compose (valueAt (k+1)) (reciprocal (valueAt k))
def ratios : List PositiveFraction := (List.range 7).map ratioAt
def terminal : PositiveFraction := valueAt 7
def fractionValue (q : PositiveFraction) : Canonical.Value := .object [
 ("numerator",.integer (.ofNat q.numerator)),("denominator",.integer (.ofNat q.denominator))]
def ratioCheck (q : PositiveFraction) : Bool := q.numerator==2 && q.denominator==1
def record : Canonical.Value := .object [
 ("start",fractionValue start),("values",.array (values.map fractionValue)),
 ("ratios",.array (ratios.map fractionValue)),("terminal",fractionValue terminal)]
theorem completeEightValues : values.length=8 := rfl
theorem completeSevenRatios : ratios.length=7 := rfl
theorem allRatiosTwo : ratios.all ratioCheck=true := rfl
theorem terminalOne : terminal.numerator=1 ∧ terminal.denominator=1 := ⟨rfl,rfl⟩
theorem terminalIsLast : values.reverse.head?=some terminal := rfl
theorem exactLadder : values.map (fun q => (q.numerator,q.denominator))=[(1,128),(1,64),(1,32),(1,16),(1,8),(1,4),(1,2),(1,1)] := rfl
theorem ratiosFromValues : ratios=[compose (valueAt 1) (reciprocal (valueAt 0)),compose (valueAt 2) (reciprocal (valueAt 1)),compose (valueAt 3) (reciprocal (valueAt 2)),compose (valueAt 4) (reciprocal (valueAt 3)),compose (valueAt 5) (reciprocal (valueAt 4)),compose (valueAt 6) (reciprocal (valueAt 5)),compose (valueAt 7) (reciprocal (valueAt 6))] := rfl
theorem startIsFirst : values.head?=some start := rfl
end SFT.AstronomyCosmology.PlanetaryBinaryLadder
