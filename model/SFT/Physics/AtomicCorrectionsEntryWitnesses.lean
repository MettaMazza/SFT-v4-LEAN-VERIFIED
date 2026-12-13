import SFT.Physics.AtomicCorrections
namespace SFT.Physics.AtomicCorrectionsEntryWitnesses
open AtomicCorrections LeptonIntervals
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

def grossCheck : Bool := (normalize 1 100000 (by decide)).blt grossAtomicScaleExpected
def fineCheck : Bool := (normalize 1 100000 (by decide)).blt fineToGrossRatioExpected && fineToGrossRatioExpected.blt (normalize 1 10000 (by decide))
def orderCheck : Bool := originalHierarchy.fine.blt originalHierarchy.gross && originalHierarchy.lamb.blt originalHierarchy.fine
def witnesses : List Witness := [⟨"gross-scale","The exact gross Rydberg carrier is alpha squared over the binary count.",grossCheck⟩,⟨"fine-below-gross","Fine support is a strict positive part of gross.",fineCheck⟩,⟨"ordered-hierarchy","Gross, fine and first bound return are strictly ordered.",orderCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.AtomicCorrectionsEntryWitnesses
