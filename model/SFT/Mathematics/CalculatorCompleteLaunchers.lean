import SFT.Mathematics.CalculatorCompleteTerminal
namespace SFT.Mathematics.CalculatorCompleteLaunchers
open SFT.Host
set_option genInjectivity false in
inductive Step where
 | changeDirectory (expression : String)
 | command (arguments : List String) (replacesShell : Bool)
 | exit (code : Nat)

theorem Step.changeDirectory.inj {expression expression_1 : String} (h : Step.changeDirectory expression = Step.changeDirectory expression_1) :
    expression = expression_1 := by
  cases h
  exact rfl

theorem Step.changeDirectory.inj_iff {expression expression_1 : String} :
    Step.changeDirectory expression = Step.changeDirectory expression_1 ↔ expression = expression_1 := by
  constructor
  · exact Step.changeDirectory.inj
  · rintro h0
    cases h0
    rfl

theorem Step.command.inj {arguments : List String} {replacesShell : Bool} {arguments_1 : List String} {replacesShell_1 : Bool} (h : Step.command arguments replacesShell = Step.command arguments_1 replacesShell_1) :
    arguments = arguments_1 ∧ replacesShell = replacesShell_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Step.command.inj_iff {arguments : List String} {replacesShell : Bool} {arguments_1 : List String} {replacesShell_1 : Bool} :
    Step.command arguments replacesShell = Step.command arguments_1 replacesShell_1 ↔ arguments = arguments_1 ∧ replacesShell = replacesShell_1 := by
  constructor
  · exact Step.command.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

theorem Step.exit.inj {code code_1 : Nat} (h : Step.exit code = Step.exit code_1) :
    code = code_1 := by
  cases h
  exact rfl

theorem Step.exit.inj_iff {code code_1 : Nat} :
    Step.exit code = Step.exit code_1 ↔ code = code_1 := by
  constructor
  · exact Step.exit.inj
  · rintro h0
    cases h0
    rfl

def posixLaunch (directoryChangeSucceeded : Bool) : List Step :=
 [.changeDirectory "$SCRIPT_DIR/.."] ++
 if directoryChangeSucceeded then [.command ["python3","-m","sft.mathematics.calculator_complete","--gui"] true]
 else [.exit 1]
def windowsLaunch (pyExit : Int) : List Step :=
 [.changeDirectory "%~dp0\\..",.command ["py","-3","-m","sft.mathematics.calculator_complete","--gui"] false] ++
 if pyExit ≥ 1 then [.command ["python","-m","sft.mathematics.calculator_complete","--gui"] false] else []
def sourceFiles : List (String × String) := [("launchers/Launch Smithian Calculator.command","#!/bin/sh\nSCRIPT_DIR=$(CDPATH= cd -- \"$(dirname -- \"$0\")\" && pwd)\ncd \"$SCRIPT_DIR/..\" || exit 1\nexec python3 -m sft.mathematics.calculator_complete --gui\n"),("launchers/Launch Smithian Calculator.bat","@echo off\ncd /d \"%~dp0\\..\"\npy -3 -m sft.mathematics.calculator_complete --gui\nif errorlevel 1 python -m sft.mathematics.calculator_complete --gui\n"),("launchers/launch-smithian-calculator.sh","#!/bin/sh\nSCRIPT_DIR=$(CDPATH= cd -- \"$(dirname -- \"$0\")\" && pwd)\ncd \"$SCRIPT_DIR/..\" || exit 1\nexec python3 -m sft.mathematics.calculator_complete --gui\n")]
end SFT.Mathematics.CalculatorCompleteLaunchers
