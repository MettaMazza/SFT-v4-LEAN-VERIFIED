import SFT.Materials.ProcPolymerProcessing
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ProcPolymerProcessingEntryWitnesses
open ProcPolymerProcessing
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

open SFT.Materials.ProcLedgerLaws
def witnesses : List Witness := [⟨"polymer","orientation",test (polymer 3 ["a","a","b"] ["a","b","b"] ["feed","form"] ["hot","cool"]) (fun x => x.2.2.2.2.2.1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ProcPolymerProcessingEntryWitnesses

#print axioms SFT.Materials.ProcPolymerProcessingEntryWitnesses.allWitnessesPass
