import SFT.Mathematics.CalculatorBrowserLaunch
namespace SFT.Mathematics.CalculatorBrowserLaunchers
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

def posixLaunch (macOS directoryChangeSucceeded : Bool) : List Step :=
 [.changeDirectory "$SCRIPT_DIR/.."] ++
 if directoryChangeSucceeded then [.command ((if macOS then ["/usr/bin/env"] else []) ++ ["python3","-m","sft.mathematics.calculator_browser"]) true]
 else [.exit 1]
def windowsLaunch (pyExit : Int) : List Step :=
 [.changeDirectory "%~dp0\\..",.command ["py","-3","-m","sft.mathematics.calculator_browser"] false] ++
 if pyExit ≥ 1 then [.command ["python","-m","sft.mathematics.calculator_browser"] false] else []
def sourceFiles : List (String × String) := [("calculator_launchers/Launch Smithian Fold Calculator.command","#!/bin/sh\nSCRIPT_DIR=$(CDPATH= cd -- \"$(dirname -- \"$0\")\" && pwd)\ncd \"$SCRIPT_DIR/..\" || exit 1\nexec /usr/bin/env python3 -m sft.mathematics.calculator_browser\n"),("calculator_launchers/Launch Smithian Fold Calculator.bat","@echo off\ncd /d \"%~dp0\\..\"\npy -3 -m sft.mathematics.calculator_browser\nif errorlevel 1 python -m sft.mathematics.calculator_browser\n"),("calculator_launchers/launch-smithian-fold-calculator.sh","#!/bin/sh\nSCRIPT_DIR=$(CDPATH= cd -- \"$(dirname -- \"$0\")\" && pwd)\ncd \"$SCRIPT_DIR/..\" || exit 1\nexec python3 -m sft.mathematics.calculator_browser\n")]
def argumentSchema : Canonical.Value := .array [(.object [("call",(.text "ArgumentParser")),("args",(.array [])),("kwargs",(.object [("prog",(.text "smithian-fold-calculator")),("description",(.text "Open the dependency-free Smithian Fold scientific calculator"))]))]),(.object [("call",(.text "add_argument")),("args",(.array [(.text "--no-browser")])),("kwargs",(.object [("action",(.text "store_true")),("help",(.text "serve without opening the browser"))]))]),(.object [("call",(.text "add_argument")),("args",(.array [(.text "--private")])),("kwargs",(.object [("action",(.text "store_true")),("help",(.text "limit access to this computer"))]))]),(.object [("call",(.text "add_argument")),("args",(.array [(.text "--port")])),("kwargs",(.object [("type",(.text "int")),("default",(.integer 8765)),("help",(.text "first local port to try"))]))]),(.object [("call",(.text "add_argument")),("args",(.array [(.text "--places")])),("kwargs",(.object [("type",(.text "int")),("default",(.integer 18)),("help",(.text "readable decimal places"))]))]),(.object [("call",(.text "add_argument")),("args",(.array [(.text "--limit")])),("kwargs",(.object [("type",(.text "int")),("default",(.integer 10000)),("help",(.text "positive counted operation boundary"))]))])]
end SFT.Mathematics.CalculatorBrowserLaunchers
