import SFT.Chemistry.SmithiumSynthesisConservation
namespace SFT.Chemistry.SmithiumSynthesisEntryWitnesses
open SmithiumSynthesisConservation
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

def cardinalityCheck : Bool := positiveEntrancePartitions.length == 22875
def firstCheck : Bool := positiveEntrancePartitions.head? == some (1,1,125,183)
def lastCheck : Bool := positiveEntrancePartitions.getLast? == some (125,183,1,1)
def witnesses : List Witness := [⟨"cardinality","All labelled positive entrance partitions are present.",cardinalityCheck⟩,⟨"first","The least partition conserves all coordinates.",firstCheck⟩,⟨"last","The terminal positive partition conserves all coordinates.",lastCheck⟩]
theorem cardinalityCheckPassed : cardinalityCheck = true := by unfold cardinalityCheck; rw [exactCardinality]; rfl
theorem firstCheckPassed : firstCheck = true := by unfold firstCheck; rw [firstPartition]; rfl
theorem lastCheckPassed : lastCheck = true := by unfold lastCheck; rw [lastPartition]; rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (cardinalityCheck && (firstCheck && (lastCheck && true))) = true
 rw [cardinalityCheckPassed,firstCheckPassed,lastCheckPassed]
 rfl
end SFT.Chemistry.SmithiumSynthesisEntryWitnesses
