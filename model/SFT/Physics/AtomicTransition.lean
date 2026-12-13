import SFT.Physics.CubicAtomicSupport
namespace SFT.Physics.AtomicTransition
set_option genInjectivity false in
structure Selection where
 orbitalStep : Nat
 magneticOrientations : Nat
 completeSpatialOrientations : Nat
 carrierConserved : Bool
 oneStepRequired : Bool

theorem Selection.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Selection.mk x0 x1 x2 x3 x4 = Selection.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Selection.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Selection.mk x0 x1 x2 x3 x4 = Selection.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Selection.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def transitionSelection : Except String Selection := do
 let binary ← AlphaCovers.binaryCount
 let cubic ← CubicAtomicSupport.cubicCoordination
 pure ⟨1,binary,cubic,true,true⟩
theorem completeSourceRecord : transitionSelection=.ok ⟨1,2,6,true,true⟩ := rfl
end SFT.Physics.AtomicTransition
