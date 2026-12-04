import SFT.CrossBranchSynthesis.PositiveObservableBoundary
namespace SFT.CrossBranchSynthesis.PositiveObservableBoundaryEntryWitnesses
open PositiveObservableBoundary
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"positive","All independently reconstructed magnitudes are positive.",positiveCheck⟩,⟨"absence","Absence is not a numerical magnitude.",absenceCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.PositiveObservableBoundaryEntryWitnesses
