import SFT.Materials.Lattice
namespace SFT.Materials.CubicCoordination
open SFT.Mathematics.DiscreteObjects
set_option genInjectivity false in
structure OrientedNeighbour where
 generator : String
 orientation : String
 deriving DecidableEq

theorem OrientedNeighbour.mk.inj {x0 x1 y0 y1} (h : OrientedNeighbour.mk x0 x1 = OrientedNeighbour.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem OrientedNeighbour.mk.inj_iff {x0 x1 y0 y1} : OrientedNeighbour.mk x0 x1 = OrientedNeighbour.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact OrientedNeighbour.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def neighbours : List String → List OrientedNeighbour
 | [] => []
 | g::rest => ⟨g,"first-fibre"⟩ :: ⟨g,"second-fibre"⟩ :: neighbours rest

def simpleCubicNeighbours (generators : List String) : Except String (List OrientedNeighbour) :=
 if generators.isEmpty || !(distinct generators) then
   .error "directions must be a nonempty distinct generated carrier"
 else .ok (neighbours generators)

theorem neighbourCount (generators : List String) :
 (neighbours generators).length = generators.length * 2 := by
 induction generators with
 | nil => rfl
 | cons g rest ih =>
   change (neighbours rest).length+1+1 = (rest.length+1)*2
   rw [ih,Nat.succ_mul]

def simpleCubicCoordination : Except String Nat := do
 let rows ← simpleCubicNeighbours ["axis-one","axis-two","axis-three"]
 .ok rows.length

theorem coordinationSix : simpleCubicCoordination = .ok 6 := rfl

theorem emptyRejected : simpleCubicNeighbours [] =
 .error "directions must be a nonempty distinct generated carrier" := rfl
end SFT.Materials.CubicCoordination
