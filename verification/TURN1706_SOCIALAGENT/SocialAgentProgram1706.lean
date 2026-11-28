import SFT.SocialCollectiveSystems.SocialAgentEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialAgentGrammar.candidates do
    match SocialAgentEvidence.decideCandidate (SocialAgentEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialAgentEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialAgentEvidence.registration sourceHash),
    ("census",SocialAgentEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialAgentEvidence.closure decisions),
    ("controls",SocialAgentEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
