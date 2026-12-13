import SFT.Physics.LatticeCurvature
namespace SFT.Physics.GravitySelfSource
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier LeptonIntervals VacuumLedgerProofs
set_option genInjectivity false in
structure Result where
 source : Rat
 coupling : Rat
 linearField : Rat
 fieldEnergy : Rat
 selfSourceCorrection : Rat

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


def nonlinearGravity : Except String Result := do
 let source : Rat := ⟨1,3,by decide,by decide⟩
 let binary ← AlphaCovers.binaryCount
 let coupling ← LeptonRatios.divide (asFraction one) (wholeRatio binary)
 let linear := multiply source coupling
 let energy := multiply linear linear
 let correction := multiply energy coupling
 let expected : Rat := ⟨1,72,by decide,by decide⟩
 if !correction.blt expected && !expected.blt correction then
  pure ⟨source,coupling,linear,energy,correction⟩
 else throw "gravity self-source correction did not close"

def originalRecord : Result := ⟨⟨1,3,by decide,by decide⟩,⟨1,2,by decide,by decide⟩,
 ⟨1,6,by decide,by decide⟩,⟨1,36,by decide,by decide⟩,⟨1,72,by decide,by decide⟩⟩

theorem completeSourceRecord : nonlinearGravity=.ok originalRecord := by
 unfold nonlinearGravity
 rw [AlphaCovers.binaryCountTwo]
 rfl

theorem retainedEnergySquare : originalRecord.fieldEnergy=multiply originalRecord.linearField originalRecord.linearField := rfl

theorem retainedSourceReentry : originalRecord.selfSourceCorrection=multiply originalRecord.fieldEnergy originalRecord.coupling := rfl
end SFT.Physics.GravitySelfSource
