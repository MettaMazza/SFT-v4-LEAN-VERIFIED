import SFT.Chemistry.FluorescenceYieldLifetimeEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in FluorescenceYieldLifetimeGrammar.candidates do
    match FluorescenceYieldLifetimeEvidence.decideCandidate (FluorescenceYieldLifetimeEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match FluorescenceYieldLifetimeEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",FluorescenceYieldLifetimeEvidence.registration sourceHash),
    ("census",FluorescenceYieldLifetimeEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",FluorescenceYieldLifetimeEvidence.closure decisions),
    ("controls",FluorescenceYieldLifetimeEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
