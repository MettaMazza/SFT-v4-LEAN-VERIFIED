import SFT.Chemistry.SmithiumIonLadder
namespace SFT.Chemistry.SmithiumIonEntryWitnesses
open SmithiumIonLadder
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
