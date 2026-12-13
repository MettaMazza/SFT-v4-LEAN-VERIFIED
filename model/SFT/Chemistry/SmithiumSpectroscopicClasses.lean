import SFT.Chemistry.SmithiumIonLadder
namespace SFT.Chemistry.SmithiumSpectroscopicClasses
open SFT.Physics
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Record where
 conventionalOrbitalLabel : String
 conventionalOrbitalRank : Nat
 foldOrbitRank : Nat
 capacity : Nat
 occupation : Nat
 holes : Nat
 electricDipoleAdjacentClasses : List String
 lineEnergy : String
 wavelength : String

theorem Record.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Record.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Record.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Record.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Record.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


def spectroscopicClassRecord : Except String Record := do
 let capacity ← AtomicOrbitCapacity.orbitCapacity (.integer 5)
 let holeCapacity ← AtomicOrbitCapacity.orbitCapacity (.integer 5)
 pure ⟨"g",4,5,capacity,6,holeCapacity-6,["g-to-f","g-to-h","f-to-g","h-to-g"],
 "unselected-standing-measurement","unselected-standing-measurement"⟩

theorem exactRecord : spectroscopicClassRecord = .ok
 ⟨"g",4,5,18,6,12,["g-to-f","g-to-h","f-to-g","h-to-g"],
 "unselected-standing-measurement","unselected-standing-measurement"⟩ := rfl

theorem generatedEighteenStates : (AtomicOrbitCapacity.states (AtomicOrbitCapacity.orientations 4)).length = 18 :=
 AtomicOrbitCapacity.generatedCapacity 4

theorem predecessorOccupation : (do
 let record ← spectroscopicClassRecord
 GBlockOperations.subshellOccupation (.integer 126) (.integer 5) (.integer (.ofNat record.foldOrbitRank))) = .ok [6] := by
 rw [exactRecord]
 exact Smithium.fiveGSix

theorem completeOccupationAndHoles (record : Record) (h : spectroscopicClassRecord = .ok record) :
 record.occupation+record.holes = record.capacity := by
 rw [exactRecord] at h
 cases Except.ok.inj h
 rfl

theorem foldConventionalRank (record : Record) (h : spectroscopicClassRecord = .ok record) :
 record.foldOrbitRank = record.conventionalOrbitalRank+1 := by
 rw [exactRecord] at h
 cases Except.ok.inj h
 rfl

def adjacentRankPairs : List (Nat × Nat) := [(4,3),(4,5),(3,4),(5,4)]
def oneRankApart (p : Nat × Nat) : Bool := p.1+1 == p.2 || p.2+1 == p.1

theorem allFourE1Directions : adjacentRankPairs.all oneRankApart = true := rfl
theorem exactlyFourClasses : (do let r ← spectroscopicClassRecord; pure r.electricDipoleAdjacentClasses.length) = .ok 4 := rfl

theorem noLineValueInvented (record : Record) (h : spectroscopicClassRecord = .ok record) :
 record.lineEnergy = "unselected-standing-measurement" ∧
 record.wavelength = "unselected-standing-measurement" := by
 rw [exactRecord] at h
 cases Except.ok.inj h
 exact ⟨rfl,rfl⟩

theorem ionOccupationDoesNotChangeAdjacency (record : Record) (occupation : Nat) :
 ({record with occupation := occupation}).electricDipoleAdjacentClasses = record.electricDipoleAdjacentClasses := rfl
end SFT.Chemistry.SmithiumSpectroscopicClasses
