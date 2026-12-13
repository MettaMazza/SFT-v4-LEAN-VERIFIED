import SFT.Applications.Discovery.MaxCLI
namespace SFT.Applications.Discovery.USDECommand
open SFT.Applications.Discovery
open SFT.Host.Text
inductive Command where
 | help | daemon | sweep | closed | prove | align | discovery | nullBaseline | report | ollama | verify | none
 deriving BEq, DecidableEq
set_option genInjectivity false in
structure Config where
 command : Command := .none
 limit : Int := 60
 analytical : Bool := false
 model : Option String := none
 reportEvery : Int := 1
 discoveryDaemon : Bool := false

theorem Config.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Config.mk x0 x1 x2 x3 x4 x5 = Config.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Config.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Config.mk x0 x1 x2 x3 x4 x5 = Config.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Config.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def argument (args : List String) (flag : String) : Option String :=
 match args with
 | [] => none
 | x::xs => if SFT.Host.Text.equal x flag then xs.head? else argument xs flag
def selected (args : List String) : Command :=
 let flags := [("--daemon",Command.daemon),("--sweep",.sweep),("--closed",.closed),("--prove",.prove),("--align",.align),("--discovery-sweep",.discovery),("--null-baseline",.nullBaseline),("--report",.report),("--ollama",.ollama),("--verify-corpus",.verify)]
 ((flags.find? (fun p => MaxCLI.has args p.1)).map Prod.snd).getD .none
def integerOption (args : List String) (flag : String) (fallback : Int) : Except String Int :=
 if !MaxCLI.has args flag then .ok fallback else
 match (argument args flag).bind MaxCLI.parseInteger with
 | some v => .ok v
 | none => .error (join ["Error: ",flag," requires an integer argument."])
def parse (args : List String) : Except String Config := do
 if args.isEmpty || MaxCLI.has args "--help" then return {command := .help}
 let limit ← integerOption args "--max-denom" 60
 let command := selected args
 let analytical := MaxCLI.has args "--analytical"
 let mut model := none
 let mut reportEvery := 1
 if command == .daemon then
  if MaxCLI.has args "--ollama" then
   match argument args "--ollama" with
   | none => .error "Error: --ollama requires a model name argument."
   | some s => model := some s
  reportEvery ← integerOption args "--report-every" 1
 else if command == .ollama then
  match argument args "--ollama" with
  | none => .error "Error: --ollama requires a model name argument (e.g. --ollama gemma4:26b)."
  | some s => model := some s
 return {command,limit,analytical,model,reportEvery,discoveryDaemon := MaxCLI.has args "--discovery-sweep"}
end SFT.Applications.Discovery.USDECommand
