import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.CrysDiffractionAmplitude
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
namespace SFT.Materials.CrysDiffractionAmplitudeEntryWitnesses
open CrysDiffractionAmplitude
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
def witnesses : List Witness := [⟨"coherent-square","Three equal-phase paths retain amplitude three and exactly nine coherent ordered pairs.",test (diffraction [("phase-one",1),("phase-one",1),("phase-one",1)]) (fun x => x.intensity == some 9)⟩,⟨"opposed-absence","Equal opposed paths close to structural absence rather than a negative or numerical zero.",test (diffraction [("phase-one",2),("phase-three",2)]) (fun x => x.intensity.isNone)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.CrysDiffractionAmplitudeEntryWitnesses

#print axioms SFT.Materials.CrysDiffractionAmplitudeEntryWitnesses.allWitnessesPass
