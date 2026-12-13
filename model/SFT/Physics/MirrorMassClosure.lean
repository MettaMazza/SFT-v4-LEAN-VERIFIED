import SFT.Physics.MixingCorrespondence
namespace SFT.Physics.MirrorMassClosure
open LeptonIntervals VacuumLedgerProofs
set_option genInjectivity false in
structure Result where
 positions : List Rat
 shortfalls : List Rat
 positionSum : Rat
 shortfallSum : Rat
 mirrorClosed : Bool

theorem Result.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Result.mk x0 x1 x2 x3 x4 = Result.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Result.mk x0 x1 x2 x3 x4 = Result.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def sumFromFirst : List Rat → Except String Rat
 | [] => .error "IndexError: tuple index out of range"
 | x::xs => .ok (xs.foldl add x)
def mirrorMassClosure : Except String Result := do
 let positions ← MixingCorrespondence.leptonMassBasis
 let shortfalls := positions.map (fun value => subtract (wholeRatio 1) value)
 if !(shortfalls == positions.reverse) then throw "lepton position/shortfall mirror failed"
 let positionSum ← sumFromFirst positions
 let shortfallSum ← sumFromFirst shortfalls
 pure ⟨positions,shortfalls,positionSum,shortfallSum,true⟩
def originalRecord : Result :=
 ⟨MixingCorrespondence.originalLeptonBasis,MixingCorrespondence.originalLeptonBasis.reverse,
 normalize 3 2 (by decide),normalize 3 2 (by decide),true⟩
theorem completeSourceRecord : mirrorMassClosure=.ok originalRecord := rfl
theorem exactReverse :
 MixingCorrespondence.originalLeptonBasis.map (fun value => subtract (wholeRatio 1) value)=
 MixingCorrespondence.originalLeptonBasis.reverse := rfl
theorem bothCompleteSums :
 sumFromFirst originalRecord.positions=.ok (normalize 3 2 (by decide)) ∧
 sumFromFirst originalRecord.shortfalls=.ok (normalize 3 2 (by decide)) := ⟨rfl,rfl⟩
/-- Every reverse-invariant observable agrees on the two original complete carriers. -/
theorem everySymmetricInvariant {α : Type} (observable : List Rat → α)
 (symmetric : ∀ xs, observable xs.reverse=observable xs) :
 observable originalRecord.shortfalls=observable originalRecord.positions :=
 symmetric MixingCorrespondence.originalLeptonBasis
end SFT.Physics.MirrorMassClosure
