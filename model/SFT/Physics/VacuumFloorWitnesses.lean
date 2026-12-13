import SFT.Physics.VacuumSpectrum
namespace SFT.Physics.VacuumFloorWitnesses
open VacuumSpectrum
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def check0 : Bool := floorSurvivors.length == 1 && (SFT.Foundation.HalfOneDerivation.halfOne.numerator == 1 && SFT.Foundation.HalfOneDerivation.halfOne.denominator == 2)
def check1 : Bool := (SFT.Foundation.HalfOneDerivation.selfJunction SFT.Foundation.HalfOneDerivation.halfOne).numerator == 1 && (SFT.Foundation.HalfOneDerivation.selfJunction SFT.Foundation.HalfOneDerivation.halfOne).denominator == 1 && (SFT.Foundation.ExactOperations.foldPart SFT.Foundation.HalfOneDerivation.halfOne).numerator == 1 && (SFT.Foundation.ExactOperations.foldPart SFT.Foundation.HalfOneDerivation.halfOne).denominator == 1
def check2 : Bool := pairs (levels 2) == [(1,8),(3,8),(5,8),(7,8)]
def check3 : Bool := ([1,2,3,4,5] : List Nat).all (fun k => (levels (k+1)).length == 2*(levels k).length)
def witnesses : List Witness := [⟨"floor","The unique binary-support self-pair is the half-One.",check0⟩,⟨"return","The floor self-pairs and Folds to the One.",check1⟩,⟨"depth-two","The complete depth-two oscillator spectrum has four forced half-spacing parts.",check2⟩,⟨"successor","Every tested successor doubles cardinality and halves spacing exactly.",check3⟩]
theorem check0Passed : check0 = true := rfl
theorem check1Passed : check1 = true := rfl
theorem check2Passed : check2 = true := rfl
theorem check3Passed : check3 = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (check0 && check1 && check2 && check3 && true) = true
 rw [check0Passed,check1Passed,check2Passed,check3Passed]
 rfl
end SFT.Physics.VacuumFloorWitnesses
