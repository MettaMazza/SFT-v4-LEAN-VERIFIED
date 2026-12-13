import SFT.Physics.MirrorMassClosure
namespace SFT.Physics.MixingRowCoupling
open LeptonIntervals VacuumLedgerProofs
set_option genInjectivity false in
structure Result where
 quarkRowSum : Rat
 quarkLock : Rat
 leptonRowSum : Rat
 leptonLock : Rat

theorem Result.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Result.mk x0 x1 x2 x3 = Result.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Result.mk x0 x1 x2 x3 = Result.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def interEntryCouplings : Except String Result := do
 let matrices ← MixingCorrespondence.mixingCorrespondence
 let quarkRow ← LeptonRatios.atIndex matrices.quarkMatrix 0
 let leptonRow ← LeptonRatios.atIndex matrices.leptonMatrix 0
 let quarkTotal ← MirrorMassClosure.sumFromFirst quarkRow
 let leptonTotal ← MirrorMassClosure.sumFromFirst leptonRow
 let quarkResidue := subtract quarkTotal (wholeRatio 1)
 let leptonResidue := subtract leptonTotal (wholeRatio 1)
 if !(quarkResidue == matrices.quarkLock) || !(leptonResidue == matrices.leptonLock) then
   throw "mixing rows did not return their generating locks"
 pure ⟨quarkTotal,quarkResidue,leptonTotal,leptonResidue⟩
def originalRecord : Result := ⟨normalize 5 3 (by decide),normalize 2 3 (by decide),normalize 3 2 (by decide),normalize 1 2 (by decide)⟩
theorem completeSourceRecord : interEntryCouplings=.ok originalRecord := rfl
theorem bothOriginalLocks : originalRecord.quarkLock=normalize 2 3 (by decide) ∧
 originalRecord.leptonLock=normalize 1 2 (by decide) := ⟨rfl,rfl⟩
end SFT.Physics.MixingRowCoupling
