import SFT.Chemistry.SmithiumIonLadder
namespace SFT.Chemistry.SmithiumIonEntryWitnesses
open SmithiumIonLadder
structure Witness where
 name : String
 statement : String
 passed : Bool
def sevenCheck : Bool := ionLadder.length == 7
def plusTwoCheck : Bool := match ionLadder.head? with
 | none => false
 | some r => r.positiveOxidationCount == 2 && r.electronCount == 124 && r.activeConfiguration == [Orbital.mk 5 "g" 6]
def plusEightCheck : Bool := match ionLadder.getLast? with
 | none => false
 | some r => r.positiveOxidationCount == 8 && r.electronCount == 118 && r.closedCore
def witnesses : List Witness := [⟨"seven-states","Seven positive ladder states are generated.",sevenCheck⟩,⟨"plus-two","The +2 state retains six 5g carriers and 124 electrons.",plusTwoCheck⟩,⟨"plus-eight","The +8 state closes the active support at 118 electrons.",plusEightCheck⟩]
theorem sevenCheckPassed : sevenCheck = true := rfl
theorem plusTwoCheckPassed : plusTwoCheck = true := rfl
theorem plusEightCheckPassed : plusEightCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumIonEntryWitnesses
