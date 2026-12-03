import SFT.Chemistry.SmithiumLifetimeEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SmithiumLifetimeEntryGrammar.candidates do
    match SmithiumLifetimeEntryEvidence.decideCandidate (SmithiumLifetimeEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SmithiumLifetimeEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SmithiumLifetimeEntryEvidence.registration sourceHash),
    ("census",SmithiumLifetimeEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SmithiumLifetimeEntryEvidence.closure decisions),
    ("controls",SmithiumLifetimeEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
