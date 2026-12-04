import SFT.AstronomyCosmology.LithiumDepletion
namespace SFT.AstronomyCosmology.LithiumDepletionEntryWitnesses
open LithiumDepletion
def halfCheck : Bool := surface.numerator==3 && surface.denominator==32
def restoreCheck : Bool := restored.numerator==prior.numerator && restored.denominator==prior.denominator
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"half","The surface carrier is three-thirty-seconds.",halfCheck⟩,⟨"restore","Doubling restores the prior carrier.",restoreCheck⟩]
theorem halfCheckPassed : halfCheck=true := rfl
theorem restoreCheckPassed : restoreCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.AstronomyCosmology.LithiumDepletionEntryWitnesses
