import SFT.Materials.MatHandCompleteGraphHandoff
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MatHandCompleteGraphHandoffEntryWitnesses
open SFT.Chemistry
open MatHandCompleteGraphHandoff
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

def witnesses : List Witness := [⟨"value-free","The owner registry contains no target outcomes.",!targetPresent⟩,⟨"one-owner","Every frozen claim has one owner.",uniqueOwners == baseCount⟩,⟨"root-trace","Every frozen claim reaches the root theorem.",reachable == baseCount⟩,⟨"paired-or-complete","The law has its registered pair or complete graph.",!paired.isEmpty || graphCase⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.MatHandCompleteGraphHandoffEntryWitnesses
