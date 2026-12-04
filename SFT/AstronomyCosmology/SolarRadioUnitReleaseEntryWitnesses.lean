import SFT.AstronomyCosmology.SolarRadioUnitRelease
namespace SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryWitnesses
open SolarRadioUnitRelease
def tenCheck : Bool := (depths 10).length==10
def unitCheck : Bool := (depths 10).all productCheck && exponent==1
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"ten","Ten generated depths are present.",tenCheck⟩,⟨"unit","Every size-frequency product is One.",unitCheck⟩]
theorem tenCheckPassed : tenCheck=true := rfl
theorem unitCheckPassed : unitCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryWitnesses
