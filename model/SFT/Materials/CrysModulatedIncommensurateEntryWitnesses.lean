import SFT.Materials.CrysModulatedIncommensurate
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysModulatedIncommensurateEntryWitnesses
open CrysModulatedIncommensurate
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

open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"compound-index","Four base sites force four distinct compound satellite indices.",test (modulation 4) (fun x => x.satelliteIndices == [(1,1),(2,2),(3,3),(4,4)])⟩,⟨"nonclosing-successor","The next modulation fibre is new and no base translation is declared to restore it.",test (modulation 7) (fun x => x.fresh && !x.restored)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.CrysModulatedIncommensurateEntryWitnesses

#print axioms SFT.Materials.CrysModulatedIncommensurateEntryWitnesses.allWitnessesPass
