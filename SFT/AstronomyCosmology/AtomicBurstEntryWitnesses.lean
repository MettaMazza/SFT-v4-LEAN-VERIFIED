import SFT.AstronomyCosmology.AtomicBurst
namespace SFT.AstronomyCosmology.AtomicBurstEntryWitnesses
open AtomicBurst
def completionCheck : Bool := completion.numerator==completion.denominator
def atomicCheck : Bool := steps==1 && !intermediateGenerated
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"completion","Half-One completes to One.",completionCheck⟩,⟨"atomic","Exactly one step and no generated intermediate.",atomicCheck⟩]
theorem completionCheckPassed : completionCheck=true := rfl
theorem atomicCheckPassed : atomicCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.AstronomyCosmology.AtomicBurstEntryWitnesses
