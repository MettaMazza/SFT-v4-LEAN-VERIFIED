import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.MicroDefectPopulation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
namespace SFT.Materials.MicroDefectPopulationEntryWitnesses
open MicroDefectPopulation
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

open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"site-parts","Two defects among eight sites force exact defect and host parts one-quarter and three-quarters.",test (siteBalance 8 [2,7]) (fun x => x.defectPart == some (1/4) && x.hostPart == some (3/4))⟩,⟨"balance","Defect and host classes recompose all eight sites.",test (siteBalance 8 [2,7]) (·.complete)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroDefectPopulationEntryWitnesses

#print axioms SFT.Materials.MicroDefectPopulationEntryWitnesses.allWitnessesPass
