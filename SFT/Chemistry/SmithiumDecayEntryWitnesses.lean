import SFT.Chemistry.SmithiumDecayLedger
namespace SFT.Chemistry.SmithiumDecayEntryWitnesses
open SmithiumDecayLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
def alphaCheck : Bool := decayChannelLedger.alphaDaughter == Coordinate.mk 124 182 306 &&
 decayChannelLedger.alphaEmitted == Coordinate.mk 2 2 4
def betaCheck : Bool := decayChannelLedger.betaMinus.mass == decayChannelLedger.betaPlusOrCapture.mass &&
 decayChannelLedger.betaMinus.mass == SmithiumSynthesisConservation.massCount
def fissionCheck : Bool := decayChannelLedger.labelledFissionPartitions.length == 22875
def witnesses : List Witness := [⟨"alpha","Alpha coordinates exactly conserve the parent.",alphaCheck⟩,⟨"beta","Both beta directions retain mass 310.",betaCheck⟩,⟨"fission","Every labelled fission partition is retained.",fissionCheck⟩]
theorem alphaCheckPassed : alphaCheck = true := rfl
theorem betaCheckPassed : betaCheck = true := rfl
theorem fissionCheckPassed : fissionCheck = true := by unfold fissionCheck; rw [fissionCount]; rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (alphaCheck && (betaCheck && (fissionCheck && true))) = true
 rw [alphaCheckPassed,betaCheckPassed,fissionCheckPassed]
 rfl
end SFT.Chemistry.SmithiumDecayEntryWitnesses
