import SFT.AstronomyCosmology.PlanetaryBinaryLadder
namespace SFT.AstronomyCosmology.PlanetaryBinaryLadderEntryWitnesses
open PlanetaryBinaryLadder
def ratiosCheck : Bool := ratios.length==7 && ratios.all ratioCheck
def terminalCheck : Bool := terminal.numerator==terminal.denominator
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"ratios","All seven adjacent ratios equal two.",ratiosCheck⟩,⟨"terminal","The ladder terminates at One.",terminalCheck⟩]
theorem ratiosCheckPassed : ratiosCheck=true := rfl
theorem terminalCheckPassed : terminalCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.AstronomyCosmology.PlanetaryBinaryLadderEntryWitnesses
