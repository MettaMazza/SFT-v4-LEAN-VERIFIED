import SFT.Physics.SymmetricSourceConservation
namespace SFT.Physics.SymmetricSourceConservationGeneral
open SymmetricSourceConservation
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Position where
 time : Nat
 axisOne : Nat
 axisTwo : Nat
 axisThree : Nat
 deriving BEq,DecidableEq,Repr

theorem Position.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Position.mk x0 x1 x2 x3 = Position.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Position.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Position.mk x0 x1 x2 x3 = Position.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Position.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def shift (c : Coordinate) (p : Position) : Position := match c with
 | .time => {p with time:=p.time+1}
 | .axisOne => {p with axisOne:=p.axisOne+1}
 | .axisTwo => {p with axisTwo:=p.axisTwo+1}
 | .axisThree => {p with axisThree:=p.axisThree+1}
theorem generatedShiftsCommute (a b : Coordinate) (p : Position) : shift a (shift b p)=shift b (shift a p) := by cases a <;> cases b <;> rfl
def derivativeWord : List Coordinate → Position → Position
 | [],p => p
 | x::xs,p => shift x (derivativeWord xs p)
private theorem insertActs (x : Coordinate) (xs : List Coordinate) (p : Position) :
 derivativeWord (insertCoordinate x xs) p=shift x (derivativeWord xs p) := by
 induction xs with
 | nil => rfl
 | cons y ys ih =>
  unfold insertCoordinate
  split
  · rfl
  · change shift y (derivativeWord (insertCoordinate x ys) p)=shift x (shift y (derivativeWord ys p))
    rw [ih,generatedShiftsCommute]
theorem canonicalWordPreservesShifts (xs : List Coordinate) (p : Position) :
 derivativeWord (canonicalDerivatives xs) p=derivativeWord xs p := by
 induction xs with
 | nil => rfl
 | cons x xs ih =>
  change derivativeWord (insertCoordinate x (canonicalDerivatives xs)) p=shift x (derivativeWord xs p)
  rw [insertActs,ih]
def appendLayer (layer : Position) (p : Position) : Position :=
 ⟨p.time+layer.time,p.axisOne+layer.axisOne,p.axisTwo+layer.axisTwo,p.axisThree+layer.axisThree⟩
theorem everyAddedLayerPreservesCommutation (a b : Coordinate) (layer p : Position) :
 shift a (shift b (appendLayer layer p))=shift b (shift a (appendLayer layer p)) := generatedShiftsCommute a b _
theorem everyFiniteWordPreservesCanonicalAction (word : List Coordinate) (layer p : Position) :
 derivativeWord (canonicalDerivatives word) (appendLayer layer p)=derivativeWord word (appendLayer layer p) := canonicalWordPreservesShifts word _
end SFT.Physics.SymmetricSourceConservationGeneral
