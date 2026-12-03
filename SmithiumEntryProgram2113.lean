import SFT.Chemistry.SmithiumDecayEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SmithiumDecayEntryGrammar.candidates do
    match SmithiumDecayEntryEvidence.decideCandidate (SmithiumDecayEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SmithiumDecayEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SmithiumDecayEntryEvidence.registration sourceHash),
    ("census",SmithiumDecayEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SmithiumDecayEntryEvidence.closure decisions),
    ("controls",SmithiumDecayEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
